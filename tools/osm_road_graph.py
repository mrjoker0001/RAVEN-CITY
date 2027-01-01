"""Build an evidence-preserving, vertex-connected graph from OSM GeoJSON roads.

Roads are split into segment edges. A junction candidate is emitted only when
three or more segment ends meet at an identical exported OSM vertex and share
the same explicit OSM layer value. No coordinate snapping or crossing inference
is performed.
"""
from collections import defaultdict


def _coord_key(position):
    return (round(float(position[0]), 7), round(float(position[1]), 7))


def _lines(geometry):
    if not isinstance(geometry, dict):
        return []
    kind = geometry.get("type")
    coords = geometry.get("coordinates") or []
    if kind == "LineString":
        return [coords]
    if kind == "MultiLineString":
        return coords
    return []


def _road_width_m(tags):
    raw = str(tags.get("width", "")).lower().replace("meters", "").replace("meter", "").replace("metres", "").replace("metre", "").replace("m", "").strip()
    if raw.replace(".", "", 1).isdigit():
        value = float(raw)
        if 0.5 < value < 80.0:
            return value, False
    lanes = str(tags.get("lanes", "")).strip()
    if lanes.isdigit() and 0 < int(lanes) <= 12:
        return max(2.5, min(32.0, int(lanes) * 3.1)), True
    defaults = {
        "motorway": 13.0, "trunk": 13.0, "primary": 10.0,
        "secondary": 8.0, "tertiary": 6.5,
        "residential": 5.2, "unclassified": 5.2,
        "service": 3.5,
    }
    return defaults.get(str(tags.get("highway", "")), 2.6), True


def build_road_graph(features, extent_name="unspecified"):
    nodes = {}
    adjacency = defaultdict(list)
    edges = []
    mapped_controls = []

    for feature in features:
        props = feature.get("properties") or {}
        tags = props.get("tags") if isinstance(props.get("tags"), dict) else props
        geometry = feature.get("geometry") or {}
        if geometry.get("type") == "Point":
            highway = str(tags.get("highway", ""))
            if highway in {"traffic_signals", "stop", "give_way", "crossing",
                           "mini_roundabout", "motorway_junction"}:
                xy = geometry.get("coordinates") or []
                if len(xy) >= 2:
                    mapped_controls.append({
                        "source_feature_id": feature.get("id"),
                        "coordinate": [float(xy[0]), float(xy[1])],
                        "control": highway,
                        "name": tags.get("name"),
                        "crossing": tags.get("crossing"),
                        "traffic_signals": tags.get("traffic_signals"),
                    })
            continue
        if "highway" not in tags:
            continue

        layer_value = str(tags.get("layer", "0"))
        road_width_m, road_width_is_estimated = _road_width_m(tags)
        for line_index, line in enumerate(_lines(geometry)):
            if len(line) < 2:
                continue
            keys = []
            for position in line:
                xy = _coord_key(position)
                key = (xy, layer_value)
                keys.append(key)
                nodes.setdefault(key, {
                    "id": f"n_{xy[0]:.7f}_{xy[1]:.7f}_layer_{layer_value}",
                    "coordinate": [xy[0], xy[1]],
                    "layer": layer_value,
                })
            for segment_index in range(len(keys) - 1):
                start, end = keys[segment_index], keys[segment_index + 1]
                if start == end:
                    continue
                edge_id = f"e_{feature.get('id', 'unknown')}_{line_index}_{segment_index}"
                edge = {
                    "id": edge_id,
                    "source_feature_id": feature.get("id"),
                    "name": tags.get("name"),
                    "highway": tags.get("highway"),
                    "lanes": tags.get("lanes"),
                    "oneway": tags.get("oneway"),
                    "maxspeed": tags.get("maxspeed"),
                    "width": tags.get("width"),
                    "road_width_m": road_width_m,
                    "road_width_is_estimated": road_width_is_estimated,
                    "surface": tags.get("surface"),
                    "bridge": tags.get("bridge"),
                    "tunnel": tags.get("tunnel"),
                    "layer": tags.get("layer"),
                    "start_node": nodes[start]["id"],
                    "end_node": nodes[end]["id"],
                    "segment_index": segment_index,
                    "geometry_type": geometry.get("type"),
                }
                edges.append(edge)
                adjacency[start].append(edge_id)
                adjacency[end].append(edge_id)

    junctions = []
    for key, connected in adjacency.items():
        if len(connected) < 3:
            continue
        junctions.append({
            **nodes[key],
            "degree": len(connected),
            "connected_edge_ids": sorted(connected),
            "classification": "osm_shared_vertex_degree_3_plus_same_layer",
        })

    return {
        "schema_version": 2,
        "extent_name": extent_name,
        "graph_method": "exact_osm_vertex_coordinate_match_and_same_layer",
        "limitations": [
            "Road ways are split into segment edges at their exported vertices.",
            "Only identical exported vertex coordinates on the same explicit layer connect; no snapping is performed.",
            "Unsplit interior crossings are not inferred as junctions.",
            "A shared coordinate on different OSM layer values is kept disconnected.",
            "Bridge/tunnel tags are retained; missing layer tags may still leave grade separation ambiguous.",
            "A degree-three-or-more node is a topology candidate, not a verified traffic-control layout.",
            "Missing OSM features or tags do not prove that a road, signal or crossing is absent.",
        ],
        "node_count": len(nodes),
        "edge_count": len(edges),
        "junction_candidate_count": len(junctions),
        "mapped_control_count": len(mapped_controls),
        "nodes": [nodes[k] for k in sorted(nodes)],
        "edges": edges,
        "junction_candidates": junctions,
        "mapped_controls": mapped_controls,
    }

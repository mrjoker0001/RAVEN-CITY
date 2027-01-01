"""Build an evidence-preserving, endpoint-based graph from OSM GeoJSON roads.

This deliberately does not snap nearby geometry or infer at-grade crossings.
OSM ways are connected only where their exported endpoints have matching
coordinates; tagged grade-separation attributes remain attached to each edge.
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

        for line_index, line in enumerate(_lines(geometry)):
            if len(line) < 2:
                continue
            start = _coord_key(line[0])
            end = _coord_key(line[-1])
            for key in (start, end):
                nodes.setdefault(key, {
                    "id": f"n_{key[0]:.7f}_{key[1]:.7f}",
                    "coordinate": [key[0], key[1]],
                })
            edge_id = f"e_{feature.get('id', 'unknown')}_{line_index}"
            edge = {
                "id": edge_id,
                "source_feature_id": feature.get("id"),
                "name": tags.get("name"),
                "highway": tags.get("highway"),
                "lanes": tags.get("lanes"),
                "oneway": tags.get("oneway"),
                "maxspeed": tags.get("maxspeed"),
                "surface": tags.get("surface"),
                "bridge": tags.get("bridge"),
                "tunnel": tags.get("tunnel"),
                "layer": tags.get("layer"),
                "start_node": nodes[start]["id"],
                "end_node": nodes[end]["id"],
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
            "classification": "osm_endpoint_degree_3_plus",
        })

    return {
        "schema_version": 1,
        "extent_name": extent_name,
        "graph_method": "exact_osm_way_endpoint_coordinate_match",
        "limitations": [
            "Only matching way endpoints are connected; no coordinate snapping is performed.",
            "Unsplit interior crossings are not inferred as junctions.",
            "Grade-separated roads are not connected unless OSM endpoint topology connects them.",
            "A degree-three-or-more node is a junction candidate, not a verified traffic-control layout.",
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

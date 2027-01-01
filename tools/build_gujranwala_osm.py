#!/usr/bin/env python3
"""Build a compact, attributed OSM GeoJSON slice for the Gujranwala prototype.

The rectangle is a development tile around the central city, NOT an official
municipal boundary. OSM data is ODbL; retain attribution in game credits.
"""
import hashlib, json, os, subprocess
from datetime import datetime, timezone
from pathlib import Path
from osm_extract_download import download_osm_pbf
from osm_road_graph import build_road_graph

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "godot" / "data" / "generated"
OUT.mkdir(parents=True, exist_ok=True)
PBF = Path("/tmp/pakistan-latest.osm.pbf")
URL = "https://download.geofabrik.de/asia/pakistan-latest.osm.pbf"
BBBIKE_URL = "https://data.bbbike.org/osm/pbf/region/asia/pakistan.osm.pbf"
SOURCE_URLS = [
    value.strip() for value in os.environ.get(
        "GUJRANWALA_OSM_PBF_URLS", f"{URL};{BBBIKE_URL}"
    ).split(";") if value.strip()
]
# The default remains the original tiny test tile until a reviewed boundary
# polygon is supplied. Never silently treat this rectangle as the full city.
BBOX = os.environ.get("GUJRANWALA_OSM_BBOX", "74.17,32.15,74.19,32.17")
POLYGON_FILE = os.environ.get("GUJRANWALA_OSM_POLYGON", "").strip()
EXTENT_NAME = os.environ.get("GUJRANWALA_EXTENT_NAME", "central_city_prototype_tile")
BOUNDARY_SOURCE = os.environ.get("GUJRANWALA_BOUNDARY_SOURCE", "prototype_bbox_only")
BOUNDARY_CONFIDENCE = os.environ.get("GUJRANWALA_BOUNDARY_CONFIDENCE", "provisional")
EXTRACT_STRATEGY = os.environ.get("GUJRANWALA_OSM_EXTRACT_STRATEGY", "complete_ways")
if EXTRACT_STRATEGY not in {"complete_ways", "smart", "simple"}:
    raise RuntimeError("GUJRANWALA_OSM_EXTRACT_STRATEGY must be complete_ways, smart, or simple")
FILTER_EXPRESSIONS = [
    "nwr/highway", "nwr/building", "nwr/leisure", "nwr/landuse",
    "nwr/natural", "nwr/waterway", "nwr/railway", "nwr/amenity",
    "nwr/shop", "nwr/tourism", "nwr/historic", "nwr/public_transport"
]

def sha256_file(path):
    digest = hashlib.sha256()
    with Path(path).open("rb") as stream:
        for chunk in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def run(*args):
    subprocess.run(args, check=True)

def polygon_bounds(poly_path):
    """Read an Osmosis .poly file and return [west,south,east,north]."""
    points = []
    with Path(poly_path).open(encoding="utf-8") as stream:
        for raw in stream:
            parts = raw.strip().split()
            if len(parts) != 2:
                continue
            try:
                lon, lat = float(parts[0]), float(parts[1])
            except ValueError:
                continue
            if -180 <= lon <= 180 and -90 <= lat <= 90:
                points.append((lon, lat))
    if not points:
        raise RuntimeError(f"No WGS84 polygon coordinates found in {poly_path}")
    return [
        min(p[0] for p in points), min(p[1] for p in points),
        max(p[0] for p in points), max(p[1] for p in points),
    ]


print("Downloading Pakistan OSM extract (Geofabrik first, BBBike fallback)...")
download_info = download_osm_pbf(SOURCE_URLS, PBF)
pbf_sha256 = sha256_file(PBF)
pbf_bytes = PBF.stat().st_size
retrieved_at = datetime.now(timezone.utc).isoformat()
print(f"Extracting OSM objects for the selected Gujranwala extent (strategy={EXTRACT_STRATEGY})...")
extract_args = ["osmium", "extract"]
if POLYGON_FILE:
    polygon_path = Path(POLYGON_FILE)
    if not polygon_path.is_file():
        raise RuntimeError(f"Configured boundary polygon does not exist: {polygon_path}")
    bbox_wsen = polygon_bounds(polygon_path)
    extract_args.extend(["--polygon", str(polygon_path)])
    extent_method = "reviewed_polygon"
else:
    try:
        bbox_values = [float(value) for value in BBOX.split(",")]
    except ValueError as exc:
        raise RuntimeError("GUJRANWALA_OSM_BBOX must be west,south,east,north") from exc
    if len(bbox_values) != 4 or not (
        bbox_values[0] < bbox_values[2] and bbox_values[1] < bbox_values[3]
    ):
        raise RuntimeError("GUJRANWALA_OSM_BBOX has invalid west,south,east,north bounds")
    bbox_wsen = bbox_values
    extract_args.extend(["--bbox", BBOX])
    extent_method = "prototype_bbox" if EXTENT_NAME == "central_city_prototype_tile" else "configured_bbox"
extract_args.extend([
    "--strategy", EXTRACT_STRATEGY,
    "-o", "/tmp/gujranwala-tile.osm.pbf", str(PBF), "--overwrite"
])
run(*extract_args)
print("Filtering useful city features...")
run("osmium", "tags-filter", "-o", "/tmp/gujranwala-features.osm.pbf",
    "--overwrite", "/tmp/gujranwala-tile.osm.pbf", *FILTER_EXPRESSIONS)
print("Exporting GeoJSON...")
geojson = OUT / "gujranwala_core.geojson"
run("osmium", "export", "/tmp/gujranwala-features.osm.pbf",
    "-o", str(geojson), "--overwrite")
meta = {
    "name": EXTENT_NAME,
    "bbox_wsen": bbox_wsen,
    "extent_method": extent_method,
    "boundary_source": BOUNDARY_SOURCE,
    "boundary_confidence": BOUNDARY_CONFIDENCE,
    "bbox_note": (
        "The region selector is a reviewed polygon; Osmium does not clip OSM objects. "
        "The selected strategy may retain complete ways with nodes outside the polygon."
        if POLYGON_FILE else
        "Prototype/configured rectangle only; not proof of full city coverage. "
        "Osmium does not clip OSM objects and complete ways may extend beyond the bbox."
    ),
    "extract_strategy": EXTRACT_STRATEGY,
    "source": "© OpenStreetMap contributors",
    "license": "Open Database License (ODbL) 1.0",
    "source_url": "https://www.openstreetmap.org/copyright",
    "extract_source_url": download_info["source_url"],
    "source_provider": download_info["provider"],
    "tag_filter_expressions": FILTER_EXPRESSIONS,
    "retrieved_at_utc": retrieved_at,
    "source_snapshot": {"file": PBF.name, "bytes": pbf_bytes, "sha256": pbf_sha256, "provider": download_info["provider"]},
    "generated_geojson": {"file": geojson.name, "sha256": sha256_file(geojson)}
}
(OUT / "source_metadata.json").write_text(json.dumps(meta, indent=2), encoding="utf-8")
with geojson.open(encoding="utf-8") as stream:
    data = json.load(stream)
feature_count = len(data.get("features", []))
if feature_count == 0:
    raise RuntimeError("OSM export produced zero GeoJSON features; refusing empty artifact.")

# Produce a compact, auditable road inventory for route graph and street-scene QA.
from collections import Counter
road_classes = Counter()
road_surfaces = Counter()
road_names = Counter()
road_features = []
for feature in data.get("features", []):
    props = feature.get("properties") or {}
    tags = props.get("tags") if isinstance(props.get("tags"), dict) else props
    if "highway" not in tags:
        continue
    highway = str(tags.get("highway", "unknown"))
    surface = str(tags.get("surface", "unspecified"))
    name = str(tags.get("name", "")).strip()
    road_classes[highway] += 1
    road_surfaces[surface] += 1
    if name:
        road_names[name] += 1
    road_features.append({
        "source_feature_id": feature.get("id"),
        "name": name or None,
        "highway": highway,
        "lanes": tags.get("lanes"),
        "width": tags.get("width"),
        "surface": tags.get("surface"),
        "oneway": tags.get("oneway"),
        "maxspeed": tags.get("maxspeed"),
        "bridge": tags.get("bridge"),
        "tunnel": tags.get("tunnel"),
        "service": tags.get("service"),
        "access": tags.get("access"),
        "geometry_type": (feature.get("geometry") or {}).get("type"),
    })
road_inventory = {
    "extent_name": EXTENT_NAME,
    "extent_method": extent_method,
    "boundary_source": BOUNDARY_SOURCE,
    "boundary_confidence": BOUNDARY_CONFIDENCE,
    "source": "© OpenStreetMap contributors",
    "license": "Open Database License (ODbL) 1.0",
    "retrieved_at_utc": retrieved_at,
    "road_feature_count": len(road_features),
    "road_class_counts": dict(sorted(road_classes.items())),
    "surface_tag_counts": dict(sorted(road_surfaces.items())),
    "named_road_feature_count": sum(road_names.values()),
    "named_road_names": sorted(road_names.keys()),
    "features": road_features,
}
(OUT / "road_network_inventory.json").write_text(
    json.dumps(road_inventory, indent=2, ensure_ascii=False), encoding="utf-8"
)
road_graph = build_road_graph(data.get("features", []), EXTENT_NAME)
road_graph.update({
    "source": "© OpenStreetMap contributors",
    "license": "Open Database License (ODbL) 1.0",
    "retrieved_at_utc": retrieved_at,
    "source_snapshot_sha256": pbf_sha256,
})
(OUT / "road_network_graph.json").write_text(
    json.dumps(road_graph, indent=2, ensure_ascii=False), encoding="utf-8"
)
print(f"GeoJSON ready: {geojson} ({feature_count} features); road inventory: {len(road_features)} road features")

#!/usr/bin/env python3
"""Validate the generated Gujranwala OSM GeoJSON before it becomes an artifact."""
import hashlib
import json
import math
import sys
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DATA_DIR = ROOT / "godot" / "data" / "generated"
GEOJSON = DATA_DIR / "gujranwala_core.geojson"
METADATA = DATA_DIR / "source_metadata.json"
REPORT = DATA_DIR / "validation_report.json"

def sha256_file(path):
    digest = hashlib.sha256()
    with Path(path).open("rb") as stream:
        for chunk in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def fail(message: str) -> None:
    print(f"ERROR: {message}", file=sys.stderr)
    raise SystemExit(1)

if not GEOJSON.is_file():
    fail(f"Missing generated GeoJSON: {GEOJSON}")
if not METADATA.is_file():
    fail(f"Missing source metadata: {METADATA}")

try:
    data = json.loads(GEOJSON.read_text(encoding="utf-8"))
    metadata = json.loads(METADATA.read_text(encoding="utf-8"))
except (OSError, json.JSONDecodeError) as exc:
    fail(f"Could not read generated data: {exc}")

expected_digest = (metadata.get("generated_geojson") or {}).get("sha256")
if not isinstance(expected_digest, str) or len(expected_digest) != 64:
    fail("source_metadata.json must contain generated_geojson.sha256.")
actual_digest = sha256_file(GEOJSON)
if actual_digest != expected_digest:
    fail("GeoJSON SHA-256 does not match source_metadata.json; artifact may be stale or modified.")

if data.get("type") != "FeatureCollection":
    fail("GeoJSON root must be a FeatureCollection.")
features = data.get("features")
if not isinstance(features, list) or not features:
    fail("FeatureCollection has no features.")

bbox = metadata.get("bbox_wsen")
if not isinstance(bbox, list) or len(bbox) != 4:
    fail("source_metadata.json must contain bbox_wsen [west,south,east,north].")
west, south, east, north = map(float, bbox)
if not (west < east and south < north):
    fail("Invalid bbox_wsen ordering.")

counts = Counter()
tag_counts = Counter()
invalid = []
outside = 0
coordinate_count = 0
geometry_bounds = [math.inf, math.inf, -math.inf, -math.inf]

def walk_coords(value):
    global coordinate_count, outside
    if not isinstance(value, list) or not value:
        return
    if len(value) >= 2 and all(isinstance(v, (int, float)) for v in value[:2]):
        lon, lat = float(value[0]), float(value[1])
        coordinate_count += 1
        geometry_bounds[0] = min(geometry_bounds[0], lon)
        geometry_bounds[1] = min(geometry_bounds[1], lat)
        geometry_bounds[2] = max(geometry_bounds[2], lon)
        geometry_bounds[3] = max(geometry_bounds[3], lat)
        if not (math.isfinite(lon) and math.isfinite(lat)):
            raise ValueError("non-finite coordinate")
        if not (-180 <= lon <= 180 and -90 <= lat <= 90):
            raise ValueError("coordinate outside WGS84 range")
        if lon < west - 0.002 or lon > east + 0.002 or lat < south - 0.002 or lat > north + 0.002:
            outside += 1
        return
    for child in value:
        walk_coords(child)

for index, feature in enumerate(features):
    if not isinstance(feature, dict) or feature.get("type") != "Feature":
        invalid.append(f"feature[{index}] is not a GeoJSON Feature")
        continue
    geometry = feature.get("geometry")
    if not isinstance(geometry, dict):
        invalid.append(f"feature[{index}] has no geometry")
        continue
    kind = geometry.get("type")
    coords = geometry.get("coordinates")
    if kind not in {"Point", "MultiPoint", "LineString", "MultiLineString", "Polygon", "MultiPolygon"}:
        invalid.append(f"feature[{index}] has unsupported geometry type {kind!r}")
        continue
    if not isinstance(coords, list) or not coords:
        invalid.append(f"feature[{index}] has empty coordinates")
        continue
    try:
        walk_coords(coords)
    except (ValueError, TypeError, IndexError) as exc:
        invalid.append(f"feature[{index}] invalid coordinates: {exc}")
        continue
    counts[kind] += 1
    properties = feature.get("properties") or {}
    tags = properties.get("tags", properties) if isinstance(properties, dict) else {}
    if isinstance(tags, dict):
        for key in ("highway", "building", "waterway", "natural", "landuse", "leisure", "railway", "amenity", "shop", "tourism", "historic"):
            if key in tags:
                tag_counts[key] += 1

if invalid:
    fail("; ".join(invalid[:10]))
if coordinate_count == 0:
    fail("No coordinate pairs found.")
extract_strategy = metadata.get("extract_strategy", "unknown")
if outside and extract_strategy not in {"complete_ways", "smart"}:
    fail(f"{outside} coordinate pairs fall outside the tile tolerance under strategy {extract_strategy!r}; inspect clipping/export.")
extent_note = (
    "Expected for reference-complete OSM ways: Osmium retains all nodes of ways intersecting the selected region. "
    "Downstream chunk assignment/rendering must clip or split geometry at tile boundaries."
    if outside else
    "All exported coordinates are within the configured extent tolerance."
)

report = {
    "status": "passed",
    "feature_count": len(features),
    "coordinate_pair_count": coordinate_count,
    "geometry_type_counts": dict(sorted(counts.items())),
    "tag_feature_counts": dict(sorted(tag_counts.items())),
    "bbox_wsen": bbox,
    "geometry_extent_wsen": geometry_bounds,
    "outside_extent_coordinate_count": outside,
    "extract_strategy": extract_strategy,
    "extent_validation_note": extent_note,
    "source": metadata.get("source"),
    "license": metadata.get("license"),
    "source_url": metadata.get("source_url"),
    "geojson_sha256": actual_digest,
    "source_snapshot_sha256": (metadata.get("source_snapshot") or {}).get("sha256"),
    "retrieved_at_utc": metadata.get("retrieved_at_utc"),
    "validation_note": "Structural and artifact-integrity validation only; does not prove geographic accuracy or complete city coverage."
}
REPORT.write_text(json.dumps(report, indent=2), encoding="utf-8")
print(json.dumps(report, indent=2))

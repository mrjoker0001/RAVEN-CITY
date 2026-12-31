#!/usr/bin/env python3
"""Validate the RAVEN CITY Pakistan world geographic layer manifest."""
import json
import sys
from pathlib import Path
from urllib.parse import urlparse

ROOT = Path(__file__).resolve().parents[1]
MANIFEST = ROOT / "godot" / "data" / "pakistan_world_geography_manifest.json"

def fail(message: str) -> None:
    print(f"ERROR: {message}", file=sys.stderr)
    raise SystemExit(1)

try:
    data = json.loads(MANIFEST.read_text(encoding="utf-8"))
except (OSError, json.JSONDecodeError) as exc:
    fail(f"Cannot read manifest: {exc}")

if data.get("schema_version") != 1:
    fail("schema_version must be 1")
if data.get("dataset_id") != "raven_city_pakistan_world_geography":
    fail("Unexpected dataset_id")
world = data.get("world_model")
if not isinstance(world, dict) or world.get("type") != "single_connected_geographic_world":
    fail("World model must describe one connected geographic world")
if world.get("country_context") != "Pakistan" or world.get("first_detailed_city") != "Gujranwala":
    fail("Pakistan/Gujranwala world priorities are missing")

layers = data.get("layers")
if not isinstance(layers, list) or not layers:
    fail("layers must be a non-empty list")
layer_ids = []
for index, layer in enumerate(layers):
    if not isinstance(layer, dict):
        fail(f"layers[{index}] must be an object")
    for field in ("id", "group", "target_lod", "geometry", "status", "confidence", "notes"):
        if not layer.get(field):
            fail(f"layers[{index}] missing {field}")
    layer_ids.append(layer["id"])
    if not isinstance(layer.get("candidate_sources"), list) or not layer["candidate_sources"]:
        fail(f"layers[{index}] needs at least one candidate source")
if len(layer_ids) != len(set(layer_ids)):
    fail("Layer IDs must be unique")

sources = data.get("candidate_sources")
if not isinstance(sources, list) or not sources:
    fail("candidate_sources must be a non-empty list")
source_ids = []
for index, source in enumerate(sources):
    if not isinstance(source, dict):
        fail(f"candidate_sources[{index}] must be an object")
    for field in ("id", "name", "url", "data_type", "license", "status", "use"):
        if not source.get(field):
            fail(f"candidate_sources[{index}] missing {field}")
    if urlparse(source["url"]).scheme != "https":
        fail(f"candidate_sources[{index}] URL must use HTTPS")
    source_ids.append(source["id"])
if len(source_ids) != len(set(source_ids)):
    fail("Source IDs must be unique")

streaming = data.get("streaming_profile")
if not isinstance(streaming, dict):
    fail("streaming_profile is required")
for field in ("indexing", "coordinate_rules", "lod_profiles", "quality_gates"):
    if not streaming.get(field):
        fail(f"streaming_profile.{field} is required")
if len(streaming["lod_profiles"]) < 3:
    fail("At least three LOD profiles are required")

print(json.dumps({
    "status": "passed",
    "dataset_id": data["dataset_id"],
    "layer_count": len(layers),
    "source_count": len(sources),
    "lod_profile_count": len(streaming["lod_profiles"]),
    "note": "Manifest structure only; does not validate source geometry, licences or geographic accuracy."
}, indent=2))

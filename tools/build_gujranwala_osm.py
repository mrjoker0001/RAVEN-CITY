#!/usr/bin/env python3
"""Build a compact, attributed OSM GeoJSON slice for the Gujranwala prototype.

The rectangle is a development tile around the central city, NOT an official
municipal boundary. OSM data is ODbL; retain attribution in game credits.
"""
import json, os, subprocess, urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "godot" / "data" / "generated"
OUT.mkdir(parents=True, exist_ok=True)
PBF = Path("/tmp/pakistan-latest.osm.pbf")
URL = "https://download.geofabrik.de/asia/pakistan-latest.osm.pbf"
# west,south,east,north: first playable central-city development tile
BBOX = "74.17,32.15,74.19,32.17"
FILTER = Path("/tmp/gujranwala-filter.txt")
FILTER.write_text("\n".join([
    "w/highway", "a/building", "a/leisure", "a/landuse", "a/natural",
    "w/waterway", "w/railway", "n/amenity", "nw/shop", "n/tourism",
    "n/historic", "n/leisure"
]) + "\n", encoding="utf-8")

def run(*args):
    subprocess.run(args, check=True)

print("Downloading Geofabrik Pakistan OSM extract...")
urllib.request.urlretrieve(URL, PBF)
print("Clipping the central-city development tile...")
run("osmium", "extract", "--bbox", BBOX, "--strategy", "complete_ways",
    "-o", "/tmp/gujranwala-tile.osm.pbf", str(PBF), "--overwrite")
print("Filtering useful city features...")
run("osmium", "tags-filter", "--expressions", str(FILTER),
    "-o", "/tmp/gujranwala-features.osm.pbf", "--overwrite",
    "/tmp/gujranwala-tile.osm.pbf")
print("Exporting GeoJSON...")
geojson = OUT / "gujranwala_core.geojson"
run("osmium", "export", "/tmp/gujranwala-features.osm.pbf",
    "-o", str(geojson), "--overwrite")
meta = {
    "name": "Gujranwala Central Development Tile",
    "bbox_wsen": [74.17, 32.15, 74.19, 32.17],
    "bbox_note": "Small central-city prototype tile; approximate bounds, not an official city boundary.",
    "source": "© OpenStreetMap contributors",
    "license": "Open Database License (ODbL) 1.0",
    "source_url": "https://www.openstreetmap.org/copyright"
}
(OUT / "source_metadata.json").write_text(json.dumps(meta, indent=2), encoding="utf-8")
count = sum(1 for _ in open(geojson, encoding="utf-8"))
print(f"GeoJSON ready: {geojson} ({count} lines)")

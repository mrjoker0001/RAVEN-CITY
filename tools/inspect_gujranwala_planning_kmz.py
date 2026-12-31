#!/usr/bin/env python3
"""Fetch and inspect the official Gujranwala planning KMZ as reference data.

This script preserves the source archive and reports its KML layers/features.
It does not declare any planning boundary to be the game's legal/world boundary.
"""
import hashlib
import json
import urllib.request
import zipfile
import xml.etree.ElementTree as ET
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "godot" / "data" / "planning_reference"
OUT.mkdir(parents=True, exist_ok=True)
URL = "https://pmu-lgcdd.gop.pk/Land_Use_Plan/LUP_KML/District_Gujranwala.kmz"
ARCHIVE = OUT / "district_gujranwala_official.kmz"
MANIFEST = OUT / "district_gujranwala_kmz_manifest.json"

request = urllib.request.Request(URL, headers={"User-Agent": "RAVEN-CITY-Research/1.0"})
with urllib.request.urlopen(request, timeout=90) as response:
    payload = response.read()
    response_headers = dict(response.headers.items())
ARCHIVE.write_bytes(payload)
sha256 = hashlib.sha256(payload).hexdigest()

def local_name(tag):
    return tag.rsplit("}", 1)[-1]

layers = []
with zipfile.ZipFile(ARCHIVE) as archive:
    kml_names = [name for name in archive.namelist() if name.lower().endswith(".kml")]
    if not kml_names:
        raise RuntimeError("Official KMZ contains no KML documents.")
    for kml_name in kml_names:
        root = ET.fromstring(archive.read(kml_name))
        placemarks = []
        for node in root.iter():
            if local_name(node.tag) != "Placemark":
                continue
            name = ""
            description = ""
            geometry_types = set()
            coordinate_pairs = 0
            for child in node.iter():
                kind = local_name(child.tag)
                if kind == "name" and not name:
                    name = (child.text or "").strip()
                elif kind == "description":
                    description = (child.text or "").strip()[:500]
                elif kind in {"Point", "LineString", "LinearRing", "Polygon", "MultiGeometry", "Model"}:
                    geometry_types.add(kind)
                elif kind == "coordinates" and child.text:
                    for token in child.text.replace("\n", " ").replace("\t", " ").split():
                        parts = token.split(",")
                        if len(parts) >= 2:
                            try:
                                lon, lat = float(parts[0]), float(parts[1])
                                if -180 <= lon <= 180 and -90 <= lat <= 90:
                                    coordinate_pairs += 1
                            except ValueError:
                                pass
            placemarks.append({
                "name": name,
                "description_excerpt": description,
                "geometry_types": sorted(geometry_types),
                "coordinate_pair_count": coordinate_pairs
            })
        layers.append({
            "kml_path": kml_name,
            "placemark_count": len(placemarks),
            "placemarks": placemarks
        })

manifest = {
    "source_name": "District Gujranwala official planning KMZ",
    "source_url": URL,
    "retrieved_at_utc": datetime.now(timezone.utc).isoformat(),
    "http_last_modified": response_headers.get("Last-Modified"),
    "http_etag": response_headers.get("ETag"),
    "archive_bytes": len(payload),
    "sha256": sha256,
    "archive_file": ARCHIVE.name,
    "kml_document_count": len(layers),
    "layers": layers,
    "usage_note": "Reference acquisition and structural inspection only. Confirm source permissions before redistribution. District planning coverage is not the Municipal Corporation boundary or the game's playable boundary."
}
MANIFEST.write_text(json.dumps(manifest, indent=2, ensure_ascii=False), encoding="utf-8")
print(json.dumps({
    "status": "downloaded_and_inspected",
    "archive_bytes": len(payload),
    "sha256": sha256,
    "kml_documents": len(layers),
    "placemarks": sum(layer["placemark_count"] for layer in layers),
    "manifest": str(MANIFEST)
}, indent=2))

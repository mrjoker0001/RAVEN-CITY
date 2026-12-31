#!/usr/bin/env python3
"""Fetch and inspect the official Gujranwala planning KMZ as reference data.

The manifest preserves KML document/folder hierarchy, feature names, geometry
types and coordinate extents. It does not declare any planning boundary to be
the game's legal/world boundary.
"""
import hashlib
import json
import urllib.request
import zipfile
import xml.etree.ElementTree as ET
from collections import Counter
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "godot" / "data" / "planning_reference"
OUT.mkdir(parents=True, exist_ok=True)
URL = "https://pmu-lgcdd.gop.pk/Land_Use_Plan/LUP_KML/District_Gujranwala.kmz"
ARCHIVE = OUT / "district_gujranwala_official.kmz"
MANIFEST = OUT / "district_gujranwala_kmz_manifest.json"
GEOMETRIES = {
    "Point", "LineString", "LinearRing", "Polygon", "MultiGeometry",
    "Model", "Track", "MultiTrack",
}


def local_name(tag):
    return tag.rsplit("}", 1)[-1]


def direct_text(node, wanted):
    for child in list(node):
        if local_name(child.tag) == wanted:
            return (child.text or "").strip()
    return ""


def inspect_placemark(node, folder_path):
    geometry_types = set()
    coordinates = []
    for child in node.iter():
        kind = local_name(child.tag)
        if kind in GEOMETRIES:
            geometry_types.add(kind)
        elif kind == "coordinates" and child.text:
            for token in child.text.replace("\n", " ").replace("\t", " ").split():
                parts = token.split(",")
                if len(parts) < 2:
                    continue
                try:
                    lon, lat = float(parts[0]), float(parts[1])
                except ValueError:
                    continue
                if -180 <= lon <= 180 and -90 <= lat <= 90:
                    coordinates.append((lon, lat))

    bounds = None
    if coordinates:
        bounds = [
            min(p[0] for p in coordinates), min(p[1] for p in coordinates),
            max(p[0] for p in coordinates), max(p[1] for p in coordinates),
        ]
    return {
        "name": direct_text(node, "name"),
        "folder_path": folder_path,
        "description_excerpt": direct_text(node, "description")[:500],
        "geometry_types": sorted(geometry_types),
        "coordinate_pair_count": len(coordinates),
        "bounds_wsen": bounds,
    }


def walk_kml(node, folder_path, placemarks):
    kind = local_name(node.tag)
    next_path = folder_path
    if kind in {"Document", "Folder"}:
        label = direct_text(node, "name")
        if label:
            next_path = folder_path + [label]

    if kind == "Placemark":
        placemarks.append(inspect_placemark(node, " / ".join(folder_path)))
        return

    for child in list(node):
        walk_kml(child, next_path, placemarks)


request = urllib.request.Request(URL, headers={"User-Agent": "RAVEN-CITY-Research/1.0"})
with urllib.request.urlopen(request, timeout=90) as response:
    payload = response.read()
    response_headers = dict(response.headers.items())
if not payload.startswith(b"PK"):
    raise RuntimeError("Official planning download is not a ZIP/KMZ archive.")
ARCHIVE.write_bytes(payload)
sha256 = hashlib.sha256(payload).hexdigest()

layers = []
with zipfile.ZipFile(ARCHIVE) as archive:
    bad_member = archive.testzip()
    if bad_member:
        raise RuntimeError(f"KMZ archive integrity check failed at {bad_member}")
    kml_names = [name for name in archive.namelist() if name.lower().endswith(".kml")]
    if not kml_names:
        raise RuntimeError("Official KMZ contains no KML documents.")
    for kml_name in kml_names:
        root = ET.fromstring(archive.read(kml_name))
        placemarks = []
        walk_kml(root, [], placemarks)
        geometry_counts = Counter(
            geometry for item in placemarks for geometry in item["geometry_types"]
        )
        all_bounds = [item["bounds_wsen"] for item in placemarks if item["bounds_wsen"]]
        document_bounds = None
        if all_bounds:
            document_bounds = [
                min(b[0] for b in all_bounds), min(b[1] for b in all_bounds),
                max(b[2] for b in all_bounds), max(b[3] for b in all_bounds),
            ]
        layers.append({
            "kml_path": kml_name,
            "placemark_count": len(placemarks),
            "geometry_type_counts": dict(sorted(geometry_counts.items())),
            "bounds_wsen": document_bounds,
            "placemarks": placemarks,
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
    "placemark_count": sum(layer["placemark_count"] for layer in layers),
    "layers": layers,
    "usage_note": (
        "Reference acquisition and structural inspection only. Confirm source "
        "permissions before redistribution. District planning coverage is not "
        "the Municipal Corporation boundary or the game's playable boundary. "
        "Compare named planning layers separately before defining any game area."
    ),
}
MANIFEST.write_text(json.dumps(manifest, indent=2, ensure_ascii=False), encoding="utf-8")
print(json.dumps({
    "status": "downloaded_and_inspected",
    "archive_bytes": len(payload),
    "sha256": sha256,
    "kml_documents": len(layers),
    "placemarks": manifest["placemark_count"],
    "documents": [
        {
            "path": layer["kml_path"],
            "placemarks": layer["placemark_count"],
            "geometry_types": layer["geometry_type_counts"],
            "bounds_wsen": layer["bounds_wsen"],
        }
        for layer in layers
    ],
    "manifest": str(MANIFEST),
}, indent=2))

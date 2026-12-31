#!/usr/bin/env python3
"""Extract every polygon candidate from the official Gujranwala planning KMZ.

No candidate is automatically selected as the current municipal/game boundary.
The output is a review inventory for comparing named layers and provenance.
Uses only Python's standard library.
"""
import argparse
import hashlib
import json
import sys
import zipfile
import xml.etree.ElementTree as ET
from datetime import datetime, timezone
from pathlib import Path


def local_name(tag):
    return tag.rsplit("}", 1)[-1]


def child(node, name):
    return next((item for item in list(node) if local_name(item.tag) == name), None)


def direct_text(node, name):
    item = child(node, name)
    return (item.text or "").strip() if item is not None else ""


def parse_coordinates(node):
    text = (node.text or "").replace("\n", " ").replace("\t", " ")
    points = []
    for token in text.split():
        values = token.split(",")
        if len(values) < 2:
            continue
        try:
            lon, lat = float(values[0]), float(values[1])
        except ValueError:
            raise ValueError(f"Non-numeric KML coordinate: {token!r}")
        if not (-180 <= lon <= 180 and -90 <= lat <= 90):
            raise ValueError(f"Coordinate outside WGS84 range: {token!r}")
        points.append([lon, lat])
    if len(points) < 4:
        raise ValueError("Polygon ring has fewer than four coordinate positions.")
    if points[0] != points[-1]:
        raise ValueError("Polygon ring is not closed.")
    return points


def parse_ring_container(node):
    coords = next((x for x in node.iter() if local_name(x.tag) == "coordinates"), None)
    if coords is None:
        raise ValueError("LinearRing has no coordinates.")
    return parse_coordinates(coords)


def parse_polygon(node):
    outer = child(node, "outerBoundaryIs")
    if outer is None:
        raise ValueError("Polygon has no outerBoundaryIs.")
    outer_ring = parse_ring_container(outer)
    holes = []
    for inner in [x for x in list(node) if local_name(x.tag) == "innerBoundaryIs"]:
        holes.append(parse_ring_container(inner))
    return [outer_ring] + holes


def polygon_geometries(node):
    polygons = []
    for element in node.iter():
        if local_name(element.tag) == "Polygon":
            polygons.append(parse_polygon(element))
    return polygons


def walk(node, folders, out):
    kind = local_name(node.tag)
    current = folders
    if kind in {"Document", "Folder"}:
        label = direct_text(node, "name")
        if label:
            current = folders + [label]
    if kind == "Placemark":
        name = direct_text(node, "name")
        desc = direct_text(node, "description")
        polygons = polygon_geometries(node)
        if polygons:
            geometry = (
                {"type": "Polygon", "coordinates": polygons[0]}
                if len(polygons) == 1
                else {"type": "MultiPolygon", "coordinates": polygons}
            )
            out.append({
                "type": "Feature",
                "properties": {
                    "name": name,
                    "folder_path": " / ".join(folders),
                    "description_excerpt": desc[:1000],
                    "review_status": "unreviewed_candidate_not_selected",
                },
                "geometry": geometry,
            })
        return
    for item in list(node):
        walk(item, current, out)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("kmz", help="Downloaded official planning KMZ archive")
    parser.add_argument("--out", default="gujranwala_boundary_candidates.geojson")
    parser.add_argument("--manifest", default="gujranwala_boundary_candidates_manifest.json")
    args = parser.parse_args()
    archive_path = Path(args.kmz)
    digest = hashlib.sha256()
    with archive_path.open("rb") as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(block)
    features = []
    documents = []
    try:
        with zipfile.ZipFile(archive_path) as archive:
            bad = archive.testzip()
            if bad:
                raise ValueError(f"KMZ archive CRC failure at {bad}")
            kmls = [name for name in archive.namelist() if name.lower().endswith(".kml")]
            if not kmls:
                raise ValueError("KMZ contains no KML document.")
            for name in kmls:
                root = ET.fromstring(archive.read(name))
                before = len(features)
                walk(root, [], features)
                documents.append({
                    "kml_path": name,
                    "polygon_candidate_count": len(features) - before,
                })
    except (OSError, zipfile.BadZipFile, ET.ParseError, ValueError) as exc:
        print(f"ERROR: {exc}", file=sys.stderr)
        raise SystemExit(1)

    collection = {
        "type": "FeatureCollection",
        "name": "Gujranwala official planning KMZ polygon candidates",
        "features": features,
    }
    Path(args.out).write_text(json.dumps(collection, ensure_ascii=False), encoding="utf-8")
    manifest = {
        "status": "candidate_inventory_created" if features else "no_polygon_candidates_found",
        "source_archive": archive_path.name,
        "source_sha256": digest.hexdigest(),
        "retrieved_at_utc": datetime.now(timezone.utc).isoformat(),
        "documents": documents,
        "polygon_candidate_count": len(features),
        "output_geojson": Path(args.out).name,
        "selection_policy": "No boundary selected automatically. Review exact placemark name, folder, authority, vintage, legal status and intended boundary type.",
        "limitations": [
            "KMZ is a district planning package; a polygon may represent district, tehsil, MC, proposed metropolitan, urban growth, built-up or another planning layer.",
            "This script does not certify legal status, currentness, topology or licence for redistribution.",
            "Geometry is preserved from KML coordinates; no reprojection or simplification is performed."
        ]
    }
    Path(args.manifest).write_text(json.dumps(manifest, indent=2, ensure_ascii=False), encoding="utf-8")
    print(json.dumps({
        "status": manifest["status"],
        "polygon_candidate_count": len(features),
        "documents": documents,
        "source_sha256": digest.hexdigest(),
        "geojson": args.out,
        "manifest": args.manifest
    }, indent=2))


if __name__ == "__main__":
    main()

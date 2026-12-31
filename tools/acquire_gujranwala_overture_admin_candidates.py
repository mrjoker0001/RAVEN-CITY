#!/usr/bin/env python3
"""Acquire Overture administrative polygons for Gujranwala district research only.

The regional bbox is a research envelope, not a city/district boundary. The
output is a provenance-labelled subset of Overture features whose country is
Pakistan. It must not be treated as current PLGA 2025 municipal geometry.
"""
import argparse
import hashlib
import json
import subprocess
from collections import Counter
from datetime import datetime, timezone
from pathlib import Path

from pyproj import Geod
from shapely.geometry import shape

GEOD = Geod(ellps="WGS84")
DEFAULT_BBOX = "73.60,31.70,74.65,32.65"
TYPES = ("division", "division_area")


def sha256(path):
    h = hashlib.sha256()
    with path.open("rb") as stream:
        for chunk in iter(lambda: stream.read(1024 * 1024), b""):
            h.update(chunk)
    return h.hexdigest()


def area_km2(geometry):
    geom = shape(geometry)
    if geom.geom_type == "Polygon":
        area, _ = GEOD.geometry_area_perimeter(geom)
        return abs(area) / 1_000_000
    if geom.geom_type == "MultiPolygon":
        area, _ = GEOD.geometry_area_perimeter(geom)
        return abs(area) / 1_000_000
    return None


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--bbox", default=DEFAULT_BBOX,
                        help="research envelope: west,south,east,north")
    parser.add_argument("--out-dir", default="artifacts/overture-gujranwala-admin")
    args = parser.parse_args()
    bbox = [float(value) for value in args.bbox.split(",")]
    if len(bbox) != 4 or not (bbox[0] < bbox[2] and bbox[1] < bbox[3]):
        raise SystemExit("--bbox must be west,south,east,north")
    out = Path(args.out_dir)
    out.mkdir(parents=True, exist_ok=True)
    report = {
        "status": "research_candidate_only_not_legal_or_playable_boundary",
        "created_at_utc": datetime.now(timezone.utc).isoformat(),
        "bbox_wgs84_research_envelope": bbox,
        "source": "Overture Maps Foundation divisions theme",
        "source_catalog": "https://stac.overturemaps.org/catalog.json",
        "license": "ODbL 1.0",
        "attribution": "© OpenStreetMap contributors, Overture Maps Foundation",
        "layers": {}
    }
    for kind in TYPES:
        raw = out / f"raw_{kind}.geojson"
        subprocess.run([
            "overturemaps", "download", f"--bbox={args.bbox}",
            "-f", "geojson", "--type", kind, "-o", str(raw)
        ], check=True)
        data = json.loads(raw.read_text(encoding="utf-8"))
        candidates = []
        invalid = []
        subtype_counts = Counter()
        for index, feature in enumerate(data.get("features", [])):
            props = feature.get("properties") or {}
            if props.get("country") != "PK":
                continue
            geom_data = feature.get("geometry")
            geom = shape(geom_data) if geom_data else None
            if geom is None or geom.is_empty or not geom.is_valid:
                invalid.append(index)
            names = props.get("names") or {}
            sources = props.get("sources") or []
            subtype = props.get("subtype")
            subtype_counts[subtype or "unspecified"] += 1
            candidates.append({
                "id": feature.get("id"),
                "name": names.get("primary"),
                "subtype": subtype,
                "class": props.get("class"),
                "admin_level": props.get("admin_level"),
                "region": props.get("region"),
                "parent_division_id": props.get("parent_division_id"),
                "geometry_type": geom.geom_type if geom else None,
                "valid": bool(geom and not geom.is_empty and geom.is_valid),
                "bounds_wgs84": list(geom.bounds) if geom and not geom.is_empty else None,
                "geodesic_area_km2": area_km2(geom_data) if geom and not geom.is_empty else None,
                "sources": sources
            })
        subset = {
            "type": "FeatureCollection",
            "name": f"Pakistan Overture {kind} candidates — regional research envelope only",
            "features": [
                feature for feature in data.get("features", [])
                if (feature.get("properties") or {}).get("country") == "PK"
            ]
        }
        subset_path = out / f"pakistan_{kind}_regional_candidates.geojson"
        subset_path.write_text(json.dumps(subset, ensure_ascii=False) + "\n", encoding="utf-8")
        report["layers"][kind] = {
            "raw_feature_count": len(data.get("features", [])),
            "pakistan_candidate_count": len(candidates),
            "subtype_counts": dict(subtype_counts),
            "invalid_pakistan_feature_indices": invalid,
            "candidate_metadata": candidates,
            "subset_file": subset_path.name,
            "subset_sha256": sha256(subset_path),
            "subset_bytes": subset_path.stat().st_size
        }
        raw.unlink()
    report_path = out / "overture_admin_candidate_report.json"
    report_path.write_text(json.dumps(report, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(json.dumps(report, ensure_ascii=False, indent=2))
    if any(layer["invalid_pakistan_feature_indices"] for layer in report["layers"].values()):
        return 2
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

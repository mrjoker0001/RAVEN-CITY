#!/usr/bin/env python3
"""Acquire a tiny, non-production Overture Maps comparison sample for Gujranwala.

This deliberately uses the existing central-city prototype bbox only. It does
not infer or define the city boundary and must not be described as full-city
coverage. Buildings and transportation are ODbL datasets; retain attribution
and evaluate ODbL obligations before distributing derived databases.
"""
import argparse
import hashlib
import json
import subprocess
import sys
from datetime import datetime, timezone
from pathlib import Path

from shapely.geometry import shape
from shapely.validation import explain_validity


DEFAULT_BBOX = "74.17,32.15,74.19,32.17"
TYPES = ("building", "segment", "connector")


def sha256(path):
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for chunk in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def inspect_geojson(path):
    data = json.loads(path.read_text(encoding="utf-8"))
    if data.get("type") != "FeatureCollection":
        raise RuntimeError(f"{path.name}: expected GeoJSON FeatureCollection")
    counts = {}
    invalid = []
    empty = 0
    bounds = []
    for index, feature in enumerate(data.get("features", [])):
        geometry = feature.get("geometry")
        if not geometry:
            empty += 1
            continue
        geom = shape(geometry)
        counts[geom.geom_type] = counts.get(geom.geom_type, 0) + 1
        if geom.is_empty:
            empty += 1
        elif not geom.is_valid and len(invalid) < 20:
            invalid.append({"index": index, "reason": explain_validity(geom)})
        if not geom.is_empty:
            bounds.append(geom.bounds)
    merged_bounds = None
    if bounds:
        merged_bounds = [
            min(item[0] for item in bounds),
            min(item[1] for item in bounds),
            max(item[2] for item in bounds),
            max(item[3] for item in bounds),
        ]
    return {
        "feature_count": len(data.get("features", [])),
        "geometry_types": counts,
        "empty_geometry_count": empty,
        "invalid_geometry_samples": invalid,
        "bounds_wgs84": merged_bounds,
        "sha256": sha256(path),
        "bytes": path.stat().st_size,
    }


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--bbox", default=DEFAULT_BBOX,
                        help="prototype bbox: west,south,east,north")
    parser.add_argument("--out-dir", default="artifacts/overture-gujranwala-prototype")
    args = parser.parse_args()
    values = [float(value) for value in args.bbox.split(",")]
    if len(values) != 4 or not (values[0] < values[2] and values[1] < values[3]):
        raise SystemExit("--bbox must be west,south,east,north")
    out_dir = Path(args.out_dir)
    out_dir.mkdir(parents=True, exist_ok=True)

    report = {
        "status": "prototype_sample_only_not_city_extent",
        "created_at_utc": datetime.now(timezone.utc).isoformat(),
        "bbox_wgs84": values,
        "source": "Overture Maps Foundation cloud-hosted GeoParquet",
        "source_catalog": "https://stac.overturemaps.org/catalog.json",
        "download_tool": "Overture Maps official overturemaps Python CLI",
        "licensing": {
            "building": "ODbL 1.0",
            "segment": "ODbL 1.0",
            "connector": "ODbL 1.0",
            "attribution": "© OpenStreetMap contributors, Overture Maps Foundation",
            "commercial_use": "Permitted subject to ODbL attribution and database share-alike obligations"
        },
        "layers": {}
    }
    for feature_type in TYPES:
        output = out_dir / f"gujranwala_{feature_type}.geojson"
        command = [
            "overturemaps", "download", f"--bbox={args.bbox}",
            "-f", "geojson", "--type", feature_type, "-o", str(output)
        ]
        print("Running:", " ".join(command), flush=True)
        subprocess.run(command, check=True)
        report["layers"][feature_type] = inspect_geojson(output)

    if any(layer["invalid_geometry_samples"] for layer in report["layers"].values()):
        report["qa_status"] = "review_required_invalid_geometries_found"
    elif any(layer["feature_count"] == 0 for layer in report["layers"].values()):
        report["qa_status"] = "review_required_empty_layer"
    else:
        report["qa_status"] = "structural_checks_passed_not_field_verified"

    report_path = out_dir / "overture_acquisition_report.json"
    report_path.write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    print(json.dumps(report, indent=2))
    if report["qa_status"] == "review_required_invalid_geometries_found":
        return 2
    return 0


if __name__ == "__main__":
    sys.exit(main())

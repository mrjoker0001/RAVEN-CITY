#!/usr/bin/env python3
"""Acquire and audit a tiny, non-production Overture Maps Gujranwala sample."""
import argparse
import hashlib
import json
import subprocess
import sys
from collections import Counter
from datetime import datetime, timezone
from pathlib import Path
from statistics import mean, median

from shapely.geometry import box, shape
from shapely.validation import explain_validity

DEFAULT_BBOX = "74.17,32.15,74.19,32.17"
TYPES = ("building", "segment", "connector", "division", "division_area")


def sha256(path):
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for chunk in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def inspect_geojson(path, bbox_values):
    data = json.loads(path.read_text(encoding="utf-8"))
    if data.get("type") != "FeatureCollection":
        raise RuntimeError(f"{path.name}: expected GeoJSON FeatureCollection")
    counts, source_datasets, source_licenses = Counter(), Counter(), Counter()
    invalid, bounds, confidence = [], [], []
    empty = centroids_outside_bbox = 0
    named_division_candidates = []
    bbox = box(*bbox_values)
    for index, feature in enumerate(data.get("features", [])):
        geometry = feature.get("geometry")
        if not geometry:
            empty += 1
            continue
        geom = shape(geometry)
        counts[geom.geom_type] += 1
        if not bbox.covers(geom.centroid):
            centroids_outside_bbox += 1
        properties = feature.get("properties") or {}
        if path.stem.endswith("_division") or path.stem.endswith("_division_area"):
            names = properties.get("names") or {}
            named_division_candidates.append({
                "id": feature.get("id"),
                "name": names.get("primary") or properties.get("name"),
                "subtype": properties.get("subtype"),
                "class": properties.get("class"),
                "admin_level": properties.get("admin_level"),
                "country": properties.get("country"),
                "region": properties.get("region"),
                "parent_division_id": properties.get("parent_division_id"),
                "sources": properties.get("sources", [])
            })
        for source in properties.get("sources", []):
            source_datasets[source.get("dataset", "unknown")] += 1
            source_licenses[source.get("license", "unspecified")] += 1
            value = source.get("confidence")
            if isinstance(value, (int, float)):
                confidence.append(float(value))
        if geom.is_empty:
            empty += 1
        elif not geom.is_valid and len(invalid) < 20:
            invalid.append({"index": index, "reason": explain_validity(geom)})
        if not geom.is_empty:
            bounds.append(geom.bounds)
    merged_bounds = None
    if bounds:
        merged_bounds = [
            min(item[0] for item in bounds), min(item[1] for item in bounds),
            max(item[2] for item in bounds), max(item[3] for item in bounds)
        ]
    confidence_stats = None
    if confidence:
        confidence_stats = {
            "count": len(confidence), "minimum": min(confidence),
            "median": median(confidence), "mean": mean(confidence),
            "maximum": max(confidence),
            "below_0_70": sum(value < 0.70 for value in confidence),
            "at_least_0_70": sum(value >= 0.70 for value in confidence)
        }
    return {
        "feature_count": len(data.get("features", [])),
        "geometry_types": dict(counts),
        "source_dataset_records": dict(source_datasets),
        "named_division_candidates": named_division_candidates[:200],
        "source_licenses": dict(source_licenses),
        "source_confidence": confidence_stats,
        "centroid_outside_bbox_count": centroids_outside_bbox,
        "empty_geometry_count": empty,
        "invalid_geometry_samples": invalid,
        "bounds_wgs84": merged_bounds,
        "sha256": sha256(path),
        "bytes": path.stat().st_size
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
            "building": "ODbL 1.0", "segment": "ODbL 1.0",
            "connector": "ODbL 1.0", "division": "ODbL 1.0",
            "division_area": "ODbL 1.0",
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
        report["layers"][feature_type] = inspect_geojson(output, values)
    if any(layer["invalid_geometry_samples"] for layer in report["layers"].values()):
        report["qa_status"] = "review_required_invalid_geometries_found"
    elif any(layer["feature_count"] == 0 for layer in report["layers"].values()):
        report["qa_status"] = "review_required_empty_layer"
    else:
        report["qa_status"] = "structural_checks_passed_not_field_verified"
    report_path = out_dir / "overture_acquisition_report.json"
    report_path.write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    print(json.dumps(report, indent=2))
    return 2 if report["qa_status"] == "review_required_invalid_geometries_found" else 0


if __name__ == "__main__":
    sys.exit(main())

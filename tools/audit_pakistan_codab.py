#!/usr/bin/env python3
"""Audit the freely published Pakistan COD-AB tehsil GeoJSON archive.

This is a historical administrative reference only. It must never be promoted
to the current PLGA 2025 Town Corporation or playable-city boundary.
"""
import argparse  # audit v2: includes per-feature WGS84 geodesic area and bounds
import hashlib
import json
import re
import zipfile
from pathlib import Path

from shapely.geometry import shape
from pyproj import Geod


def norm(value):
    return re.sub(r"[^a-z0-9]", "", str(value or "").lower())


def first_value(properties, names):
    by_norm = {norm(k): v for k, v in properties.items()}
    for name in names:
        value = by_norm.get(norm(name))
        if value not in (None, ""):
            return value
    return None


def audit_archive(archive_path, output_dir):
    output_dir.mkdir(parents=True, exist_ok=True)
    digest = hashlib.sha256(archive_path.read_bytes()).hexdigest()
    geod = Geod(ellps="WGS84")
    report = {
        "source": "World Food Programme SDI / OCHA COD-AB v01, distributed via EduSpatia",
        "source_url": "https://data.humdata.org/dataset/cod-ab-pak",
        "download_url": "https://eduspatia.com/media/datalibrary/PAK_admin_boundaries/download/PAK_ADM3_tehsils_geojson.zip",
        "source_vintage": "valid from 2022-09-09; reviewed 2024-09-27",
        "licence": "CC BY-IGO (attribution required; cite WFP and OCHA)",
        "archive_sha256": digest,
        "archive_bytes": archive_path.stat().st_size,
        "zip_members": [],
        "geojson_layers": [],
        "gujranwala_matches": [],
        "status": "historical_tehsil_reference_audit",
        "limitations": [
            "Not current PLGA 2025 Town Corporation geometry.",
            "Tehsil boundary is not municipal city boundary or full playable urban extent.",
            "Does not replace authenticated revenue-estate or Town Corporation geometry.",
            "Feature names and geometry must be cross-checked against current legal notifications."
        ]
    }
    with zipfile.ZipFile(archive_path) as zf:
        bad = zf.testzip()
        if bad:
            raise ValueError(f"ZIP CRC failure: {bad}")
        report["zip_members"] = zf.namelist()
        for member in zf.namelist():
            if not member.lower().endswith((".geojson", ".json")):
                continue
            try:
                data = json.loads(zf.read(member))
            except (UnicodeDecodeError, json.JSONDecodeError):
                continue
            if data.get("type") != "FeatureCollection":
                continue
            features = data.get("features", [])
            layer = {
                "file": member,
                "feature_count": len(features),
                "geometry_types": {},
                "property_keys": sorted({
                    key for feature in features
                    for key in (feature.get("properties") or {}).keys()
                }),
                "invalid_geometry_count": 0,
                "empty_geometry_count": 0,
                "bounds": None,
                "gujranwala_feature_count": 0
            }
            all_bounds = []
            selected = []
            for feature in features:
                geom = feature.get("geometry")
                if not geom:
                    layer["empty_geometry_count"] += 1
                    continue
                geom_type = geom.get("type", "unknown")
                layer["geometry_types"][geom_type] = layer["geometry_types"].get(geom_type, 0) + 1
                try:
                    geom_obj = shape(geom)
                    if geom_obj.is_empty:
                        layer["empty_geometry_count"] += 1
                        continue
                    if not geom_obj.is_valid:
                        layer["invalid_geometry_count"] += 1
                    all_bounds.append(geom_obj.bounds)
                except Exception:
                    layer["invalid_geometry_count"] += 1
                    continue
                props = feature.get("properties") or {}
                district = first_value(props, [
                    "adm2_name", "district_name", "district", "parent_district",
                    "admin2_name", "adm2_en"
                ])
                if norm(district) == "gujranwala":
                    selected.append((feature, geom_obj))
            if all_bounds:
                layer["bounds"] = [
                    min(b[0] for b in all_bounds), min(b[1] for b in all_bounds),
                    max(b[2] for b in all_bounds), max(b[3] for b in all_bounds)
                ]
            layer["gujranwala_feature_count"] = len(selected)
            report["geojson_layers"].append(layer)
            if selected:
                out = output_dir / (Path(member).stem + "_gujranwala_only.geojson")
                out.write_text(json.dumps({
                    "type": "FeatureCollection",
                    "name": "Gujranwala tehsil candidates — historical COD-AB v01",
                    "features": [feature for feature, _geom in selected]
                }, ensure_ascii=False), encoding="utf-8")
                report["gujranwala_matches"].append({
                    "source_member": member,
                    "output_file": out.name,
                    "feature_count": len(selected),
                    "features": [{
                        "district": first_value(feature.get("properties") or {}, ["adm2_name", "district_name", "district", "parent_district", "admin2_name"]),
                        "tehsil": first_value(feature.get("properties") or {}, ["adm3_name", "tehsil_name", "tehsil", "shapeName"]),
                        "pcode": first_value(feature.get("properties") or {}, ["adm3_pcode", "tehsil_code", "pcode", "p_code"]),
                        "source_area_sqkm": first_value(feature.get("properties") or {}, ["area_sqkm", "area_km2"]),
                        "geodesic_area_sqkm": round(abs(geod.geometry_area_perimeter(geom)[0]) / 1_000_000, 6),
                        "bounds_wgs84": list(geom.bounds),
                        "geometry_valid": geom.is_valid,
                        "geometry_type": geom.geom_type
                    } for feature, geom in selected]
                })
    if not report["geojson_layers"]:
        raise ValueError("No GeoJSON FeatureCollection found inside source archive.")
    report["status"] = "gujranwala_tehsil_candidates_found" if report["gujranwala_matches"] else "no_gujranwala_parent_match_schema_review_required"
    (output_dir / "codab_audit_report.json").write_text(
        json.dumps(report, indent=2, ensure_ascii=False), encoding="utf-8"
    )
    print(json.dumps({
        "status": report["status"],
        "archive_sha256": digest,
        "layers": report["geojson_layers"],
        "matches": report["gujranwala_matches"]
    }, indent=2))
    if not report["gujranwala_matches"]:
        raise ValueError("No Gujranwala parent-district features matched; inspect source schema before use.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("archive", type=Path)
    parser.add_argument("--out-dir", type=Path, default=Path("codab-audit"))
    args = parser.parse_args()
    audit_archive(args.archive, args.out_dir)

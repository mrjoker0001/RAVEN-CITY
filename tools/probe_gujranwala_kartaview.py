#!/usr/bin/env python3
"""Probe public KartaView street-imagery coverage for an explicit Gujranwala bbox.

This fetches metadata only. It does not download or redistribute photographs.
The unauthenticated API is rate-limited; keep the conservative default pacing.
"""
import argparse
import hashlib
import json
import math
import time
import urllib.parse
import urllib.request
from datetime import datetime, timezone
from pathlib import Path

API_URL = "https://api.kartaview.org/2.0/photo/"
USER_AGENT = "RAVEN-CITY-GIS-research/1.0 (coverage metadata probe)"
DEFAULT_MAX_POINTS = 8
DEFAULT_DELAY_SECONDS = 36.5  # conservative for the documented 100 requests/hour public tier


def parse_bbox(value):
    try:
        west, south, east, north = (float(part.strip()) for part in value.split(","))
    except (TypeError, ValueError) as exc:
        raise argparse.ArgumentTypeError("bbox must be west,south,east,north") from exc
    if not (-180 <= west < east <= 180 and -90 <= south < north <= 90):
        raise argparse.ArgumentTypeError("bbox coordinates must be ordered WGS84 degrees")
    return west, south, east, north


def make_grid(bbox, spacing_m, max_points):
    west, south, east, north = bbox
    if spacing_m <= 0 or max_points < 1:
        raise ValueError("spacing_m and max_points must be positive")
    mid_lat = (south + north) / 2.0
    lat_step = spacing_m / 111_320.0
    cos_lat = max(0.01, math.cos(math.radians(mid_lat)))
    lon_step = spacing_m / (111_320.0 * cos_lat)
    rows = max(1, math.ceil((north - south) / lat_step))
    cols = max(1, math.ceil((east - west) / lon_step))
    points = []
    for row in range(rows):
        lat = min(north, south + (row + 0.5) * (north - south) / rows)
        for col in range(cols):
            lon = min(east, west + (col + 0.5) * (east - west) / cols)
            points.append((round(lat, 7), round(lon, 7)))
    if len(points) <= max_points:
        return points, len(points)
    # Deterministic spatially spread sample; never exceed the configured API budget.
    indexes = [round(i * (len(points) - 1) / (max_points - 1)) for i in range(max_points)] if max_points > 1 else [len(points) // 2]
    return [points[index] for index in indexes], len(points)


def fetch_nearby(lat, lon, zoom_level=15, timeout=30):
    query = urllib.parse.urlencode({
        "lat": lat,
        "lng": lon,
        "zoomLevel": zoom_level,
        "join": "sequence",
        "orderBy": "id",
        "orderDirection": "desc",
    })
    request = urllib.request.Request(
        API_URL + "?" + query,
        headers={"User-Agent": USER_AGENT, "Accept": "application/json"},
    )
    with urllib.request.urlopen(request, timeout=timeout) as response:
        payload = json.loads(response.read().decode("utf-8"))
    result = payload.get("result", {}) if isinstance(payload, dict) else {}
    rows = result.get("data", []) if isinstance(result, dict) else []
    if isinstance(rows, dict):
        rows = [rows]
    if not isinstance(rows, list):
        raise ValueError("Unexpected KartaView API result.data format")
    return rows


def photo_to_feature(photo):
    lat = photo.get("lat") or photo.get("matchLat")
    lon = photo.get("lng") or photo.get("matchLng")
    if lat is None or lon is None:
        return None
    lat, lon = float(lat), float(lon)
    if not (-90 <= lat <= 90 and -180 <= lon <= 180):
        return None
    props = {
        "provider": "KartaView",
        "photo_id": str(photo.get("id", "")),
        "sequence_id": str(photo.get("sequenceId", "")),
        "sequence_index": photo.get("sequenceIndex"),
        "shot_date": photo.get("shotDate"),
        "heading_degrees": photo.get("heading"),
        "visibility": photo.get("visibility"),
        "quality_status": photo.get("qualityStatus"),
        "license": "CC BY-SA 4.0 (verify current platform terms and attribution)",
        "asset_policy": "metadata_only_no_photo_file_downloaded",
    }
    return {
        "type": "Feature",
        "geometry": {"type": "Point", "coordinates": [lon, lat]},
        "properties": props,
    }


def build_report(bbox, points, possible_points, spacing_m, zoom_level, delay, features):
    sequences = sorted({f["properties"]["sequence_id"] for f in features if f["properties"]["sequence_id"]})
    dates = sorted({f["properties"]["shot_date"] for f in features if f["properties"]["shot_date"]})
    return {
        "schema_version": 1,
        "provider": "KartaView public photos API",
        "api_url": API_URL,
        "retrieved_at_utc": datetime.now(timezone.utc).isoformat(),
        "query_bbox_wgs84": list(bbox),
        "grid_spacing_m_approx": spacing_m,
        "zoom_level": zoom_level,
        "requested_sample_points": len(points),
        "possible_grid_points_before_cap": possible_points,
        "request_delay_seconds": delay,
        "photo_feature_count_deduplicated": len(features),
        "unique_sequence_count": len(sequences),
        "capture_dates_observed": dates,
        "sequence_ids_observed": sequences,
        "license_note": "KartaView platform documentation states contributed images are CC BY-SA 4.0; confirm per-item attribution/current terms before any reuse.",
        "limitations": [
            "A zero-result sample does not prove there is no imagery elsewhere in the bbox.",
            "Sample points are not a complete spatial coverage query.",
            "This report contains metadata only and does not grant permission to redistribute photo files.",
        ],
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--bbox", required=True, type=parse_bbox, help="west,south,east,north WGS84 bbox; must be a reviewed extent")
    parser.add_argument("--spacing-m", type=float, default=2000.0)
    parser.add_argument("--max-points", type=int, default=DEFAULT_MAX_POINTS)
    parser.add_argument("--delay-seconds", type=float, default=DEFAULT_DELAY_SECONDS)
    parser.add_argument("--zoom-level", type=int, default=15)
    parser.add_argument("--out", type=Path, default=Path("godot/data/research/gujranwala_kartaview_coverage.geojson"))
    parser.add_argument("--report", type=Path, default=Path("godot/data/research/gujranwala_kartaview_coverage_report.json"))
    args = parser.parse_args()
    if args.delay_seconds < 0:
        parser.error("--delay-seconds cannot be negative")
    sample_points, possible_points = make_grid(args.bbox, args.spacing_m, args.max_points)
    by_id = {}
    request_errors = []
    for index, (lat, lon) in enumerate(sample_points):
        try:
            rows = fetch_nearby(lat, lon, args.zoom_level)
            for row in rows:
                feature = photo_to_feature(row)
                if feature is None:
                    continue
                key = feature["properties"]["photo_id"] or json.dumps(feature["geometry"], sort_keys=True)
                by_id[key] = feature
        except Exception as exc:  # preserve the failing sample in the report
            request_errors.append({"sample_index": index, "lat": lat, "lon": lon, "error": str(exc)})
        if index + 1 < len(sample_points) and args.delay_seconds:
            time.sleep(args.delay_seconds)
    features = list(by_id.values())
    collection = {"type": "FeatureCollection", "name": "gujranwala_kartaview_coverage_metadata", "features": features}
    report = build_report(args.bbox, sample_points, possible_points, args.spacing_m, args.zoom_level, args.delay_seconds, features)
    report["request_errors"] = request_errors
    geojson_bytes = (json.dumps(collection, ensure_ascii=False, indent=2) + "\n").encode("utf-8")
    args.out.parent.mkdir(parents=True, exist_ok=True)
    args.report.parent.mkdir(parents=True, exist_ok=True)
    args.out.write_bytes(geojson_bytes)
    report["geojson_sha256"] = hashlib.sha256(geojson_bytes).hexdigest()
    args.report.write_text(json.dumps(report, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(json.dumps({
        "sample_points": len(sample_points),
        "possible_grid_points": possible_points,
        "photo_features": len(features),
        "unique_sequences": report["unique_sequence_count"],
        "request_errors": len(request_errors),
        "geojson": str(args.out),
        "report": str(args.report),
    }, indent=2))
    if request_errors:
        raise SystemExit(2)


if __name__ == "__main__":
    main()

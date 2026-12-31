#!/usr/bin/env python3
"""Search Copernicus Data Space STAC for Sentinel-2 L2A scene metadata.

Outputs scene metadata and footprints only. It never downloads raster assets.
The bbox is a research search extent and must not be described as an official
city or municipal boundary. Long date ranges are split into bounded periods so
a 100-item page limit cannot silently hide older scenes.
"""
import argparse
import calendar
import hashlib
import json
import time
import urllib.request
from datetime import date, datetime, timedelta, timezone
from pathlib import Path

STAC_SEARCH_URL = "https://stac.opensearch.dataspace.copernicus.eu/v1/search"
USER_AGENT = "RAVEN-CITY-GIS-research/1.0 (Sentinel-2 scene catalogue)"


def parse_bbox(value):
    try:
        west, south, east, north = (float(part.strip()) for part in value.split(","))
    except (TypeError, ValueError) as exc:
        raise argparse.ArgumentTypeError("bbox must be west,south,east,north") from exc
    if not (-180 <= west < east <= 180 and -90 <= south < north <= 90):
        raise argparse.ArgumentTypeError("bbox coordinates must be ordered WGS84 degrees")
    return [west, south, east, north]


def date_windows(start_date, end_date, period_months=6):
    """Return inclusive date windows with no gaps or overlaps."""
    start = date.fromisoformat(start_date)
    end = date.fromisoformat(end_date)
    if start > end or period_months < 1:
        raise ValueError("Invalid date range or period_months")
    windows = []
    cursor = start
    while cursor <= end:
        month_index = cursor.month - 1 + period_months
        next_year = cursor.year + month_index // 12
        next_month = month_index % 12 + 1
        next_month_start = date(next_year, next_month, 1)
        period_end = min(end, next_month_start - timedelta(days=1))
        windows.append((cursor.isoformat(), period_end.isoformat()))
        cursor = period_end + timedelta(days=1)
    return windows


def make_search_payload(bbox, start_date, end_date, max_cloud, limit):
    return {
        "collections": ["sentinel-2-l2a"],
        "bbox": bbox,
        "datetime": f"{start_date}T00:00:00Z/{end_date}T23:59:59Z",
        "limit": limit,
        "query": {"eo:cloud_cover": {"lt": max_cloud}},
        "sortby": [{"field": "datetime", "direction": "desc"}],
    }


def search_catalogue(payload, timeout=60):
    body = json.dumps(payload).encode("utf-8")
    request = urllib.request.Request(
        STAC_SEARCH_URL,
        data=body,
        method="POST",
        headers={
            "User-Agent": USER_AGENT,
            "Accept": "application/geo+json, application/json",
            "Content-Type": "application/json",
        },
    )
    with urllib.request.urlopen(request, timeout=timeout) as response:
        result = json.loads(response.read().decode("utf-8"))
    if not isinstance(result, dict) or not isinstance(result.get("features"), list):
        raise ValueError("Unexpected STAC ItemSearch response: expected a FeatureCollection")
    return result


def item_properties(item):
    props = item.get("properties", {})
    assets = item.get("assets", {})
    links = item.get("links", [])
    item_link = next((link.get("href") for link in links if link.get("rel") == "self"), None)
    return {
        "provider": "Copernicus Data Space Ecosystem",
        "collection": item.get("collection", "sentinel-2-l2a"),
        "item_id": item.get("id"),
        "datetime": props.get("datetime"),
        "cloud_cover_percent": props.get("eo:cloud_cover"),
        "platform": props.get("platform"),
        "instruments": props.get("instruments"),
        "processing_level": props.get("processing:level"),
        "epsg": props.get("proj:epsg"),
        "item_metadata_url": item_link,
        "asset_keys": sorted(assets.keys()),
        "asset_policy": "catalogue_metadata_only_no_raster_downloaded",
    }


def build_outputs(stac_result):
    features = []
    inventory = []
    for item in stac_result.get("features", []):
        geometry = item.get("geometry")
        if not geometry:
            continue
        props = item_properties(item)
        inventory.append(props)
        features.append({
            "type": "Feature",
            "geometry": geometry,
            "properties": {
                "item_id": props["item_id"],
                "datetime": props["datetime"],
                "cloud_cover_percent": props["cloud_cover_percent"],
                "platform": props["platform"],
                "epsg": props["epsg"],
                "collection": props["collection"],
            },
        })
    return inventory, {"type": "FeatureCollection", "name": "gujranwala_sentinel2_scene_footprints", "features": features}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--bbox", required=True, type=parse_bbox, help="west,south,east,north WGS84 research search extent (not an official city boundary)")
    parser.add_argument("--start-date", default="2025-01-01")
    parser.add_argument("--end-date", default="2026-12-31")
    parser.add_argument("--period-months", type=int, default=6, help="Split long date ranges into periods; default 6 months")
    parser.add_argument("--delay-seconds", type=float, default=1.1, help="Pause between STAC requests to respect unauthenticated rate limits")
    parser.add_argument("--max-cloud", type=float, default=25.0)
    parser.add_argument("--limit", type=int, default=100, help="Maximum items per period (1-100)")
    parser.add_argument("--out", type=Path, default=Path("godot/data/research/gujranwala_sentinel2_footprints.geojson"))
    parser.add_argument("--report", type=Path, default=Path("godot/data/research/gujranwala_sentinel2_inventory.json"))
    args = parser.parse_args()
    if args.max_cloud < 0 or args.max_cloud > 100:
        parser.error("--max-cloud must be between 0 and 100")
    if args.limit < 1 or args.limit > 100:
        parser.error("--limit must be between 1 and 100")
    if args.period_months < 1 or args.delay_seconds < 0:
        parser.error("--period-months must be positive and --delay-seconds cannot be negative")
    try:
        start = date.fromisoformat(args.start_date)
        end = date.fromisoformat(args.end_date)
        windows = date_windows(args.start_date, args.end_date, args.period_months)
    except ValueError:
        parser.error("dates must use YYYY-MM-DD and start-date must not be after end-date")

    inventory_by_id = {}
    footprints_by_id = {}
    query_log = []
    search_errors = []
    for index, (period_start, period_end) in enumerate(windows):
        payload = make_search_payload(args.bbox, period_start, period_end, args.max_cloud, args.limit)
        try:
            stac_result = search_catalogue(payload)
            inventory, collection = build_outputs(stac_result)
            for item in inventory:
                key = item.get("item_id") or item.get("item_metadata_url")
                inventory_by_id[key] = item
            for feature in collection["features"]:
                key = feature["properties"].get("item_id")
                footprints_by_id[key] = feature
            query_log.append({
                "start_date": period_start,
                "end_date": period_end,
                "returned_items": len(inventory),
                "at_limit_possible_truncation": len(inventory) >= args.limit,
            })
        except Exception as exc:
            search_errors.append({
                "start_date": period_start,
                "end_date": period_end,
                "error": f"{type(exc).__name__}: {exc}",
            })
        if index + 1 < len(windows) and args.delay_seconds:
            time.sleep(args.delay_seconds)

    if not inventory_by_id:
        raise RuntimeError("No Sentinel-2 items were retrieved in any date window: " + json.dumps(search_errors))
    inventory = sorted(inventory_by_id.values(), key=lambda item: item.get("datetime") or "", reverse=True)
    footprints = {
        "type": "FeatureCollection",
        "name": "gujranwala_sentinel2_scene_footprints",
        "features": sorted(footprints_by_id.values(), key=lambda feature: feature["properties"].get("datetime") or "", reverse=True),
    }
    args.out.parent.mkdir(parents=True, exist_ok=True)
    args.report.parent.mkdir(parents=True, exist_ok=True)
    geojson_bytes = (json.dumps(footprints, ensure_ascii=False, indent=2) + "\n").encode("utf-8")
    args.out.write_bytes(geojson_bytes)
    report = {
        "schema_version": 1,
        "provider": "Copernicus Data Space Ecosystem STAC",
        "endpoint": STAC_SEARCH_URL,
        "collection": "sentinel-2-l2a",
        "retrieved_at_utc": datetime.now(timezone.utc).isoformat(),
        "query_bbox_wgs84": args.bbox,
        "search_extent_type": "research_envelope_not_official_city_or_municipal_boundary",
        "requested_datetime": f"{args.start_date}T00:00:00Z/{args.end_date}T23:59:59Z",
        "period_months": args.period_months,
        "max_cloud_cover_percent_exclusive": args.max_cloud,
        "requested_limit_per_period": args.limit,
        "query_log": query_log,
        "search_errors": search_errors,
        "possible_truncation_periods": [entry for entry in query_log if entry["at_limit_possible_truncation"]],
        "returned_item_count": len(inventory),
        "inventory": inventory,
        "geojson_sha256": hashlib.sha256(geojson_bytes).hexdigest(),
        "asset_policy": "metadata_and_footprints_only_no_raster_downloaded",
    }
    args.report.write_text(json.dumps(report, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(json.dumps({
        "periods_queried": len(query_log),
        "returned_items": len(inventory),
        "search_errors": len(search_errors),
        "possible_truncation_periods": len(report["possible_truncation_periods"]),
        "geojson": str(args.out),
        "inventory": str(args.report),
    }, indent=2))
    if search_errors:
        raise SystemExit(2)


if __name__ == "__main__":
    main()

"""Validation helpers for the source-backed Gujranwala POI registry."""
import json
from pathlib import Path


def validate_registry(data):
    errors = []
    if data.get("schema_version") != 1:
        errors.append("schema_version must be 1")
    if data.get("project") != "RAVEN CITY":
        errors.append("project must be RAVEN CITY")
    sources = data.get("sources")
    records = data.get("records")
    if not isinstance(sources, list):
        errors.append("sources must be a list")
        sources = []
    if not isinstance(records, list):
        errors.append("records must be a list")
        records = []
    source_ids = [s.get("id") for s in sources if isinstance(s, dict)]
    if len(source_ids) != len(set(source_ids)):
        errors.append("source IDs must be unique")
    source_id_set = set(source_ids)
    record_ids = []
    for index, record in enumerate(records):
        if not isinstance(record, dict):
            errors.append(f"record {index} must be an object")
            continue
        for field in ("id", "name", "category", "scope", "location_status", "geometry_status"):
            if not record.get(field):
                errors.append(f"record {index} missing {field}")
        record_id = record.get("id")
        if record_id:
            record_ids.append(record_id)
        for source_id in record.get("source_ids", []):
            if source_id not in source_id_set:
                errors.append(f"{record_id}: unknown source ID {source_id}")
        coords = record.get("coordinates_lon_lat")
        if coords is not None:
            if (not isinstance(coords, list) or len(coords) != 2
                    or not all(isinstance(v, (int, float)) for v in coords)):
                errors.append(f"{record_id}: coordinates_lon_lat must be [longitude, latitude]")
            elif not (-180 <= coords[0] <= 180 and -90 <= coords[1] <= 90):
                errors.append(f"{record_id}: coordinate outside WGS84 range")
    if len(record_ids) != len(set(record_ids)):
        errors.append("record IDs must be unique")
    discovery = data.get("discovery_only_leads", [])
    if not isinstance(discovery, list):
        errors.append("discovery_only_leads must be a list")
        discovery = []
    discovery_ids = []
    for index, lead in enumerate(discovery):
        if not isinstance(lead, dict):
            errors.append(f"discovery lead {index} must be an object")
            continue
        for field in ("id", "name", "category", "address_candidate", "verification_status"):
            if not lead.get(field):
                errors.append(f"discovery lead {index} missing {field}")
        if lead.get("id"):
            discovery_ids.append(lead["id"])
        for source_id in lead.get("source_ids", []):
            if source_id not in source_id_set:
                errors.append(f"{lead.get('id')}: unknown source ID {source_id}")
    if len(discovery_ids) != len(set(discovery_ids)):
        errors.append("discovery lead IDs must be unique")
    for section_name in ("police_directory",):
        section = data.get(section_name, {})
        for index, item in enumerate(section.get("address_candidates", [])):
            source_id = item.get("source_id")
            if source_id not in source_id_set:
                errors.append(f"{section_name} address {index}: unknown source ID {source_id}")
            if not item.get("name") or not item.get("address"):
                errors.append(f"{section_name} address {index}: name and address required")
    for section_name in ("road_corridor_candidates", "bridge_candidates", "pasrur_road_settlement_candidates"):
        for index, item in enumerate(data.get(section_name, [])):
            source_id = item.get("source_id")
            if source_id not in source_id_set:
                errors.append(f"{section_name} item {index}: unknown source ID {source_id}")
            if not item.get("name"):
                errors.append(f"{section_name} item {index}: name required")
    for section_name in ("rescue_station_candidates", "government_office_candidates", "school_data_sources"):
        for index, item in enumerate(data.get(section_name, [])):
            source_id = item.get("source_id")
            if source_id not in source_id_set:
                errors.append(f"{section_name} item {index}: unknown source ID {source_id}")
            if section_name == "rescue_station_candidates":
                coords = item.get("coordinates_lon_lat")
                if (not isinstance(coords, list) or len(coords) != 2
                        or not all(isinstance(v, (int, float)) for v in coords)
                        or not (-180 <= coords[0] <= 180 and -90 <= coords[1] <= 90)):
                    errors.append(f"{section_name} item {index}: invalid WGS84 longitude/latitude")
    watchlist = data.get("founder_watchlist", [])
    for index, item in enumerate(watchlist):
        if not isinstance(item, dict) or not item.get("id") or not item.get("name"):
            errors.append(f"watchlist item {index} needs id and name")
    return errors


def main():
    path = Path(__file__).resolve().parents[1] / "godot/data/gujranwala_poi_registry.json"
    data = json.loads(path.read_text(encoding="utf-8"))
    errors = validate_registry(data)
    if errors:
        raise SystemExit("\n".join(errors))
    print(f"Valid POI registry: {len(data['records'])} records, {len(data['sources'])} sources")


if __name__ == "__main__":
    main()

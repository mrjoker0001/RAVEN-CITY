"""Regression tests for the Gujranwala POI source registry and discovery leads."""

import json
import unittest
from pathlib import Path

from tools.validate_gujranwala_poi_registry import validate_registry


class GujranwalaPOIRegistryTests(unittest.TestCase):
    def test_repository_registry_file_is_valid(self):
        path = Path(__file__).resolve().parents[1] / "godot/data/gujranwala_poi_registry.json"
        data = json.loads(path.read_text(encoding="utf-8"))
        self.assertEqual(validate_registry(data), [])

    def test_valid_registry_seed(self):
        data = {
            "schema_version": 1,
            "project": "RAVEN CITY",
            "sources": [{"id": "official", "url": "https://example.org"}],
            "records": [{
                "id": "hospital-1", "name": "Hospital", "category": "hospital",
                "scope": "city", "location_status": "candidate",
                "geometry_status": "pending", "source_ids": ["official"],
                "coordinates_lon_lat": [74.19, 32.16]
            }],
            "founder_watchlist": [{"id": "bridge-1", "name": "Bridge"}]
        }
        self.assertEqual(validate_registry(data), [])

    def test_discovery_leads_are_validated(self):
        data = {
            "schema_version": 1, "project": "RAVEN CITY",
            "sources": [{"id": "map"}], "records": [],
            "discovery_only_leads": [{
                "id": "lead-1", "name": "Mall", "category": "mall",
                "address_candidate": "GT Road", "verification_status": "pending",
                "source_ids": ["map"]
            }],
            "founder_watchlist": []
        }
        self.assertEqual(validate_registry(data), [])

    def test_rescue_station_coordinate_candidates_are_validated(self):
        data = {
            "schema_version": 1, "project": "RAVEN CITY",
            "sources": [{"id": "pdma"}], "records": [],
            "rescue_station_candidates": [{
                "name": "Rescue Station", "source_id": "pdma",
                "coordinates_lon_lat": [74.18, 32.16]
            }],
            "founder_watchlist": []
        }
        self.assertEqual(validate_registry(data), [])

    def test_bridge_and_road_corridor_candidates_need_sources(self):
        data = {
            "schema_version": 1, "project": "RAVEN CITY",
            "sources": [{"id": "pmu"}], "records": [],
            "road_corridor_candidates": [{
                "id": "road-1", "name": "Pasrur Road 1", "source_id": "pmu"
            }],
            "bridge_candidates": [{
                "name": "Canal bridge", "source_id": "pmu"
            }],
            "founder_watchlist": []
        }
        self.assertEqual(validate_registry(data), [])

    def test_duplicate_record_ids_are_rejected(self):
        record = {
            "id": "same", "name": "Place", "category": "poi", "scope": "city",
            "location_status": "candidate", "geometry_status": "pending"
        }
        data = {"schema_version": 1, "project": "RAVEN CITY",
                "sources": [], "records": [record, dict(record)],
                "founder_watchlist": []}
        self.assertIn("record IDs must be unique", validate_registry(data))

    def test_unknown_source_is_rejected(self):
        record = {
            "id": "place", "name": "Place", "category": "poi", "scope": "city",
            "location_status": "candidate", "geometry_status": "pending",
            "source_ids": ["missing"]
        }
        data = {"schema_version": 1, "project": "RAVEN CITY",
                "sources": [], "records": [record], "founder_watchlist": []}
        self.assertTrue(any("unknown source ID" in e for e in validate_registry(data)))

    def test_invalid_coordinate_order_or_range_is_rejected(self):
        record = {
            "id": "place", "name": "Place", "category": "poi", "scope": "city",
            "location_status": "candidate", "geometry_status": "pending",
            "coordinates_lon_lat": [250, 32]
        }
        data = {"schema_version": 1, "project": "RAVEN CITY",
                "sources": [], "records": [record], "founder_watchlist": []}
        self.assertTrue(any("outside WGS84 range" in e for e in validate_registry(data)))


if __name__ == "__main__":
    unittest.main()

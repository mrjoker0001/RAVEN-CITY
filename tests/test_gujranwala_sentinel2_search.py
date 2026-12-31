import importlib.util
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SCRIPT = ROOT / "tools" / "search_gujranwala_sentinel2.py"
SPEC = importlib.util.spec_from_file_location("sentinel2_search", SCRIPT)
MODULE = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(MODULE)


class Sentinel2CatalogueSearchTests(unittest.TestCase):
    def test_bbox_parser_rejects_invalid_order(self):
        with self.assertRaises(Exception):
            MODULE.parse_bbox("74.2,32.2,74.1,32.3")

    def test_search_payload_has_bbox_date_cloud_filter_and_collection(self):
        payload = MODULE.make_search_payload(
            [74.0, 31.9, 74.4, 32.4], "2025-01-01", "2026-12-31", 20, 50
        )
        self.assertEqual(payload["collections"], ["sentinel-2-l2a"])
        self.assertEqual(payload["bbox"], [74.0, 31.9, 74.4, 32.4])
        self.assertEqual(payload["query"]["eo:cloud_cover"]["lt"], 20)
        self.assertEqual(payload["limit"], 50)


    def test_date_windows_cover_long_range_without_gaps(self):
        windows = MODULE.date_windows("2025-01-15", "2026-12-31", 6)
        self.assertEqual(windows[0], ("2025-01-15", "2025-06-30"))
        self.assertEqual(windows[-1], ("2026-07-01", "2026-12-31"))
        self.assertEqual(len(windows), 4)
        for index in range(1, len(windows)):
            from datetime import date, timedelta
            previous_end = date.fromisoformat(windows[index - 1][1])
            current_start = date.fromisoformat(windows[index][0])
            self.assertEqual(current_start, previous_end + timedelta(days=1))

    def test_build_outputs_preserves_footprints_and_scene_metadata(self):
        item = {
            "type": "Feature",
            "id": "S2A_TEST",
            "collection": "sentinel-2-l2a",
            "geometry": {"type": "Polygon", "coordinates": [[[74, 32], [75, 32], [75, 33], [74, 32]]]},
            "properties": {"datetime": "2026-05-01T05:00:00Z", "eo:cloud_cover": 8.5, "platform": "sentinel-2a", "proj:epsg": 32643},
            "assets": {"B02": {"href": "https://example.invalid/B02.jp2"}},
            "links": [{"rel": "self", "href": "https://example.invalid/item.json"}],
        }
        inventory, collection = MODULE.build_outputs({"features": [item]})
        self.assertEqual(len(inventory), 1)
        self.assertEqual(inventory[0]["item_id"], "S2A_TEST")
        self.assertEqual(inventory[0]["asset_keys"], ["B02"])
        self.assertNotIn("href", inventory[0])
        self.assertEqual(collection["features"][0]["properties"]["cloud_cover_percent"], 8.5)

    def test_items_without_geometry_are_not_emitted(self):
        inventory, collection = MODULE.build_outputs({"features": [{"id": "no-geometry"}]})
        self.assertEqual(inventory, [])
        self.assertEqual(collection["features"], [])


if __name__ == "__main__":
    unittest.main()

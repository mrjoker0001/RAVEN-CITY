import importlib.util
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SCRIPT = ROOT / "tools" / "probe_gujranwala_kartaview.py"
SPEC = importlib.util.spec_from_file_location("kartaview_probe", SCRIPT)
MODULE = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(MODULE)


class KartaViewCoverageProbeTests(unittest.TestCase):
    def test_bbox_parser_rejects_invalid_order(self):
        with self.assertRaises(Exception):
            MODULE.parse_bbox("74.2,32.2,74.1,32.3")

    def test_grid_is_bounded_by_api_budget(self):
        points, possible = MODULE.make_grid((74.0, 32.0, 74.2, 32.2), 500, 8)
        self.assertGreater(possible, 8)
        self.assertEqual(len(points), 8)
        self.assertEqual(len(set(points)), 8)

    def test_grid_keeps_single_point_for_small_bbox(self):
        points, possible = MODULE.make_grid((74.0, 32.0, 74.001, 32.001), 2000, 8)
        self.assertEqual(possible, 1)
        self.assertEqual(len(points), 1)

    def test_photo_metadata_becomes_geojson_point_without_image_url(self):
        feature = MODULE.photo_to_feature({
            "id": 123,
            "sequenceId": 456,
            "sequenceIndex": 7,
            "lat": 32.16,
            "lng": 74.18,
            "shotDate": "2025-01-02",
            "heading": 90,
            "fileurlProc": "https://example.invalid/photo.jpg",
        })
        self.assertEqual(feature["geometry"]["coordinates"], [74.18, 32.16])
        self.assertEqual(feature["properties"]["photo_id"], "123")
        self.assertNotIn("fileurlProc", feature["properties"])
        self.assertEqual(feature["properties"]["asset_policy"], "metadata_only_no_photo_file_downloaded")

    def test_missing_or_invalid_coordinates_are_skipped(self):
        self.assertIsNone(MODULE.photo_to_feature({"id": 1}))
        self.assertIsNone(MODULE.photo_to_feature({"id": 2, "lat": 100, "lng": 74}))


if __name__ == "__main__":
    unittest.main()

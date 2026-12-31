import json
import unittest
from pathlib import Path

from pyproj import Geod
from shapely.geometry import shape


ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "godot/data/reference/historical"
GEOJSON = DATA / "gujranwala_codab_tehsil_context.geojson"
METADATA = DATA / "gujranwala_codab_tehsil_context_metadata.json"


class GujranwalaCodabReferenceTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.collection = json.loads(GEOJSON.read_text(encoding="utf-8"))
        cls.metadata = json.loads(METADATA.read_text(encoding="utf-8"))
        cls.geod = Geod(ellps="WGS84")

    def test_reference_is_explicitly_historical_context(self):
        self.assertEqual(self.metadata["source_vintage"], "valid from 2022-09-09; reviewed 2024-09-27")
        self.assertIn("CC BY-IGO", self.metadata["licence"])
        limitations = " ".join(self.metadata["limitations"]).lower()
        self.assertIn("not current plga 2025", limitations)
        self.assertIn("not municipal city boundary", limitations)

    def test_only_four_gujranwala_district_tehsils_are_present(self):
        features = self.collection["features"]
        self.assertEqual(len(features), 4)
        expected = {
            "PK60901": "Gujranwala",
            "PK60902": "Kamoke",
            "PK60903": "Nowshera Virkan",
            "PK60904": "Wazirabad",
        }
        actual = {
            feature["properties"]["adm3_pcode"]: feature["properties"]["adm3_name"]
            for feature in features
        }
        self.assertEqual(actual, expected)
        for feature in features:
            props = feature["properties"]
            self.assertEqual(props["adm0_name"], "Pakistan")
            self.assertEqual(props["adm1_name"], "Punjab")
            self.assertEqual(props["adm2_name"], "Gujranwala")

    def test_geometries_are_valid_and_areas_match_source(self):
        metadata_features = {
            item["pcode"]: item
            for match in self.metadata["gujranwala_matches"]
            for item in match["features"]
        }
        for feature in self.collection["features"]:
            props = feature["properties"]
            geometry = shape(feature["geometry"])
            self.assertFalse(geometry.is_empty)
            self.assertTrue(geometry.is_valid)
            self.assertEqual(geometry.geom_type, "Polygon")
            geodesic_area_km2 = abs(self.geod.geometry_area_perimeter(geometry)[0]) / 1_000_000
            source_area_km2 = float(props["area_sqkm"])
            self.assertAlmostEqual(geodesic_area_km2, source_area_km2, delta=0.001)
            self.assertAlmostEqual(
                geodesic_area_km2,
                metadata_features[props["adm3_pcode"]]["geodesic_area_sqkm"],
                delta=0.001,
            )

    def test_reference_readme_exists(self):
        self.assertTrue((DATA / "README.md").is_file())


if __name__ == "__main__":
    unittest.main()

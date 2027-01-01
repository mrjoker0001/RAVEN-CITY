import json
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "godot" / "data" / "gujranwala_plga_2025_demarcation.json"


class GujranwalaPLGA2025Tests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = json.loads(DATA.read_text(encoding="utf-8"))

    def test_legal_order_and_corrigendum_are_recorded(self):
        basis = self.data["legal_basis"]
        self.assertEqual(basis["order_number"], "SOR(LG)5-1/2026(Gujranwala)")
        self.assertEqual(basis["gazette_notification_number"], "35 of 2026")
        self.assertEqual(basis["corrigendum_date"], "2026-03-25")
        self.assertEqual(basis["corrigendum_replaces_date"], "2026-03-14")
        self.assertEqual(basis["corrigendum_gazette_publication_date"], "2026-03-30")

    def test_three_city_town_corporations_and_corrected_totals(self):
        areas = self.data["gujranwala_city_town_corporations"]
        self.assertEqual([a["slug"] for a in areas], ["khiali_town", "aroop_town", "peoples_town"])
        self.assertEqual([len(a["revenue_estates"]) for a in areas], [19, 25, 22])
        self.assertEqual([a["total_population"] for a in areas], [1039575, 945186, 918911])
        self.assertEqual(sum(a["total_population"] for a in areas), 2903672)
        self.assertEqual(sum(a["union_councils"] for a in areas), 115)

    def test_estate_population_sums_match_corrigendum_totals(self):
        for area in self.data["gujranwala_city_town_corporations"]:
            self.assertEqual(
                sum(e["population"] for e in area["revenue_estates"]),
                area["total_population"],
                area["gazette_name"],
            )

    def test_data_does_not_claim_to_contain_boundary_geometry(self):
        provenance = self.data["source_provenance"]
        self.assertIn("geometry_not_acquired", self.data["status"])
        self.assertTrue(self.data["status"].startswith("provisional_"))
        self.assertFalse(provenance["official_hosted_pdf_url_verified"])
        self.assertIn("No boundary polygon", provenance["geometry_status"])
        self.assertTrue(self.data["interpretation"]["no_polygon_inference"])


if __name__ == "__main__":
    unittest.main()

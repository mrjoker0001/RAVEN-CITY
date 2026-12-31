import importlib.util
import json
import tempfile
import unittest
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SCRIPT = ROOT / "tools" / "extract_gujranwala_boundary_candidates.py"
SPEC = importlib.util.spec_from_file_location("candidate_extractor", SCRIPT)
MODULE = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(MODULE)


class BoundaryCandidateExtractorTests(unittest.TestCase):
    def test_extracts_polygon_name_folder_hole_and_provenance(self):
        kml = """<?xml version="1.0" encoding="UTF-8"?>
        <kml xmlns="http://www.opengis.net/kml/2.2"><Document><name>District Plan</name>
          <Folder><name>Municipal Layers</name><Placemark><name>MC Boundary 2019</name>
            <description>candidate only</description><Polygon>
              <outerBoundaryIs><LinearRing><coordinates>
                74.0,32.0,0 74.1,32.0,0 74.1,32.1,0 74.0,32.0,0
              </coordinates></LinearRing></outerBoundaryIs>
              <innerBoundaryIs><LinearRing><coordinates>
                74.02,32.02,0 74.03,32.02,0 74.03,32.03,0 74.02,32.02,0
              </coordinates></LinearRing></innerBoundaryIs>
            </Polygon>
          </Placemark></Folder></Document></kml>"""
        with tempfile.TemporaryDirectory() as tmp:
            tmp = Path(tmp)
            kmz = tmp / "sample.kmz"
            out = tmp / "candidates.geojson"
            manifest = tmp / "manifest.json"
            with zipfile.ZipFile(kmz, "w") as archive:
                archive.writestr("doc.kml", kml)
            import subprocess, sys
            subprocess.run([
                sys.executable, str(SCRIPT), str(kmz),
                "--out", str(out), "--manifest", str(manifest)
            ], check=True, capture_output=True, text=True)
            collection = json.loads(out.read_text(encoding="utf-8"))
            metadata = json.loads(manifest.read_text(encoding="utf-8"))
            self.assertEqual(len(collection["features"]), 1)
            feature = collection["features"][0]
            self.assertEqual(feature["properties"]["name"], "MC Boundary 2019")
            self.assertEqual(feature["properties"]["folder_path"], "District Plan / Municipal Layers")
            self.assertEqual(feature["geometry"]["type"], "Polygon")
            self.assertEqual(len(feature["geometry"]["coordinates"]), 2)
            self.assertEqual(feature["properties"]["review_status"], "unreviewed_candidate_not_selected")
            self.assertEqual(metadata["polygon_candidate_count"], 1)
            self.assertEqual(len(metadata["source_sha256"]), 64)

    def test_rejects_unclosed_ring(self):
        ring = """<LinearRing><coordinates>
          74.0,32.0 74.1,32.0 74.1,32.1 74.0,32.1
        </coordinates></LinearRing>"""
        node = MODULE.ET.fromstring(ring)
        with self.assertRaises(ValueError):
            MODULE.parse_ring_container(node)

    def test_extracts_multi_geometry_as_multipolygon(self):
        kml = """<kml xmlns="http://www.opengis.net/kml/2.2"><Document>
          <Folder><name>MC Layers</name><Placemark><name>MC 2019 split parts</name>
            <MultiGeometry>
              <Polygon><outerBoundaryIs><LinearRing><coordinates>
                74.0,32.0 74.1,32.0 74.1,32.1 74.0,32.0
              </coordinates></LinearRing></outerBoundaryIs></Polygon>
              <Polygon><outerBoundaryIs><LinearRing><coordinates>
                74.2,32.0 74.3,32.0 74.3,32.1 74.2,32.0
              </coordinates></LinearRing></outerBoundaryIs></Polygon>
            </MultiGeometry>
          </Placemark></Folder></Document></kml>"""
        root = MODULE.ET.fromstring(kml)
        features = []
        MODULE.walk(root, [], features)
        self.assertEqual(len(features), 1)
        self.assertEqual(features[0]["geometry"]["type"], "MultiPolygon")
        self.assertEqual(len(features[0]["geometry"]["coordinates"]), 2)
        self.assertEqual(features[0]["properties"]["folder_path"], "MC Layers")

    def test_rejects_out_of_range_coordinate(self):
        ring = """<LinearRing><coordinates>
          74.0,32.0 181.0,32.0 74.1,32.1 74.0,32.0
        </coordinates></LinearRing>"""
        node = MODULE.ET.fromstring(ring)
        with self.assertRaises(ValueError):
            MODULE.parse_ring_container(node)

    def test_skips_non_polygon_placemarks_without_claiming_candidates(self):
        kml = """<kml xmlns="http://www.opengis.net/kml/2.2"><Document>
          <Placemark><name>Road marker</name><Point><coordinates>74.0,32.0</coordinates></Point></Placemark>
        </Document></kml>"""
        root = MODULE.ET.fromstring(kml)
        features = []
        MODULE.walk(root, [], features)
        self.assertEqual(features, [])


if __name__ == "__main__":
    unittest.main()

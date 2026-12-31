import importlib.util
import unittest
from pathlib import Path

from pyproj import Transformer
from shapely.geometry import LineString, Point, Polygon, mapping, shape
from shapely.ops import transform

ROOT = Path(__file__).resolve().parents[1]
SCRIPT = ROOT / "tools" / "chunk_gujranwala_geojson.py"
SPEC = importlib.util.spec_from_file_location("gujranwala_chunker", SCRIPT)
MODULE = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(MODULE)


class GujranwalaMetricChunkTests(unittest.TestCase):
    def setUp(self):
        self.to_wgs = Transformer.from_crs("EPSG:32643", "EPSG:4326", always_xy=True).transform

    def collection(self):
        # Test geometries are defined in metres, then transformed to WGS84.
        polygon = transform(self.to_wgs, Polygon([
            (500100, 3558100), (502100, 3558100),
            (502100, 3559100), (500100, 3559100),
            (500100, 3558100),
        ], holes=[[
            (500400, 3558300), (500700, 3558300),
            (500700, 3558600), (500400, 3558600),
            (500400, 3558300),
        ]]))
        line = transform(self.to_wgs, LineString([(499900, 3558500), (502100, 3558500)]))
        point = transform(self.to_wgs, Point(501500, 3559500))
        return {"type": "FeatureCollection", "features": [
            {"type": "Feature", "id": "building-1", "properties": {"building": "yes"}, "geometry": mapping(polygon)},
            {"type": "Feature", "id": "road-1", "properties": {"highway": "residential"}, "geometry": mapping(line)},
            {"type": "Feature", "id": "poi-1", "properties": {"amenity": "school"}, "geometry": mapping(point)},
        ]}

    def test_clips_cross_tile_features_and_preserves_holes_and_ids(self):
        chunks, summary = MODULE.chunk_collection(self.collection(), 1000, 32643)
        self.assertGreaterEqual(len(chunks), 4)
        all_features = [f for payload in chunks.values() for f in payload["features"]]
        self.assertEqual({f["id"] for f in all_features}, {"building-1", "road-1", "poi-1"})
        self.assertTrue(any(f["properties"]["raven_chunk_clipped"] for f in all_features))
        clipped_polygons = [
            f for f in all_features
            if f["id"] == "building-1" and f["geometry"]["type"] in {"Polygon", "MultiPolygon"}
        ]
        self.assertTrue(clipped_polygons)
        def has_hole(feature):
            geom = shape(feature["geometry"])
            polygons = [geom] if geom.geom_type == "Polygon" else list(geom.geoms)
            return any(len(polygon.interiors) > 0 for polygon in polygons)
        self.assertTrue(any(has_hole(f) for f in clipped_polygons),
                        "polygon holes must survive metric clipping")
        to_metric = Transformer.from_crs("EPSG:4326", "EPSG:32643", always_xy=True).transform
        for (ix, iy), payload in chunks.items():
            for feature in payload["features"]:
                geom = transform(to_metric, shape(feature["geometry"]))
                min_x, min_y, max_x, max_y = geom.bounds
                self.assertGreaterEqual(min_x, ix * 1000 - 0.05)
                self.assertGreaterEqual(min_y, iy * 1000 - 0.05)
                self.assertLessEqual(max_x, (ix + 1) * 1000 + 0.05)
                self.assertLessEqual(max_y, (iy + 1) * 1000 + 0.05)
        self.assertEqual(summary["projection_epsg"], 32643)

    def test_rejects_invalid_geometry(self):
        bad = {"type": "FeatureCollection", "features": [
            {"type": "Feature", "properties": {}, "geometry": {
                "type": "Polygon", "coordinates": [[
                    [74.18, 32.16], [74.19, 32.17], [74.19, 32.16],
                    [74.18, 32.17], [74.18, 32.16]
                ]]
            }}
        ]}
        with self.assertRaises(ValueError):
            MODULE.chunk_collection(bad, 1000, 32643)

    def test_rejects_non_positive_tile_size(self):
        with self.assertRaises(ValueError):
            MODULE.chunk_collection(self.collection(), 0, 32643)


if __name__ == "__main__":
    unittest.main()

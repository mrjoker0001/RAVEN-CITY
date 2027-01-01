import unittest

from tools.osm_road_graph import build_road_graph


class RoadGraphTests(unittest.TestCase):
    def test_shared_endpoints_form_junction_candidate(self):
        features = [
            {"id": "a", "properties": {"highway": "residential"}, "geometry": {
                "type": "LineString", "coordinates": [[74.0, 32.0], [74.001, 32.0]]}},
            {"id": "b", "properties": {"highway": "tertiary"}, "geometry": {
                "type": "LineString", "coordinates": [[74.001, 32.0], [74.002, 32.0]]}},
            {"id": "c", "properties": {"highway": "service"}, "geometry": {
                "type": "LineString", "coordinates": [[74.001, 32.0], [74.001, 32.001]]}},
        ]
        graph = build_road_graph(features, "fixture")
        self.assertEqual(graph["edge_count"], 3)
        self.assertEqual(graph["junction_candidate_count"], 1)
        self.assertEqual(graph["junction_candidates"][0]["degree"], 3)

    def test_interior_exported_vertex_connects_terminating_road(self):
        features = [
            {"id": "main", "properties": {"highway": "primary"}, "geometry": {
                "type": "LineString", "coordinates": [[74.0, 32.0], [74.001, 32.0], [74.002, 32.0]]}},
            {"id": "side", "properties": {"highway": "residential"}, "geometry": {
                "type": "LineString", "coordinates": [[74.001, 32.0], [74.001, 32.001]]}},
        ]
        graph = build_road_graph(features)
        self.assertEqual(graph["edge_count"], 3)
        candidate = next(x for x in graph["junction_candidates"] if x["coordinate"] == [74.001, 32.0])
        self.assertEqual(candidate["degree"], 3)

    def test_nearby_but_unmatched_endpoints_are_not_snapped(self):
        features = [
            {"id": "a", "properties": {"highway": "residential"}, "geometry": {
                "type": "LineString", "coordinates": [[74.0, 32.0], [74.001, 32.0]]}},
            {"id": "b", "properties": {"highway": "residential"}, "geometry": {
                "type": "LineString", "coordinates": [[74.00101, 32.0], [74.002, 32.0]]}},
        ]
        graph = build_road_graph(features)
        self.assertEqual(graph["junction_candidate_count"], 0)
        self.assertEqual(graph["node_count"], 4)

    def test_different_explicit_layers_do_not_connect(self):
        features = [
            {"id": "surface", "properties": {"highway": "primary", "layer": "0"}, "geometry": {
                "type": "LineString", "coordinates": [[74.0, 32.0], [74.001, 32.0]]}},
            {"id": "bridge", "properties": {"highway": "primary", "bridge": "yes", "layer": "1"}, "geometry": {
                "type": "LineString", "coordinates": [[74.001, 32.0], [74.002, 32.0]]}},
            {"id": "side", "properties": {"highway": "residential", "layer": "0"}, "geometry": {
                "type": "LineString", "coordinates": [[74.001, 32.0], [74.001, 32.001]]}},
        ]
        graph = build_road_graph(features)
        self.assertEqual(graph["junction_candidate_count"], 0)
        self.assertEqual(len([n for n in graph["nodes"] if n["coordinate"] == [74.001, 32.0]]), 2)

    def test_mapped_controls_are_preserved(self):
        features = [
            {"id": "signal-1", "properties": {"highway": "traffic_signals",
             "traffic_signals": "signals"}, "geometry": {
                "type": "Point", "coordinates": [74.001, 32.0]}}
        ]
        graph = build_road_graph(features)
        self.assertEqual(graph["mapped_control_count"], 1)
        self.assertEqual(graph["mapped_controls"][0]["control"], "traffic_signals")

    def test_explicit_road_width_is_preserved_and_fallback_marked(self):
        features = [
            {"id": "mapped", "properties": {"highway": "primary", "width": "12 m"}, "geometry": {
                "type": "LineString", "coordinates": [[74.0, 32.0], [74.001, 32.0]]}},
            {"id": "estimated", "properties": {"highway": "residential"}, "geometry": {
                "type": "LineString", "coordinates": [[74.0, 32.001], [74.001, 32.001]]}},
        ]
        graph = build_road_graph(features)
        mapped = next(edge for edge in graph["edges"] if edge["source_feature_id"] == "mapped")
        estimated = next(edge for edge in graph["edges"] if edge["source_feature_id"] == "estimated")
        self.assertEqual(mapped["road_width_m"], 12.0)
        self.assertFalse(mapped["road_width_is_estimated"])
        self.assertEqual(estimated["road_width_m"], 5.2)
        self.assertTrue(estimated["road_width_is_estimated"])

    def test_bridge_metadata_is_kept_on_edge(self):
        features = [
            {"id": "bridge-1", "properties": {"highway": "primary",
             "bridge": "yes", "layer": "1"}, "geometry": {
                "type": "LineString", "coordinates": [[74.0, 32.0], [74.001, 32.0]]}}
        ]
        graph = build_road_graph(features)
        self.assertEqual(graph["edges"][0]["bridge"], "yes")
        self.assertEqual(graph["edges"][0]["layer"], "1")


if __name__ == "__main__":
    unittest.main()

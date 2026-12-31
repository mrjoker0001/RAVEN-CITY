import importlib.util
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch
from urllib.error import URLError

ROOT = Path(__file__).resolve().parents[1]
SCRIPT = ROOT / "tools" / "osm_extract_download.py"
SPEC = importlib.util.spec_from_file_location("osm_extract_download", SCRIPT)
MODULE = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(MODULE)


class FakeResponse:
    def __init__(self, data):
        self.data = data

    def __enter__(self):
        return self

    def __exit__(self, *args):
        return False

    def read(self, size=-1):
        if size < 0:
            data, self.data = self.data, b""
            return data
        data, self.data = self.data[:size], self.data[size:]
        return data


class OSMExtractDownloadTests(unittest.TestCase):
    def test_falls_back_to_second_source_after_first_network_error(self):
        with tempfile.TemporaryDirectory() as tmp:
            destination = Path(tmp) / "pakistan.osm.pbf"
            payload = b"valid-pbf-test-data"
            with patch.object(MODULE.urllib.request, "urlopen", side_effect=[URLError("offline"), FakeResponse(payload)]):
                result = MODULE.download_osm_pbf(["https://first.invalid/file", "https://download.bbbike.org/file"], destination, min_bytes=1)
            self.assertEqual(destination.read_bytes(), payload)
            self.assertEqual(result["provider"], "BBBike")
            self.assertEqual(result["source_url"], "https://download.bbbike.org/file")

    def test_rejects_too_small_download_and_cleans_partial_file(self):
        with tempfile.TemporaryDirectory() as tmp:
            destination = Path(tmp) / "pakistan.osm.pbf"
            with patch.object(MODULE.urllib.request, "urlopen", return_value=FakeResponse(b"tiny")):
                with self.assertRaises(RuntimeError):
                    MODULE.download_osm_pbf(["https://first.invalid/file"], destination, min_bytes=100)
            self.assertFalse(destination.exists())
            self.assertFalse((destination.parent / (destination.name + ".part")).exists())

    def test_provider_identification(self):
        self.assertEqual(MODULE.provider_for_url("https://download.geofabrik.de/asia/pakistan-latest.osm.pbf"), "Geofabrik")
        self.assertEqual(MODULE.provider_for_url("https://data.bbbike.org/osm/pbf/region/asia/pakistan.osm.pbf"), "BBBike")


if __name__ == "__main__":
    unittest.main()

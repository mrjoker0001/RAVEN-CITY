#!/usr/bin/env python3
"""Clip a validated OSM GeoJSON extract into metric, streamable city chunks.

Chunking is a technical staging step, not a claim that the source extent is a
complete city. The default projection is UTM zone 43N (EPSG:32643), suitable
for Gujranwala. Output geometries are clipped to exact metric tile bounds and
written back as WGS84 GeoJSON.
"""
import argparse
import hashlib
import json
import math
from pathlib import Path

from pyproj import Transformer
from shapely.geometry import box, mapping, shape
from shapely.ops import transform


def sha256_file(path):
    digest = hashlib.sha256()
    with Path(path).open("rb") as stream:
        for chunk in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def load_collection(path):
    data = json.loads(Path(path).read_text(encoding="utf-8"))
    if data.get("type") != "FeatureCollection" or not isinstance(data.get("features"), list):
        raise ValueError("Input must be a GeoJSON FeatureCollection.")
    if not data["features"]:
        raise ValueError("Input FeatureCollection is empty.")
    return data


def chunk_collection(collection, tile_size_m=1000, epsg=32643):
    if tile_size_m <= 0:
        raise ValueError("tile_size_m must be positive")
    to_metric = Transformer.from_crs("EPSG:4326", f"EPSG:{epsg}", always_xy=True).transform
    to_wgs84 = Transformer.from_crs(f"EPSG:{epsg}", "EPSG:4326", always_xy=True).transform

    projected = []
    min_x = min_y = math.inf
    max_x = max_y = -math.inf
    for index, feature in enumerate(collection["features"]):
        if not isinstance(feature, dict) or feature.get("type") != "Feature":
            raise ValueError(f"Feature {index} is not a GeoJSON Feature")
        geom_data = feature.get("geometry")
        if not isinstance(geom_data, dict):
            raise ValueError(f"Feature {index} has no geometry")
        geom = shape(geom_data)
        if geom.is_empty or not geom.is_valid:
            raise ValueError(f"Feature {index} has empty or invalid geometry")
        metric = transform(to_metric, geom)
        if metric.is_empty or not metric.is_valid:
            raise ValueError(f"Feature {index} becomes empty or invalid after projection")
        projected.append((index, feature, metric))
        bx0, by0, bx1, by1 = metric.bounds
        min_x, min_y = min(min_x, bx0), min(min_y, by0)
        max_x, max_y = max(max_x, bx1), max(max_y, by1)

    min_ix = math.floor(min_x / tile_size_m)
    max_ix = math.floor(max_x / tile_size_m)
    min_iy = math.floor(min_y / tile_size_m)
    max_iy = math.floor(max_y / tile_size_m)
    chunks = {}

    for ix in range(min_ix, max_ix + 1):
        for iy in range(min_iy, max_iy + 1):
            tile = box(ix * tile_size_m, iy * tile_size_m,
                       (ix + 1) * tile_size_m, (iy + 1) * tile_size_m)
            out_features = []
            clipped_count = 0
            for index, original, geom in projected:
                if not geom.intersects(tile):
                    continue
                clipped = geom.intersection(tile)
                if clipped.is_empty:
                    continue
                if not clipped.is_valid:
                    raise ValueError(f"Clipping feature {index} produced invalid geometry in tile {ix}_{iy}")
                clipped_count += int(not geom.equals(clipped))
                wgs = transform(to_wgs84, clipped)
                props = dict(original.get("properties") or {})
                props["raven_source_feature_index"] = index
                props["raven_chunk_clipped"] = not geom.equals(clipped)
                out_features.append({
                    "type": "Feature",
                    "id": original.get("id", index),
                    "properties": props,
                    "geometry": mapping(wgs),
                })
            if out_features:
                chunks[(ix, iy)] = {
                    "features": out_features,
                    "clipped_feature_count": clipped_count,
                    "tile_bounds_utm_m": [
                        ix * tile_size_m, iy * tile_size_m,
                        (ix + 1) * tile_size_m, (iy + 1) * tile_size_m,
                    ],
                }

    return chunks, {
        "projected_extent_utm_m": [min_x, min_y, max_x, max_y],
        "tile_size_m": tile_size_m,
        "projection_epsg": epsg,
        "grid_range": {"min_x": min_ix, "max_x": max_ix, "min_y": min_iy, "max_y": max_iy},
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--input", type=Path, default=Path("godot/data/generated/gujranwala_core.geojson"))
    parser.add_argument("--metadata", type=Path, default=Path("godot/data/generated/source_metadata.json"))
    parser.add_argument("--out-dir", type=Path, default=Path("godot/data/generated/gujranwala_chunks"))
    parser.add_argument("--tile-size-m", type=int, default=1000)
    parser.add_argument("--epsg", type=int, default=32643)
    args = parser.parse_args()

    collection = load_collection(args.input)
    chunks, summary = chunk_collection(collection, args.tile_size_m, args.epsg)
    if not chunks:
        raise RuntimeError("No non-empty chunks were generated.")

    args.out_dir.mkdir(parents=True, exist_ok=True)
    source_metadata = json.loads(args.metadata.read_text(encoding="utf-8")) if args.metadata.exists() else {}
    index = {
        "schema_version": 1,
        "dataset_id": "raven_city_gujranwala_metric_chunks",
        "status": "prototype_extent_chunked_not_full_city",
        "source_geojson": str(args.input),
        "source_geojson_sha256": sha256_file(args.input),
        "source_boundary_name": source_metadata.get("name", "unknown"),
        "source_boundary_source": source_metadata.get("boundary_source", "unknown"),
        "source_boundary_confidence": source_metadata.get("boundary_confidence", "unknown"),
        "source_extent_method": source_metadata.get("extent_method", "unknown"),
        **summary,
        "chunk_count": len(chunks),
        "chunks": [],
        "geometry_policy": "Every chunk geometry is clipped to its exact metric tile rectangle; shared boundary edges may appear in adjacent chunks.",
    }
    for (ix, iy), payload in sorted(chunks.items()):
        chunk_id = f"x{ix}_y{iy}"
        path = args.out_dir / f"{chunk_id}.geojson"
        fc = {"type": "FeatureCollection", "name": chunk_id, "features": payload["features"]}
        encoded = (json.dumps(fc, ensure_ascii=False, separators=(",", ":")) + "\n").encode("utf-8")
        path.write_bytes(encoded)
        index["chunks"].append({
            "id": chunk_id,
            "file": path.name,
            "feature_count": len(payload["features"]),
            "clipped_feature_count": payload["clipped_feature_count"],
            "tile_bounds_utm_m": payload["tile_bounds_utm_m"],
            "geojson_sha256": hashlib.sha256(encoded).hexdigest(),
        })
    index_path = args.out_dir / "chunk_index.json"
    index_path.write_text(json.dumps(index, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(json.dumps({
        "status": index["status"],
        "chunk_count": index["chunk_count"],
        "feature_count": sum(item["feature_count"] for item in index["chunks"]),
        "tile_size_m": args.tile_size_m,
        "projection_epsg": args.epsg,
        "index": str(index_path),
    }, indent=2))


if __name__ == "__main__":
    main()

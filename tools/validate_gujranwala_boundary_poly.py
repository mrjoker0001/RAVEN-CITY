#!/usr/bin/env python3
"""Audit an Osmosis .poly boundary before it is used for Gujranwala OSM clipping.

This is a structural/geometric sanity check, not proof that the boundary is
legally current or represents the intended game-coverage area.
"""
import argparse
import json
import math
import sys
from pathlib import Path


def fail(message):
    print(f"ERROR: {message}", file=sys.stderr)
    raise SystemExit(1)


def parse_poly(path):
    lines = Path(path).read_text(encoding="utf-8-sig").splitlines()
    if not lines or not lines[0].strip():
        fail("Missing polygon name on first line.")
    name = lines[0].strip()
    rings = []
    current_name = None
    current = []
    ended_file = False

    for line_no, raw in enumerate(lines[1:], start=2):
        value = raw.strip()
        if not value:
            continue
        if value == "END":
            if current_name is None:
                ended_file = True
                break
            if len(current) < 4:
                fail(f"Ring {current_name!r} has fewer than four coordinate rows.")
            if current[0] != current[-1]:
                fail(f"Ring {current_name!r} is not closed (first/last coordinates differ).")
            rings.append({
                "name": current_name,
                "role": "hole" if current_name.startswith("!") else "outer",
                "coordinates": current,
            })
            current_name, current = None, []
            continue
        if current_name is None:
            current_name = value
            continue
        parts = value.split()
        if len(parts) != 2:
            fail(f"Line {line_no}: expected longitude and latitude.")
        try:
            lon, lat = map(float, parts)
        except ValueError:
            fail(f"Line {line_no}: coordinate is not numeric.")
        if not (math.isfinite(lon) and math.isfinite(lat)):
            fail(f"Line {line_no}: coordinate is not finite.")
        if not (-180 <= lon <= 180 and -90 <= lat <= 90):
            fail(f"Line {line_no}: coordinate outside WGS84 range.")
        current.append([lon, lat])

    if current_name is not None:
        fail(f"Ring {current_name!r} is missing END.")
    if not ended_file:
        fail("Missing final END marker.")
    if not rings:
        fail("No polygon rings found.")
    return name, rings


def signed_area_km2(coords):
    # Equirectangular local approximation is adequate for a QA summary only.
    mean_lat = math.radians(sum(p[1] for p in coords[:-1]) / (len(coords) - 1))
    x_scale = 111.320 * math.cos(mean_lat)
    y_scale = 110.574
    area = 0.0
    for a, b in zip(coords, coords[1:]):
        ax, ay = a[0] * x_scale, a[1] * y_scale
        bx, by = b[0] * x_scale, b[1] * y_scale
        area += ax * by - bx * ay
    return area / 2.0


def point_in_ring(point, ring):
    x, y = point
    inside = False
    coords = ring["coordinates"]
    for a, b in zip(coords, coords[1:]):
        x1, y1 = a
        x2, y2 = b
        if (y1 > y) != (y2 > y):
            crossing_x = (x2 - x1) * (y - y1) / (y2 - y1) + x1
            if x < crossing_x:
                inside = not inside
    return inside


def audit(path):
    name, rings = parse_poly(path)
    outers = [r for r in rings if r["role"] == "outer"]
    holes = [r for r in rings if r["role"] == "hole"]
    if not outers:
        fail("No outer rings found; every ring is marked as a hole.")

    all_points = [p for ring in rings for p in ring["coordinates"]]
    bounds = [
        min(p[0] for p in all_points), min(p[1] for p in all_points),
        max(p[0] for p in all_points), max(p[1] for p in all_points),
    ]
    if not (bounds[0] < bounds[2] and bounds[1] < bounds[3]):
        fail("Boundary has zero-width or zero-height extent.")

    for hole in holes:
        probe = hole["coordinates"][0]
        if not any(point_in_ring(probe, outer) for outer in outers):
            fail(f"Hole ring {hole['name']!r} is not inside any outer ring.")

    outer_area = sum(abs(signed_area_km2(r["coordinates"])) for r in outers)
    hole_area = sum(abs(signed_area_km2(r["coordinates"])) for r in holes)
    net_area = outer_area - hole_area
    if net_area <= 0:
        fail("Net approximate area is not positive.")

    return {
        "status": "passed",
        "format": "Osmosis .poly",
        "polygon_name": name,
        "ring_count": len(rings),
        "outer_ring_count": len(outers),
        "hole_ring_count": len(holes),
        "coordinate_count": len(all_points),
        "bbox_wsen": bounds,
        "approx_outer_area_km2": round(outer_area, 3),
        "approx_hole_area_km2": round(hole_area, 3),
        "approx_net_area_km2": round(net_area, 3),
        "checks": [
            "WGS84 coordinate ranges",
            "finite numeric coordinates",
            "ring closure and minimum vertex count",
            "outer-ring presence",
            "hole first-point containment",
            "non-zero extent and positive approximate area"
        ],
        "limitations": [
            "Does not verify legal/current administrative status or intended game coverage.",
            "Does not detect every self-intersection, overlap, duplicate ring or topology defect.",
            "Area is an equirectangular approximation for QA only.",
            "Must be cross-checked against authoritative planning maps and a second source."
        ]
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("polygon", help="Osmosis .poly boundary file")
    parser.add_argument("--report", help="Optional path to write the JSON audit report")
    args = parser.parse_args()
    result = audit(args.polygon)
    result["input_file"] = Path(args.polygon).name
    output = json.dumps(result, indent=2)
    if args.report:
        Path(args.report).write_text(output + "\n", encoding="utf-8")
    print(output)


if __name__ == "__main__":
    main()

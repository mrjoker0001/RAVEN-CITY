# Gujranwala geospatial data pipeline

This workflow downloads the Geofabrik Pakistan OpenStreetMap extract, clips a
small small central-city prototype tile, filters useful map features, and exports
GeoJSON for the Godot importer.

## Run
GitHub → Actions → **Build Gujranwala OSM tile** → Run workflow.
Download the `raven-city-gujranwala-osm` artifact and place its files in
`godot/data/generated/` in a local project copy.

## Important geography and licensing notes
- The current rectangle is a practical first development tile around central
  Gujranwala, not an official municipal/district boundary.
- Its bounds are [west, south, east, north] = [74.17, 32.15, 74.19, 32.17].
- OSM geometry and tags are source material, not a claim of photorealistic
  building accuracy. Landmark geometry, facade detail, road dressing and
  validation remain separate production work.
- Credit OpenStreetMap contributors and comply with ODbL 1.0 when distributing
  derived database data. Keep source metadata with the exported tile.
- The workflow stores generated data as an artifact, not in Git history, to
  avoid committing large source-derived files.

## Godot importer status

`godot/scripts/gujranwala_geojson_world.gd` converts the generated GeoJSON
into an initial 3D blockout: road ribbons, extruded building footprints,
park/grass surfaces and mapped water areas. Road and building meshes receive
basic collision. The initial feature cap is 4,000 to reduce first-load pressure
on Android. This is an early importer, not production city streaming or final
visual quality; holes in polygon footprints, detailed intersections, lane
markings, facade kits, road furniture and district chunk streaming remain
future work. The main scene selects this importer only when the generated
GeoJSON file exists; otherwise the existing movement prototype remains.

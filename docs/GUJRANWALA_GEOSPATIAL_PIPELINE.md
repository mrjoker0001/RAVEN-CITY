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

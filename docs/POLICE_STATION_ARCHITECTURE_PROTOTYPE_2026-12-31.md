# Police Station Architecture Prototype — exterior and public lobby (2026-12-31)

## Purpose and status
This is an original, modular Godot greybox architecture prototype for validating the police-station frontage, entry interaction, collision shell and public lobby layout. It is not a scan, replica, or geolocated representation of any named Gujranwala police station. Final realistic materials, signage, furniture, lighting, and locally verified architectural details remain future asset work.

## Included geometry
- Single-storey public-facing block with parapet roof, modest entrance canopy, columns, plinth and front sign.
- Split front wall and reusable hinged public entrance door; player can approach and interact using the existing door system.
- Main shell and floor collision, front windows with simple security bars, reception counter, waiting benches and information board.
- Rear staff area partitioned behind a locked staff-only door, using the existing access-state logic.
- Generic English/Urdu sign text; no official badge, insignia, station name or exact real-world footprint is copied.

## Integration boundary
The scene is placed only in the fallback prototype world at a temporary test position. It is deliberately not placed on the imported Gujranwala GIS map because no verified station coordinates, surveyed footprint, or entrance orientation has been established. It does not represent an actual CPO directory station location.

## Files
- `godot/scenes/police_station_prototype.tscn`
- `godot/scripts/police_station_prototype.gd`
- `godot/scripts/main.gd` fallback-world integration

## Validation
GitHub files are re-fetched for persistence and structural review. Godot editor import, GDScript parse, collision walk-through and Android performance have not been run in this environment. The greybox is a layout/prototype milestone, not final high-fidelity art.

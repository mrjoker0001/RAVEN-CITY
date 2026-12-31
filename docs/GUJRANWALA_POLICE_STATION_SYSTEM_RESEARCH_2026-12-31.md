# Gujranwala Police Station System — directory and gameplay foundation (2026-12-31)

## Official directory evidence
The current Punjab Police CPO Gujranwala directory groups station names under ten circles: Cantt, Kamonki, Khiali, Kotwali, Model Town, Nosheher Virkan, Peoples Colony, Qila Dedar Singh, Satellite Town and Wazirabad. Names are captured in `godot/data/gujranwala_police_stations.json`.

The district Annual Policing Plan 2024-25 is a different dated snapshot: it says 24 police stations and shows three divisions plus its own circle groupings. The current official directory includes Wazirabad-area entries that are not presented in the same way in that document. The data preserves this discrepancy; it does not silently treat old counts as current or infer exact jurisdiction boundaries.

Sources:
- https://www.punjabpolice.gov.pk/GujranwalaDirectory
- https://punjabpolice.gov.pk/system/files/Gujranawala%202024-2025.pdf#page=7

## Operating model
Punjab Police Rules describe the officer in charge of a police station as responsible for local station management and policing within station jurisdiction. The Rules also describe roll calls, duty allocation and inspection before officers proceed on duty. These are represented as gameplay roster/shift data, not a legal or operational simulator.

Sources:
- https://pakrailwayspolice.gov.pk/SiteImage/Misc/files/Punjab-Police-Rules-III.pdf#page=33
- https://pakrailwayspolice.gov.pk/SiteImage/Misc/files/Punjab-Police-Rules-III.pdf#page=35

## Implementation
- Added station directory JSON with official circle/station names and evidence notes.
- Added `RavenPoliceStationManager` for station lookup, staff roster/shift assignment, duty status, vehicle parking register, station-scoped patrol registration and incident dispatch through the existing patrol director.
- Integrated manager at startup after the patrol director.
- Station ID is used as a gameplay jurisdiction key until official jurisdiction polygons and surveyed station positions are obtained.
- Elite Force remains a separate district-level specialist coordinator; no unverified local base assignment.

## Unknowns and limits
No surveyed station coordinates, building footprints, interiors, parking capacities, named current SHOs, staff rosters or local fleet assignments asserted. No staff or vehicles auto-spawn. No real calls or emergency service integration. Godot runtime and Android validation pending.

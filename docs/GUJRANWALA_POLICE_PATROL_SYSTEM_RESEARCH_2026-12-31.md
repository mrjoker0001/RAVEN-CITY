# Gujranwala Police Patrol System — Research and Gameplay Foundation
Date: 31 December 2026

## District-specific operating evidence
The official Gujranwala Annual Policing Plan 2024–25 lists the following measures under protection of life, property and liberty:
- Senior officer (DMO) supervision of patrolling.
- 15 helpline activation.
- Establishment of Dolphin Force.
- Regular 24-hour patrolling.
- Establishment of Haider Force to enhance patrolling.
- Mounted patrolling in narrow city streets.
- Naqa bandies / special naqa bandies / general holdups and SOS naqa bandies by senior-officer order.
- Foot patrolling in congested areas.
Source: https://punjabpolice.gov.pk/system/files/Gujranawala%202024-2025.pdf#page=13

The plan establishes the presence/intent of these patrol approaches, but it does not publish Haider Force vehicle model, livery, staffing, exact route, horse count, stable location or live shift rosters. Those details remain unknown.

## Dolphin Force: fleet transition and command
- Gujranwala's 2024–25 vehicle table lists 60 CB-X 500 motorcycles. This is a dated inventory, not proof all 60 were serviceable or deployed at the same time.
- Punjab Police's 2026 official press statement says Dolphin Force command/control is to be placed under local SHOs and work is underway to acquire modern electric bikes: https://punjabpolice.gov.pk/node/27947
- 2026 reports describe approval/procurement of 500 150cc motorcycles to replace heavy bikes. The exact model and Gujranwala allocation/delivery are not established: https://e.jang.com.pk/detail?id=1152062
- Therefore preserve separate historical/current-reference and proposed replacement fleet variants. Do not replace the CB500X model with an invented 150cc bike or claim electric bikes have been delivered.

## Mounted Police
Gujranwala's district plan explicitly includes mounted patrolling in narrow city streets. Punjab Police Rules describe mounted police use for suitable patrolling, crowd control and traffic assistance: https://www.pakrailwayspolice.gov.pk/SiteImage/Misc/files/Punjab-Police-Rules-I.pdf#page=122
No exact Gujranwala horse count, breed, stable address, uniform detail or daily route is asserted. Stable and horse assets require local reference research.

## Gameplay system implemented in this update
New files:
- `godot/data/pakistan_police_patrol_system.json`: evidence-qualified unit types, incident types, command model, route suitability and limitations.
- `godot/scripts/police_patrol_director.gd`: reusable dispatch manager with unit registration, incident creation, nearest eligible unit selection within a jurisdiction, dispatch/arrival/completion state transitions, off-duty handling and summary snapshots.
- `godot/scripts/main.gd`: attaches the director node at startup. No police NPCs or unverified fleet assets are auto-spawned.

Unit classes are represented as data templates only: Dolphin motorcycle patrol, Haider Force patrol (vehicle identity unknown), mounted patrol, foot patrol and traffic warden patrol. Gameplay systems must register actual units with positions and jurisdictions. This prevents the district's inventory counts from being misused as automatic spawn counts.

## Current limitations / validation
- Dispatch is a gameplay simulation only; it does not connect to the real 15 helpline or police systems.
- The director selects an eligible nearest unit but does not yet calculate road-network paths, traffic, line-of-sight or vehicle travel time.
- No police units are auto-created because exact live availability, model and appearance are not verified.
- No Godot runtime or Android device test was available in this update; script syntax and in-game behavior remain pending validation.

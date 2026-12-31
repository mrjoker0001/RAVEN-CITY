# RAVEN CITY — Pakistan Environment & Player Prototype

This is a lightweight Godot 4.x prototype for Android testing.

## Open on Android
1. Download the branch ZIP from GitHub and extract it.
2. In Godot, choose **Import**.
3. Select `godot/project.godot` inside the extracted repository folder.
4. Open the project and press Play.

## Current prototype
- Procedural sky and sunlight
- Green test terrain and road markings
- Placeholder buildings and trees
- Basic third-person capsule character
- Follow camera with touch-drag look control
- On-screen virtual joystick on the lower-left

## Controls
- Hold and drag the lower-left joystick to move.
- Drag on the right side of the screen to rotate the camera.
- Desktop keyboard fallback: arrow keys / UI directions.

The character is a temporary capsule placeholder, not a final human model. Buildings and vegetation are placeholders, not real Gujranwala assets or a geographically accurate Pakistan map. This branch has not yet been run or benchmarked on the target phone. Test on the Samsung Galaxy A17 before adding heavier assets.


## Vehicle asset previews
- A standalone Honda CB500X dimensioned primitive blockout preview is available at `scenes/cb500x_dimensioned_blockout.tscn`.
- It is a first scale/silhouette study using procedural primitives, not a finished realistic motorcycle or playable vehicle. It is not wired into the main game scene. Open it directly in Godot to inspect after import; Android/Godot runtime validation is still pending.
- The police version is intentionally not assigned official insignia, exact livery or accessories until Gujranwala-specific visual evidence is verified.

- A standalone Toyota Hilux Revo 2021-refresh double-cab blockout is available at `scenes/hilux_revo_2021_blockout.tscn`. It supports a wide-body Revo G/V preview and a standard-width Hilux E preview. Geometry is primitive and provisional; it is not a finished realistic or drivable vehicle. Runtime/device validation remains pending.

- A separate white police Hilux Dala conversion preview is available at `scenes/hilux_revo_white_police_dala.tscn`. It adds a white Revo-based prototype, generic blue POLICE side stripe/marking, blue roof beacon and rear mesh security cage. This is photo-informed, not a verified exact Gujranwala fleet trim/livery; no runtime/device test has been completed.


- A standalone white single-cab police Hilux Dala blockout is available at `scenes/hilux_single_cab_white_police_dala.tscn`. It uses Toyota Indus single-cab 4x2 published dimensions (5335 x 1800 x 1690 mm; 3085 mm wheelbase) as a civilian dimensional envelope. Police cage/livery details are provisional blockout geometry; no Godot runtime or Android test has been performed.

- A separate Toyota Hilux Vigo Champ (AN10/AN20/AN30 family) blockout preview is available at `scenes/hilux_vigo_champ_blockout.tscn`. It has selectable single/double-cab silhouettes and a Champ-specific front-fascia placeholder. It is deliberately independent of the Revo model; all dimensions are provisional visual placeholders, not OEM specifications. Runtime/device validation is pending.

- A separate Toyota Hilux N140 (1997–2005) visual blockout is available at `scenes/hilux_n140_blockout.tscn`, with single/double-cab selection and late-1990s boxy styling cues. Catalogue dimensions are generation-level only; wheelbase and detailed geometry remain provisional. No Godot runtime or Android validation has been performed.

- Toyota Hilux Vigo pre-Champ (AN10/AN20/AN30) has its own preview scene at `scenes/hilux_vigo_pre_champ_blockout.tscn`, separate from the Vigo Champ and Revo shells. Single/double-cab options are schematic; all dimensions are provisional and runtime/Android testing is pending.

- Toyota Corolla Altis E170 2014-era patrol sedan preview: `scenes/corolla_altis_e170_patrol_blockout.tscn`. Base dimensions follow a Pakistan-market 1.6L Altis brochure (4620 × 1775 × 1475 mm; 2700 mm wheelbase). Default preview shows an NHMP-style navy-panel/reflective-marking module based on 2014 reporting; it is not a Punjab District Police livery. Primitive blockout only; runtime/Android validation pending.

- Toyota Fortuner GR-S / Sigma4 2.8 diesel fleet blockout preview: `scenes/fortuner_grs_sigma4_police_blockout.tscn`. Pakistan spec-sheet envelope: 4795 × 1855 × 1835 mm, 2745 mm wheelbase. Punjab Police procurement lists GR-S and Sigma4; Gujranwala district inventory records one Fortuner but does not specify trim/year. Police equipment preview is optional and generic. Primitive geometry only; runtime/Android validation pending.

- Suzuki Cultus 2017+ VXR and PKDM Wagon R police fleet preview scenes: `scenes/suzuki_cultus_police_blockout.tscn` and `scenes/suzuki_wagonr_police_blockout.tscn`; both use `scripts/suzuki_cultus_wagonr_police_blockout.gd` with separate body geometry and dimensions. Punjab Police 2023-24 report records Cultus VXR procurement and fleet inventory (30 June 2024) lists 43 Cultus / 2 Wagon-R. Wagon-R is legacy inventory in the oldest age band. Local Gujranwala livery and assignment are unverified. Primitive blockouts only; runtime/Android validation pending.

- Suzuki Mehran SB308 VX/VXR Euro II police-fleet reference blockout: `scenes/suzuki_mehran_police_blockout.tscn`, generated by `scripts/suzuki_mehran_police_blockout.gd`. Punjab Police transport inventory (30 June 2024) lists four Mehran cars. Pakistan dimensions used: 3300 × 1405 × 1410 mm, wheelbase 2175 mm. Optional emergency equipment is generic only; Gujranwala local assignment/livery unverified. Primitive geometry; runtime/Android validation pending.

- Punjab Police prison van research: `docs/PUNJAB_POLICE_PRISON_VAN_GUJRANWALA_RESEARCH_2026-12-31.md`. Gujranwala's 2024–25 plan lists 16 available/16 required, but chassis and body generation are unidentified; no inaccurate 3D proxy has been created. See research doc for 2021 procurement, 2024 upgrade and historical Isuzu NPR evidence.

- Toyota Hiace H200 high-roof 3.0L reference blockout: `scenes/toyota_hiace_h200_high_roof_blockout.tscn`, built by `scripts/toyota_hiace_h200_high_roof_blockout.gd`. H200 KDH222R is a dimensioned candidate, not a confirmed Punjab Police procurement chassis or Gujranwala allocation. Scene offers plain van, ambulance and generic police-support preview configurations. Primitive geometry; runtime/Android validation pending.


- Punjab Police Hino support-fleet research: `docs/PUNJAB_POLICE_HINO_BUS_COASTER_RESEARCH_2026-12-31.md`. The provincial purchase schedule lists one 17-seat Hino bus and forty 27-seat Hino mini-buses for Anti-Riot Unit; the 2023–24 inventory lists five Hino buses and four Hino Coasters. Chassis/body-builder identities and Gujranwala allocation are not established, so no speculative Hino model has been created.


- Punjab Police Isuzu FTR support-truck research: `docs/PUNJAB_POLICE_ISUZU_FTR_SUPPORT_TRUCK_RESEARCH_2026-12-31.md`. Provincial Anti-Riot procurement lists Isuzu FTR; Gujranwala 2024–25 plan records two trucks without model identity. FTR33 4x2 and FTR33K 6x2 are kept separate; no speculative police truck blockout has been made.


- Gujranwala Police 2024–25 local support fleet inventory research: `docs/GUJRANWALA_POLICE_LOCAL_SUPPORT_FLEET_RESEARCH_2026-12-31.md`. The district plan lists counts for buses, ambulances, mobile Khidmat Markaz, trucks, lab vehicles, water bowser, tow truck, APC and CD70 motorcycles. Exact chassis/body identities are mostly unknown; no speculative blockouts added.

- Follow-up extraction of Gujranwala Annual Policing Plan 2024–25 vehicle-table continuation adds 345 CG125, 60 CB-X 500, 1 Hyundai Shahzore and 1 Foton Tunland D/C to the local fleet catalogue. Exact batch/year/trim remains unresolved; see local support fleet research addendum.

- Added dimension-confidence notes for Gujranwala Hyundai Shahzore (Pakistan H-100 third-party reference dimensions only) and Foton Tunland (official G7 dimensions comparison-only; local generation unresolved). No speculative blockouts created.


- Police patrol dispatch foundation: `data/pakistan_police_patrol_system.json` and `scripts/police_patrol_director.gd`. Data-driven Dolphin, Haider, Mounted, Foot and Traffic patrol classes; nearest eligible registered-unit dispatch and incident state tracking. No unverified units are auto-spawned. See `docs/GUJRANWALA_POLICE_PATROL_SYSTEM_RESEARCH_2026-12-31.md`. Godot runtime/Android validation pending.


## Elite Force specialist support
- Elite is a separate specialist formation, not routine beat patrol. data/elite_force_operations.json records DEU, REU, SOU, Monitoring Branch and Training School with evidence and uncertainty notes.
- scripts/elite_force_coordinator.gd bridges manually registered DEU units into the shared PolicePatrolDirector and supports specialist-support requests. No personnel or vehicles auto-spawn; no Gujranwala roster/base/chassis is guessed.
- Uniform reference follows published Punjab Police standing orders (black base uniform; black/camel field boots). Provincial vehicle evidence includes fabricated single-cabin pickups for Elite only. See docs/PUNJAB_POLICE_ELITE_FORCE_RESEARCH_2026-12-31.md. Godot runtime/Android validation pending.


## Gujranwala Police Station System
- `data/gujranwala_police_stations.json` records the current official CPO directory circles and station names. The 2024–25 annual plan is a separate dated snapshot with a different station count; no unsupported coordinates or jurisdiction polygons are invented.
- `scripts/police_station_manager.gd` manages station lookup, staff/shift rosters, vehicle parking states, station-scoped patrol registration and incident dispatch through the shared `PolicePatrolDirector`.
- Elite Force remains a separate specialist formation and is not assigned to an invented local base. No staff/vehicles auto-spawn. Godot runtime/Android validation pending.


## Police station architecture prototype
- `scenes/police_station_prototype.tscn` + `scripts/police_station_prototype.gd` provide an original modular exterior and public lobby greybox with a reusable front door, collision shell, reception counter, waiting benches and locked staff-only door.
- It is added only to the fallback test world at an arbitrary prototype position. It is not geolocated on the Gujranwala map and does not copy a named real station or official insignia.
- This is a functional layout blockout, not final realistic art. Godot import/runtime and Android testing pending. See `docs/POLICE_STATION_ARCHITECTURE_PROTOTYPE_2026-12-31.md`.

# RAVEN CITY — Canonical Development Progress Ledger

Last updated: 2026-12-31
Working branch: `develop-gujranwala-city`
Repository: https://github.com/mrjoker0001/RAVEN-CITY
Protected release branch: `main` (do not merge without explicit founder approval)

## Purpose and rules

This is the single source of truth for work already completed, current state, known limitations and next tasks. Before starting any new task, read this ledger and inspect the relevant existing files/commits. Update this ledger after meaningful work. Never recreate a feature/file just because a conversation restarted. Extend existing work in place where appropriate. A design document or data catalogue is not the same as a playable/verified feature.

## Current verified state

- Latest development work is on `develop-gujranwala-city`.
- Verified branch head at the start of the 31 Dec 2026 continuation was `420195ec9176a6b7642e9e6d1c581d8bfc42aa72`; the current head is recorded in the latest session log below.
- The canonical map-first direction is one connected Pakistan geographic world with Gujranwala as the first detailed city. Existing police, vehicle, player and GIS work is preserved; the former police-only-first sequence is superseded.
- The previous life catalogue loader commit is `1fa93190884f5e9fc0d6b8dde44b4b6cfd670c25`.
- Files created/updated in this session were fetched again from GitHub after writing where noted in the prior turn; the new loader and startup integration commits were returned successfully by GitHub.
- No Godot runtime/compiler is available in this workflow. GDScript syntax, project import, runtime loading, visual quality and phone performance remain unverified until opened/tested in Godot Android Editor on target hardware.
- No complete realistic Gujranwala map, complete vehicle simulation, full NPC simulation or universal enterable-interior system is finished yet.

## Completed foundations — do not restart

### Project and architecture
- Repository: `mrjoker0001/RAVEN-CITY`, private, default branch `main`.
- Development branch: `develop-gujranwala-city`; other branches include `develop`, `develop-mobile-godot-foundation`, and `develop-pakistan-environment`.
- Android-first, cross-platform architecture direction; desktop/PlayStation future targets; modular systems and future post-launch expansions.
- Master roadmap exists at `PROJECT_ROADMAP.md`.
- Godot 4 mobile prototype project exists at `godot/project.godot`, Compatibility renderer selected provisionally for Android.
- Preserve premium grounded Pakistani visual quality; use scalable quality/streaming for mobile.

### Player and mobile controls
- Third-person player/camera prototype and mobile dual controls exist in prior commits.
- Camera/player separation fix: `8e7c07eef524c6a51f830fadc72b69a38f815a81`.
- Mobile dual controls: `8ea78c47255380c5c5e272042c9d4e2d3f1636ae`.
- Camera make-current: `ded8eeb7ca0bfa73ac9f41ff13b238e530f99e33`.
- Third-person camera fix: `f7bf8e36f8fcb0622b0b1c4cc7c6c63c406d65d6`.
- User previously reported movement joystick/camera coupling and excessive camera motion. Treat controller tuning as a known QA item; do not replace the controller blindly.

### Gujranwala geographic and city data foundation
- City catalogue: `godot/data/gujranwala_city_catalog.json`.
- GeoJSON importer: `godot/scripts/gujranwala_geojson_world.gd`.
- Startup integration: `godot/scripts/main.gd` calls geographic importer when generated GeoJSON exists; fallback placeholder world remains.
- OSM builder: `tools/build_gujranwala_osm.py`.
- GeoJSON validator: `tools/validate_gujranwala_geojson.py`.
- Official planning KMZ inspector: `tools/inspect_gujranwala_planning_kmz.py`.
- GitHub Actions workflow: `.github/workflows/build-gujranwala-osm.yml`.
- Research/source docs include `docs/GUJ...MAP_SOURCES.md` and dated research updates; inspect repo for exact paths before editing.
- Current OSM core bbox [74.17, 32.15, 74.19, 32.17] is only a small prototype tile, NOT the full city or official municipal boundary.
- Importer is first-pass blockout: road ribbons, extruded building footprints, park/water areas and basic collisions. Polygon holes, topology, batching, detailed facades, markings, road junctions and mobile optimization are incomplete.
- Workflow runs previously failed during runner/job initialization with no usable logs (steps:null / 404 log retrieval). Root cause not confirmed. Diagnose workflow infrastructure before rerunning repeatedly.
- Official KMZ download has not been successfully retrieved in the prior environment; no claims of full boundary extraction.
- Keep source confidence and OSM attribution/licensing visible; do not scrape Google Maps/Earth tiles.

### Gujranwala transit research
- `godot/data/gujranwala_mass_transit.json` contains Yellow Line / mass transit station data and source notes; check exact file before changing.
- `godot/data/gujranwala_feeder_bus_routes.json` contains Route 3 competing 25-stop and 26-stop variants. Discrepancy is unresolved; 26-stop version includes Gali Wala Peha between Awan Chowk and Alam Chowk. Do not choose one definitive stop count or invent coordinates.
- Yellow Line tender references a BRT-style dedicated electric-bus corridor, not rail. Keep Yellow Line separate from Route 3 feeder bus.
- Engineering alignment/GPS/stop coordinates and current field service status still need authoritative verification.
- Transit source docs and official contacts recorded in dated research documents.

### Local visual research
- Creator/walking-tour observation index exists at `docs/GUJRANWALA_CREATOR_VISUAL_RESEARCH_2026-12-31.md`.
- Use creator videos for street character only; do not rip video/audio/frames/logos or reproduce identifiable private people. Cross-check location and geometry independently.

### Vehicles, NPCs, enterable buildings — catalogue now exists
- Design and evidence document: `docs/GUJRANWALA_STREET_LIFE_VEHICLES_AND_ENTERABLE_INTERIORS_2026-12-31.md`.
- Structured catalogue: `godot/data/gujranwala_life_simulation_catalog.json`.
- Catalogue includes 13 vehicle families (motorcycles, scooters, bicycles, rickshaws, Qingqi, cars, public transport, goods vehicles, emergency/municipal service and slow traffic), NPC archetypes, building archetypes, door states/types and access/transition requirements.
- This is data/design, not completed runtime vehicles, NPCs, doors or interiors.
- New loader: `godot/scripts/gujranwala_life_data.gd`, commit `1fa93190884f5e9fc0d6b8dde44b4b6cfd670c25`. It parses/validates the life catalogue and exposes summary/archetype lookup helpers.
- Startup integration: `godot/scripts/main.gd` updated in commit `f262f0ea3afb9de88e0030e46344b5409b5fa808` to load and print the life catalogue summary.
- The loader and integration have not yet been run in Godot; do not mark runtime verified.

### Door interaction — first runtime prototype code added, not yet tested
- Reusable component: `godot/scripts/door_interactable.gd` (`RavenDoor`), commit `01dca525f247017714e9747e9f4843e9a40fd13c`.
- Player controller now registers the player group, scans nearby `interactable_door` nodes and invokes their `interact(actor)` method; commit `ad71ddb3ee0ae035235284f6fa6fbfe897ae2f06`.
- Mobile controls now include a top-right INTERACT button that calls the player's nearby-door interaction method; commit `b34a08ed2c86c28f33c3da787e971f9ddacab320`.
- Keyboard E action configured in `godot/project.godot`; commit `5e9c688a9e986f2e8a05039460d26c56b8ff636e`.
- Fallback prototype world now spawns a temporary doorway test rig; commit `f29b31cfa8cd770664e56fa80fbe52e02753e647`.
- Door currently supports a hinged leaf, basic collision, handle, proximity prompt, open/close animation and basic locked/staff/quest/business-hours access denial.
- This is a door-mechanism prototype only. It does NOT yet load an interior, preserve a return anchor, create real doors on OSM building frontages, or represent a finished house/shop. The demo doorway is intentionally temporary and exists only in the fallback prototype world.
- Changed files were fetched again from GitHub and confirmed present. Godot import, GDScript parse, mobile touch behavior, physics and runtime remain untested.

### Door interaction refinement — contextual mobile control
- Player now chooses the nearest door using each door's own exported `interaction_distance`, instead of a hard-coded 2.25 m radius; commit `6742181267153c8c4b33a9eaf23acdcf2a5835b2`.
- Mobile INTERACT button is hidden when no door is in range, and displays the nearby door's current action label; commit `aa716cc72be2044f33fec1a494e5091a0718aba2`.
- Door component exposes contextual labels (OPEN/CLOSE/LOCKED/CLOSED); commit `6d545e31542b58991fa33cc1ca72e9e7219c2139`.
- All three updated files were fetched again from GitHub and checked for the new functions/logic. This is structural source verification only; Godot parser, Android touch UI and in-game behavior still need device testing.

### Pakistan-market car reference catalogue — PakWheels discovery source
- Added `godot/data/pakwheels_vehicle_reference_catalog.json` with 94 curated Pakistan-market/common-import car model records across multiple makes; commit `af55765aaceec4609da389619254d5d1f0898283`.
- Records distinguish new/used/imported market presence and broad body-style categories. Exact model-year generations, dimensions, trims and reference images remain to be researched; body styles are not exact shape specifications.
- Added `godot/scripts/pakistan_car_reference_data.gd` with JSON validation, summary and make/model lookup; commit `5c1786f29af60b55ca00a8ce0095ad02b56c251e`.
- Integrated loader into `godot/scripts/main.gd` startup; commit `794efa51191a2bf8551469dd2c2e9a856d4d3e91`.
- Added rights/research/modelling workflow documentation at `docs/PAKISTAN_CAR_REFERENCE_RESEARCH_2026-12-31.md`; commit `a34aca76bf27a75140018bab67410c57e0f2db06`.
- Sources: PakWheels new-car directory, used-car directory, sitemap and price list. PakWheels terms identify site graphics, user-uploaded pictures and vehicle descriptions as protected content. No PakWheels photos, 3D models or logos were copied into the repository/game.
- Next: generation-specific visual research (front/rear/side/interior), verify specs, then create original or properly licensed 3D car assets. The current 94 entries are a curated discovery catalogue, not exhaustive PakWheels inventory and not playable vehicles.
- Files were fetched from GitHub after commits; JSON parsed successfully and catalogue count confirmed at 94. Godot parser/runtime and Android performance remain untested.

### Generation-specific car research — Pakistan-market silhouettes
- Added `godot/data/pakistan_car_generation_research.json` with 16 initial generation records for Suzuki Alto, Suzuki Cultus, Toyota Corolla and Honda Civic; commit `582b77165c1c2595ffe66b7c9b3ccdfb16ae8d2f`.
- Expanded generation research from 16 to 24 records in commit `b3229262a8ee1541ed24ffa751a8463a01fe3bb1`: added Pakistan-local Suzuki Mehran, local and JDM Wagon R as separate body records, local Swift RS413 seed, Honda City GD pre-facelift/GD facelift/GM2, and Honda Civic FD. Added source-specific dimensions and confidence/mapping caveats. A Swift height discrepancy between the PakWheels generation page and Pakistan-market 2018 brochure is explicitly recorded for later reconciliation. This remains research data, not final 3D geometry.
- Research separates Pakistan-local generations from JDM/import generations where known; includes generation/year discovery notes, broad visual traits, available dimensions, source URLs and missing-data markers.
- Early verified examples: local Alto dimensions cross-referenced to Suzuki Pakistan specification sheet (3395 x 1475 x 1490 mm; 2460 mm wheelbase); 2008–2014 Corolla (4540 x 1760 x 1480 mm; 2600 mm wheelbase); 2007–2017 Cultus exterior description and dimensions; Mehran specs retained as a future priority reference. Exact variants and facelift differences still need confirmation.
- Research references include PakWheels generation/spec pages and the official Suzuki Pakistan Alto specification PDF. Source URLs and limitations are embedded in the JSON.
- Added generation research loader/validation in `godot/scripts/pakistan_car_reference_data.gd`; commit `003fce52c920edd464cae062c90be61b3555307e`.
- Integrated generation research loading into `godot/scripts/main.gd`; commit `a066d131cc363899370b5cd99bade68d1d425213`.
- No copied photographs, logos or 3D meshes. No final 3D car has been created yet. Model-year/chassis mappings and some dimensions remain incomplete; null fields are intentionally left null rather than guessed.
- Added PakWheels visual gallery reference URLs and publisher-reported image/view coverage for 8 priority generation records in commit `daa8366161a02fd42173ba4dbb25c072e20e59d7`. Includes Mehran, local/JDM Wagon R, Swift RS, Honda City GD pre-facelift/facelift/GM2 and Civic FD. Gallery coverage is incomplete and not permission to ship photos; no images or meshes copied. Documented in `docs/PAKISTAN_CAR_REFERENCE_RESEARCH_2026-12-31.md`.
- Next: gather independently permitted multi-angle and trim-specific references, resolve remaining generation/year/dimension conflicts, then create original detailed meshes with cabin, wheels, suspension, glass, lights and materials. Prioritize common Gujranwala traffic.
- JSON structural checks and GitHub fetch verification pending final pass; Godot parser/runtime and Android rendering remain untested.


### Pakistan police, emergency fleet, uniforms and Toyota Hilux research
- Added structured evidence catalogue: `godot/data/pakistan_police_vehicle_uniform_catalog.json`, commit `658f6d70f3bd3c0671047db1794121056eb1946f`.
- Added research document: `docs/PAKISTAN_POLICE_VEHICLE_UNIFORM_RESEARCH_2026-12-31.md`, commit `c3e8e05861a72db1b26307824f6bf312d70ad4c5`.
- Catalogue records eight department/unit groups: Punjab District Police, Traffic Warden Service, Dolphin Squad, Elite Force, Punjab Highway Patrol, Crime Control Department, NHMP and Anti-Riot/Support Fleet.
- Evidence includes Punjab Police Corolla/Corolla Altis, Hilux single-cabin and double-cabin Revo-V/Revo-G, Fortuner, Cultus, Mehran, Wagon-R, prison vans, Hiace support/ambulance, buses and trucks. Procurement/fleet records do not prove current Gujranwala allocation or exact liveries.
- Official Toyota Indus Hilux spec sheet distinguishes Hilux E, Revo G M/T, Revo G A/T, Revo V A/T, Rocco and GR-S; the catalogue records Revo dimensions and variant-specific width caveats. Police procurement explicitly records Revo-V and Revo-G double-cabins.
- Motorcycle evidence records 500cc Dolphin motorcycles and 125cc Anti-Riot motorcycles, but not manufacturer/model. They remain unknown; no guessed bike models added.
- Uniform research distinguishes District Police olive-green procurement, Traffic Warden bluish-grey legacy uniform, reported 2026 white/navy transition, PHP, Elite, Dolphin and NHMP. Gujranwala-specific traffic uniform rollout date remains unverified.
- Catalogue JSON was fetched back from GitHub and parsed successfully: 8 department groups, 6 official Hilux variant labels and 4 uniform evidence records. Research document fetch verified. No Godot runtime test performed.
- This is research/data only. No playable police cars, 3D Hilux, police bikes, character uniforms, siren or emergency-light gameplay have been created. Continue with permitted multi-angle references, exact model-year/facelift verification and original/licensed meshes.


### Toyota Hilux generation research — Pakistan-market body separation
- Added `godot/data/toyota_hilux_generation_reference_catalog.json`, commit `1d81b114432becd8cbb1fb41f9457e922cc7ba75`.
- Added `docs/TOYOTA_HILUX_PAKISTAN_GENERATION_RESEARCH_2026-12-31.md`, commit `caccd283a002d8911e2e35d573d29a03901aaf67`.
- Separated N140 (1997–2005), Vigo/AN10 family (2005–2016; Pakistan introduction recorded 2013), and Revo/AN120-AN130 family (Pakistan launch November 2016 onward). Single-cabin and double-cabin remain separate body variants.
- Official Toyota Indus spec distinctions recorded: Revo double-cabin 5325 mm length / 3090 mm wheelbase / 1815 mm height; Hilux E standard width 1800 mm vs G/V/Rocco/GR-S wide body 1855 mm. Official single-cabin 4x2 UPSPEC spec is 5335 x 1800 x 1690 mm, wheelbase 3085 mm. Model codes and variant-specific interior/exterior equipment are included.
- Added a CC BY-SA Wikimedia Commons reference for a Toyota Hilux used by Pakistan Motorway Police at Murree (photo by Xtreme o7, 2022). It confirms the vehicle class in that context, not exact generation/trim or Gujranwala deployment.
- Updated police catalogue with the motorway Hilux evidence and clarified conflicting dated reports about Punjab traffic uniform changes. Official Punjab Police traffic page still identifies Gujranwala wardens with greyish-blue uniforms; 2026 rollout reports are inconsistent, so current local uniform remains unresolved.
- Police catalogue update commit: `f6c6f9d609f49c68a6e1d4cdf56891bab06b3bc2`.
- No 3D meshes, textures, drivable scenes or Android runtime tests were created/performed. This remains research only.

### Research update — Dolphin CB500X and Hilux facelift variants (31 Dec 2026)
- Identified the Punjab Dolphin Force heavy patrol motorcycle as Honda CB500X / CBX 500 (500cc) using official Lahore Police description plus supporting PakWheels, The News and 2018 Pakistan Auto Show video references. Gujranwala was named among Dolphin Force rollout cities. Current local operational quantity/status remains unknown; Anti-Riot 125cc motorcycle model remains unverified.
- Updated `godot/data/pakistan_police_vehicle_uniform_catalog.json` and `docs/PAKISTAN_POLICE_VEHICLE_UNIFORM_RESEARCH_2026-12-31.md` with source evidence and modelling guidance.
- Added Vigo Champ 2012 refresh evidence and Pakistan Revo 2021 refresh evidence to `godot/data/toyota_hilux_generation_reference_catalog.json`; updated `docs/TOYOTA_HILUX_PAKISTAN_GENERATION_RESEARCH_2026-12-31.md`. These are separate fascia/lamp/wheel packages, not new complete generations; exact Pakistan trim/model-year fitment still needs image/VIN checks.
- Further refined Honda CB500X visual chronology: original 2013 model, 2016 update, 2019 major redesign and 2022 USD-fork/dual-disc update. Exact Dolphin police batch year remains unverified; avoid hybrid geometry. Added year-specific reference notes to the police catalogue and research document.
- Research only: no motorcycle/Hilux 3D meshes, police liveries, playable vehicles or Godot runtime tests created.

### 3D vehicle asset build specifications — first modelling brief
- Added `godot/data/pakistan_police_vehicle_asset_build_specs.json`: original asset pipeline, 1:1 scale convention, CB500X component/rig/collision/LOD requirements, five distinct Hilux generation/facelift packages, and validation gates.
- Added `docs/PAKISTAN_POLICE_VEHICLE_3D_ASSET_PIPELINE_2026-12-31.md` with the official 2016 Honda CB500X dimensions and first modelling brief. Police CB500X batch year remains unverified; 2016 is a provisional baseline only.
- Added official CB500X dimension baseline to `godot/data/pakistan_police_vehicle_uniform_catalog.json` (2095 x 830 x 1360/1390 mm; 1420 mm wheelbase; 810 mm seat; 170 mm clearance; 471 cc).
- Reconciled Revo double-cab wheelbase in the Hilux catalogue: 3085 mm for Hilux E / Revo G/V in the 2022 Toyota Indus brochure; retained 3090 mm as an unresolved Rocco/year/trim discrepancy rather than universal value.
- Updated `docs/TOYOTA_HILUX_PAKISTAN_GENERATION_RESEARCH_2026-12-31.md` with the source discrepancy. No mesh, GLB, Godot vehicle scene, playable vehicle or Android runtime test created.
### First Honda CB500X 3D blockout implementation
- Added `godot/scripts/cb500x_dimensioned_blockout.gd`: procedural scale/silhouette blockout with 1.420 m axle spacing, primitive wheels/rims/spokes, frame, fork/swingarm, engine, tank/fairings, windscreen, controls and modular police-preview toggle. This is not a production mesh; geometry and proportions still need visual reference review.
- Added standalone `godot/scenes/cb500x_dimensioned_blockout.tscn`; it is intentionally not wired into `main.tscn` or the main gameplay scene.
- Updated `godot/data/pakistan_police_vehicle_asset_build_specs.json` with implementation status and limitations; updated `godot/README.md` with preview instructions.
- Static source review only: checked scene/script paths, helper defaults and material assignments. No Godot binary/editor runtime test, Android import, physics rig, ride controls or final realistic motorcycle asset verified.
### First Toyota Hilux Revo 2021-refresh blockout implementation
- Added `godot/scripts/hilux_revo_2021_blockout.gd` and standalone `godot/scenes/hilux_revo_2021_blockout.tscn`.
- Blockout uses the documented double-cab Revo baseline: 5325 mm length, 3085 mm wheelbase, 1815 mm height; selectable wide-body 1855 mm G/V preview and standard-width 1800 mm Hilux E preview. The wheel radius/track are explicitly provisional visual placeholders, not OEM specifications.
- Includes primitive chassis, wheels, cab/glazing, bonnet, pickup bed, front/rear fascia placeholders and an optional generic police preview module. It is not wired into the main game scene.
- Updated asset-build specification and Godot README. Static source review only; no Godot import/runtime, physics, steering, suspension, drivable vehicle or Android test. No finished realistic mesh/GLB exists.
### White Punjab Police Hilux Dala conversion
- Researched a photo-observed white Hilux police patrol pickup in Lahore with blue POLICE side stripe, roof beacon and rear mesh security enclosure. Procurement sources independently record Punjab Police Hilux single-cabin and Revo G/V double-cabin categories; 2024 reporting also describes 121 Hilux pickups inducted for Sadak Suraksha Force. None proves exact Gujranwala trim/fitment.
- Added `godot/scripts/hilux_revo_white_police_dala.gd` and standalone `godot/scenes/hilux_revo_white_police_dala.tscn`. It inherits the Revo 2021-refresh double-cab blockout and adds white paint, generic blue side stripe/POLICE marking, blue roof beacon and a rear cargo-bed steel mesh cage.
- Updated `godot/data/pakistan_police_vehicle_asset_build_specs.json`, `godot/data/pakistan_police_vehicle_uniform_catalog.json` and `godot/README.md` with evidence, asset paths and limitations.
- Base generation is explicitly provisional: Lahore photo does not confirm exact model year/trim; Gujranwala deployment/livery needs local photo verification. Cage and body remain primitive blockout, not final realistic mesh; no Godot runtime, collision, physics or Android test.

### White single-cab police Hilux Dala blockout
- Added `godot/scripts/hilux_single_cab_white_police_dala.gd` and standalone `godot/scenes/hilux_single_cab_white_police_dala.tscn` as a separate single-cab police utility pickup, not a double-cab Revo reskin.
- Dimensional envelope uses Toyota Indus Hilux single-cabin 4x2 UPSPEC published dimensions: 5335 x 1800 x 1690 mm; wheelbase 3085 mm. Wheel radius/track and police fit-out remain provisional.
- Includes single-cab cabin, open cargo bed, generic blue POLICE side stripe/text, blue roof beacon placeholder and rear steel cage bar blockout. This is still procedural primitive geometry, not a final realistic mesh or drivable vehicle.
- Updated the vehicle asset specification, police catalogue and Godot README. Files saved in commits `59909911d5ca3227b55e9a41c8c9a20f1e1d9950` and `97dc0e3fbc06eef16f65eb6731ec2d632bdb072c`; metadata/documentation commits follow in the session history.
- Static source review and Godot import/runtime/Android validation are still pending. The exact local police single-cab model year, cage and livery need Gujranwala photographic confirmation.


### Toyota Hilux Vigo Champ independent blockout
- Added `godot/scripts/hilux_vigo_champ_blockout.gd` and `godot/scenes/hilux_vigo_champ_blockout.tscn` for a distinct AN10/AN20/AN30-era Vigo Champ family, separate from Revo geometry.
- Preview supports single-cab and double-cab silhouette selection, Champ-specific grille/headlamp/bumper placeholders and optional generic police beacon/stripe preview.
- All envelope dimensions, wheelbase placement, wheel radius and track are explicitly provisional visual placeholders; no OEM dimensional claim is made. Exact Pakistan trim/year and body dimensions still need source reconciliation.
- Updated Hilux asset specification, generation reference catalogue and Godot README. Script/scene commits: `4d30030dcecca977e44c3e839a6847a78651ed80`, `0aabd5d5465a47383ccf05437b95afeb73d0edcd`.
- Static source review only; Godot import/runtime, Android, collision, physics and driving tests remain pending. This is not a final realistic mesh.


### Toyota Hilux N140 (1997–2005) independent blockout
- Added `godot/scripts/hilux_n140_blockout.gd` and `godot/scenes/hilux_n140_blockout.tscn` as a separate late-1990s Hilux shell, not a Vigo/Revo reskin.
- Includes selectable single/double-cab silhouettes, boxy body, swept trapezoid headlamp placeholders, trapezoid/chrome grille cue and vertical rear-lamp placeholders; optional generic police preview.
- Catalogue generation-level envelope is 4730 x 1690 x 1795 mm. Wheelbase, wheel radius, track and detailed body split are provisional visual placeholders; do not use for physics or OEM claims until variant/trim data is reconciled.
- Updated asset specification, Hilux generation catalogue and README. Script/scene commits: `7049bd3272fa4b840ab670df4ff664a19b708cd3`, `2f34028f9b4aa627b9707eb6b30d54ac1d504b08`.
- Static source and JSON structure verification pending after metadata write; Godot import/runtime/Android tests remain pending. Not a final realistic mesh or playable vehicle.


### Toyota Hilux Vigo pre-Champ independent blockout
- Added `godot/scripts/hilux_vigo_pre_champ_blockout.gd` and `godot/scenes/hilux_vigo_pre_champ_blockout.tscn`; independent early Vigo fascia/body package, not a Champ/Revo reskin.
- Selectable single/double cab, early-Vigo horizontal grille bars, separate headlamp/indicator blocks, bumper, bed/cab and optional generic police preview.
- Research cross-check: PakWheels generation history describes the 2012 Champ as a front redesign from the A-pillar forward, while a Pakistan parts catalogue separates early 2005–2007 Vigo grille/headlamp parts from later Champ parts. This supports separate fascia packages, but exact Pakistan year/trim mapping remains photo/VIN dependent. Sources: https://www.pakwheels.com/blog/toyota-hilux-through-the-years/ ; https://mrparts.pk/toyota/hilux/2005-2014-vigo-champ/ .
- All script envelope, wheelbase, wheel radius and track values are provisional visual placeholders; no OEM-dimension claim. Primitive blockout only; no drivetrain, physics, collision rig, LOD, main-game integration or runtime/Android test.
- Script/scene commits: `56a0f6ddd73b2018e002ce616de5d3eeb3fb7c5b`, `1985586287f1e62d3fb0dd052f6eebc3dff64576`.


### Toyota Corolla Altis E170 patrol sedan blockout
- Added `godot/scripts/corolla_altis_e170_patrol_blockout.gd` and `godot/scenes/corolla_altis_e170_patrol_blockout.tscn`.
- Pakistan-market brochure dimensions for 1.6L Altis family: 4620 × 1775 × 1475 mm, wheelbase 2700 mm. Source: https://cache3.pakwheels.com/system/brochures/95/original/Corolla_Brochure.pdf?1670851794=#page=25 .
- 2014 NHMP induction report describes Corolla Altis 1.6 patrol cars with navy-painted body panels, reflective markings, roof lightbar, siren/speaker and fire-extinguisher mounts. Source: https://www.pakwheels.com/blog/inside-motorway-police-toyota-corolla-altis-1-6/ . The blockout includes a schematic NHMP visual module; this is not evidence that Punjab District Police in Gujranwala used the same livery.
- Punjab Police annual report separately records Corolla Altis 1.6 M/T procurement; this establishes a procurement category, not a matching exterior livery or exact local deployment. Source: https://punjabpolice.gov.pk/system/files/Annual%20Statutory%20Report%202023-2024_0.pdf#page=89 .
- Script/scene commits: `7fbfa3f6ce267e20c4ff2dc123cd0d99c8e37546`, `7b17ac08d37b083103bb30121eb9ec6a43731e4c`. Primitive blockout only; no vehicle physics, collision rig, LOD, main-game integration, Godot runtime or Android validation.


### Toyota Fortuner GR-S / Sigma4 police fleet blockout
- Added `godot/scripts/fortuner_grs_sigma4_police_blockout.gd` and `godot/scenes/fortuner_grs_sigma4_police_blockout.tscn` with selectable schematic GR-S and Sigma4 fascia options.
- Pakistan spec sheet shared dimensions: 4795 × 1855 × 1835 mm; wheelbase 2745 mm; front/rear tread 1545/1555 mm; ground clearance 279 mm. Source: https://toyotagt.com.pk/wp-content/uploads/2024/02/Fortuner-GR-Specs-sheet.pdf#page=1 .
- Punjab Police 2023-24 annual report records Fortuner GR-S 2.8L diesel and Sigma4 2.8L diesel procurement. Source: https://punjabpolice.gov.pk/system/files/Annual%20Statutory%20Report%202023-2024_0.pdf#page=89 .
- Gujranwala district 2024-25 inventory lists one Toyota Fortuner, but gives no year, trim or livery. Source: https://punjabpolice.gov.pk/system/files/Gujranawala%202024-2025.pdf#page=12 . Keep the local trim unknown; optional lightbar is only a generic preview, not evidence of equipment.
- Script/scene commits: `3b42269a1208028afa00b9193a49e715b4620ef1`, `0d5e73ac36c7bd7e06105187f615ce98821fab1f`. Primitive blockout only; no vehicle physics, collision rig, LOD, main-game integration, Godot runtime or Android validation.


### Suzuki Cultus / Wagon R police fleet blockouts
- Added shared generator `godot/scripts/suzuki_cultus_wagonr_police_blockout.gd` with separate PKDM Cultus 2017+ VXR and PKDM Wagon R body profiles; added preview scenes `godot/scenes/suzuki_cultus_police_blockout.tscn` and `godot/scenes/suzuki_wagonr_police_blockout.tscn`.
- Punjab Police 2023-24 annual report records 17 + 21 Suzuki Cultus VXR 998cc procurement entries; the same report's transport inventory (30 June 2024) lists 43 Cultus and 2 Wagon-R. Wagon-R units are in the oldest age band in the table, so this is legacy fleet evidence, not proof of current procurement/serviceability. Sources: https://punjabpolice.gov.pk/system/files/Annual%20Statutory%20Report%202023-2024_0.pdf#page=89 and #page=169.
- Cultus dimensions: 3600 × 1600 × 1540 mm; wheelbase 2425 mm; front/rear tread 1420/1410 mm; 145 mm ground clearance. Official Suzuki Pakistan sheet: https://suzukipakistan.com/api/media/file/Cultus%20Specification%20Sheet-2.pdf#page=1 .
- PKDM Wagon R dimensions used: 3600 × 1475 × 1670 mm; wheelbase 2400 mm; front/rear tread 1295/1290 mm; 165 mm ground clearance. Reference: https://fcache1.pakwheels.com/original/4X/4/a/1/4a1e76ad6b696d8434dcf5535be29e1208da2b90.pdf#page=159 and https://www.pakwheels.com/new-cars/suzuki/wagon-r/specifications/ . Japanese-market FA/FX/FZ Wagon R dimensions/body are not substituted.
- Police livery and fitted emergency equipment for Gujranwala remain unverified; optional lightbar is generic preview only. Primitive geometry, not final sculpted models; no physics/rig/LOD/gameplay integration or Godot/Android runtime test.
- Script/scene commits: `e636afbee4b50c8f1a9e776de9930b8c4778aab7`, `1499dc89310138eba40b2e4e4e863eb10d08bc4b`, `3825629c5729f48b347ebf49b583d2d6567ae656`.


### Suzuki Mehran SB308 police fleet blockout
- Added `godot/scripts/suzuki_mehran_police_blockout.gd` and `godot/scenes/suzuki_mehran_police_blockout.tscn`; selectable VX/VXR Euro II trim cues and optional generic emergency equipment preview.
- Punjab Police transport inventory (30 June 2024) records four Suzuki Mehran cars, all in the 5–10-year age band. This is a dated fleet snapshot, not proof of current roadworthiness or Gujranwala district allocation. Source: https://punjabpolice.gov.pk/system/files/Annual%20Statutory%20Report%202023-2024_0.pdf#page=169 .
- Pakistan-market dimensions: 3300 × 1405 × 1410 mm; wheelbase 2175 mm; front/rear tread 1215/1200 mm. Reference: https://www.pakwheels.com/new-cars/suzuki/mehran/specifications/ and https://1cars.org/35244-suzuki-mehran-specs-price-history-pakistan.html . Engine reference: 796cc F8B three-cylinder; later Euro II EFI. VX/VXR production discontinuation milestones differ; model family ended in 2019. See https://www.pakwheels.com/blog/suzuki-discontinue-mehran-vx/ .
- Local police livery/equipment and district deployment remain unverified. Primitive blockout only; no steering/drivetrain/suspension/physics, collision rig, LOD, gameplay integration or Godot/Android runtime validation.
- Script/scene commits: `f4d8f7957a253001327d8a0e3de4c26be1664188`, `255e7b25753a8a220b5340d432ab51945c8c47c1`.


### Punjab Police prison van research — Gujranwala
- Added `docs/PUNJAB_POLICE_PRISON_VAN_GUJRANWALA_RESEARCH_2026-12-31.md` and structured catalogue/spec records. Official Gujranwala Annual Policing Plan 2024–25 records 16 prison vans available and 16 required; make/model/chassis/year are not stated: https://punjabpolice.gov.pk/system/files/Gujranawala%202024-2025.pdf#page=12 .
- Provincial 2021 reporting records approval for 72 new prison vans and comfort/ventilation retrofits for 300 existing vans; 2024 reporting describes a GPS/tracking upgrade pilot. Neither accessible report identifies the chassis for Gujranwala: https://propakistani.pk/2021/09/24/cm-buzdar-inspects-punjab-polices-new-prison-vans/ ; https://www.thenews.com.pk/print/1240883-igp-inspects-prison-van-equipped-with-modern-facilities .
- Historical 2010 Sargodha photo metadata identifies an Isuzu NPR Euro I, but it is not evidence of the current Gujranwala fleet. No 3D model was created to avoid inventing the base chassis. Research-only state; need current multi-angle local reference or official technical tender before blockout.
- Provincial procurement separately identifies Toyota Hiace high-roof 3000cc dual-AC van (Dolphin Lahore) and Hiace high-roof ambulance (SPU); not Gujranwala allocation: https://punjabpolice.gov.pk/system/files/APP.pdf#page=11 .


### Toyota Hiace H200 high-roof 3.0L reference blockout
- Added `godot/scripts/toyota_hiace_h200_high_roof_blockout.gd` and `godot/scenes/toyota_hiace_h200_high_roof_blockout.tscn`. Preview configurations: plain high-roof van, ambulance conversion and generic police-support fit-out.
- Toyota distributor brochure identifies H200 KDH222R-LEMDY / KDH-10 high-roof 3.0 diesel reference dimensions: 5380 × 1880 × 2285 mm, wheelbase 3110 mm; front/rear track 1655/1650 mm. Source: https://toyotagt.com.pk/wp-content/uploads/2024/03/hiace-brochure.pdf#page=10 .
- Punjab Police provincial purchase plan lists 2 Japan-made 3000cc Hiace high-roof dual-AC vans for Dolphin Lahore and 1 Hiace high-roof van/ambulance for SPU. It does not identify KDH222R or a Gujranwala allocation: https://punjabpolice.gov.pk/system/files/APP.pdf#page=11 .
- H200 KDH222R is therefore a reference candidate, not a confirmed police purchase-batch identity. Ambulance/police appearance is schematic only. Primitive blockout; no physics, collision, LOD, gameplay integration, Godot runtime or Android validation.
- Script/scene commits: `d15f695b7d1ebc5acd7b4f25c41f9a1808e58f29`, `e0a42b1ec5e36ff2674353bfc223bd8241f6c7c1`.



### Punjab Police Hino bus, mini-bus and Coaster research
- Added `docs/PUNJAB_POLICE_HINO_BUS_COASTER_RESEARCH_2026-12-31.md` and structured research-only catalogue/spec records.
- Provincial purchase schedule lists one Hino 17-seater and forty Hino 27-seat mini-buses for Anti-Riot Unit. Punjab Police 2023–24 inventory (30 June 2024) separately lists five Hino buses (all above 15 years) and four Hino Coasters (one 10–15 years; three above 15 years). Sources: https://punjabpolice.gov.pk/system/files/APP.pdf#page=11 ; https://punjabpolice.gov.pk/system/files/Annual%20Statutory%20Report%202023-2024_0.pdf#page=169 .
- These are provincial records, not Gujranwala allocation. Exact chassis, body builder, dimensions and current serviceability are not identified. Hino GB/XZU730R is retained only as a separate discovery lead, not assigned to police fleet.
- No blockout was created to avoid inventing the bus body/chassis. Require technical tender/delivery data and multi-angle references before modelling. Godot/Android validation not applicable to this research-only update.



### Punjab Police Isuzu FTR support truck research
- Added `docs/PUNJAB_POLICE_ISUZU_FTR_SUPPORT_TRUCK_RESEARCH_2026-12-31.md` and structured catalogue/spec records.
- Punjab Police provincial Anti-Riot procurement schedule lists an Isuzu FTR truck. Gujranwala Annual Policing Plan 2024–25 records 2 trucks available / 2 required but does not identify make/model or body. Sources: https://punjabpolice.gov.pk/system/files/APP.pdf#page=11 ; https://punjabpolice.gov.pk/system/files/Gujranawala%202024-2025.pdf#page=12 .
- Pakistan market references distinguish FTR33 4x2 rigid and FTR33K 6x2 ten-wheeler. A third-party FTR33K overall-length field appears malformed; no dimensions are adopted for modelling. Sources: https://all.biz/pk-en/isuzu-ftr33-heavy-duty-truck-gvw-18-000-kg-4x2-forward-control-g4909 ; https://all.biz/pk-en/isuzu-ftr33k-6x2-10-wheeler-truck-g85399 ; https://docs.vis.com.pk/docs/TrucksandBusesSector201910.pdf#page=5 .
- No blockout created: exact police procurement variant, body conversion and Gujranwala local identity remain unresolved. Runtime/Android validation not applicable to research-only update.



### Gujranwala Police local support fleet inventory research
- Added `docs/GUJRANWALA_POLICE_LOCAL_SUPPORT_FLEET_RESEARCH_2026-12-31.md` and structured district fleet/catalogue/spec records.
- Official Gujranwala Annual Policing Plan 2024–25 lists Hilux D/C 14/20, Vigo D/C 2/4, generic pickups 123/153, prison vans 16/16, buses 9/9, ambulances 2/2, Mobile Khidmat Markaz 1/1, trucks 2/2, laboratory vehicles 4/4, water bowser 1/1, CD70 motorcycles 4, tow truck 0/1 and APC 0/1. Source: https://punjabpolice.gov.pk/system/files/Gujranawala%202024-2025.pdf#page=12 .
- Counts are a dated district annual-plan snapshot, not live 2026 data. Generic categories lack chassis/body identity. Water bowser is not treated as a water cannon; tow truck/APC are not treated as active fleet. No blockouts created pending exact local multi-angle references and technical specs.
- Punjab Police 2023–24 Special Branch table separately identifies a 2016 auto-rickshaw at SB/Gujranwala; regional Special Branch evidence only, not regular district patrol fleet. Source: https://punjabpolice.gov.pk/system/files/Annual%20Statutory%20Report%202023-2024_0.pdf#page=169 .

## Work still required — prioritized queue

### P0 — protect continuity and establish a testable build
1. Read this ledger and inspect the current branch head before every new development session.
2. Diagnose GitHub Actions runner initialization with a minimal diagnostic workflow; do not repeatedly trigger the full GIS workflow blindly.
3. Obtain a successful OSM artifact and validate it; expand beyond the tiny core bbox only after official EBA/MC boundaries and source terms are inspected.
4. Import the current project into Godot Android Editor; fix syntax/import/runtime errors and verify catalogue loader startup. Record screenshots/logs and exact tested device/build.
5. Revisit player joystick/camera separation based on user's earlier feedback; change only after inspecting current controller scripts.

### P1 — build one complete street-to-interior vertical slice
1. Add stable building IDs and street-frontage/door anchors to mapped/procedural buildings.
2. Test and refine the new reusable door component in Godot; then add real street-frontage door anchors to mapped/procedural buildings.
3. Implement one tested exterior-to-interior transition with saved exterior transform and exact return doorway (door opening alone is not interior entry).
4. Build one complete home interior and one shop interior using distinct archetypes; collision, navigation, lighting and interactables.
5. Verify enter/exit repeatedly on Android and persist relevant state.

### P2 — people and vehicles on real streets
1. Build a validated connected road graph from OSM/official data and junctions.
2. Expand the 94-model catalogue into verified generation/year/trim records with licensed multi-angle visual references; initial 16-generation research seed exists. Create original 3D meshes only after visual/spec verification.
2. Add traffic lane paths, vehicle spawn/parking nodes and traffic rules.
3. Implement one drivable motorcycle and one car; then passenger rickshaw and other vehicle classes.
4. Implement pedestrian navigation, crossings, vendor/shopkeeper/customer routines and time-of-day schedules.
5. Add more vehicle variants only after controls, collision, camera, audio and performance pass.

### P3 — expand city fidelity and content
- Street-specific assets: Urdu signage, awnings, shutters, balconies, boundary walls, drains, kerbs, utility wires, poles, transformers, streetlights, vendor carts, bus stops, road repairs and local clutter.
- District-specific architecture and curated landmarks.
- Yellow Line/feeder transit after source alignment verification.
- Chunk streaming, batching, LODs, occlusion, nav/traffic budgets and performance profiling.
- Add more Gujranwala districts only after the central vertical slice is geographically and visually validated.

## Definition of done
A feature is only marked COMPLETE when:
1. Code/data exists on the working branch.
2. Relevant files are fetched/reviewed and structural validation passes.
3. Godot import/runtime test passes on a stated device, where applicable.
4. User-facing controls and gameplay work as intended.
5. Known limitations and source confidence are documented.
6. The ledger is updated with commit SHA and test evidence.

## Session log

- 2026-12-31: added Gujranwala street-life/vehicle/interior design doc and structured life catalogue.
- 2026-12-31: added validated life-catalogue loader and integrated it into `main.gd` startup. Runtime validation pending.
- 2026-12-31: canonical progress ledger created to prevent duplicate/restarted work.

- 2026-12-31: added reusable hinged door component, player proximity interaction, mobile INTERACT button, keyboard E action and a temporary fallback-scene doorway test rig. Code is saved and GitHub-verified; runtime test pending.
- 2026-12-31: refined the door interaction loop so mobile interaction appears only when a door is in range and follows that door’s access/open state; per-door range now drives player targeting. Runtime test pending.
- 2026-12-31: researched PakWheels new/used car indexes and sitemap; added 94-model Pakistan car reference catalogue, validator/lookup loader and startup integration, plus rights-aware original 3D asset workflow. Structural verification complete; game runtime and assets pending.
- 2026-12-31: expanded car research with 16 generation-level records for Alto, Cultus, Corolla and Civic; added generation research loader and startup integration. Still reference data only; no car models or in-game vehicles yet.

- 2026-12-31: expanded Pakistan car generation research from 16 to 24 records, prioritizing Mehran, Wagon R local/JDM distinction, Swift, Honda City GD/GM2 and Civic FD. Added source-backed dimensions and documented unresolved chassis/year/facelift mapping. No 3D assets created; runtime remains untested.

- 2026-12-31: indexed PakWheels photo-gallery references for 8 priority generations and recorded their reported view coverage, colour choices, missing angles and rights restrictions. The local Wagon R gallery has only one image, so it is explicitly flagged as insufficient. No photos or meshes downloaded; runtime untested.
- 2026-12-31: added source-backed Pakistan police/emergency fleet, Hilux Revo variant and unit-uniform research catalogue. Catalogue commit: `658f6d70f3bd3c0671047db1794121056eb1946f`; research document commit: `c3e8e05861a72db1b26307824f6bf312d70ad4c5`; later updates are in the Hilux generation section above. JSON structure and GitHub file persistence verified. No 3D or playable police assets created; runtime untested.
- 2026-12-31: expanded Hilux research to N140, Vigo and Revo generation families; separated single/double cabin and Revo standard/wide-body dimensions; added CC BY-SA Motorway Police Hilux photo evidence and recorded conflicting traffic-uniform rollout evidence. No 3D assets or runtime tests yet.

- 2026-12-31: researched Punjab Police Hino 17-seat bus, 27-seat mini-bus and Coaster fleet; added source-qualified catalogue/spec entries and documented why no chassis-specific blockout is yet justified.

- 2026-12-31: researched Isuzu FTR police support-truck family; separated FTR33 4x2 and FTR33K 6x2 evidence, recorded Gujranwala's generic two-truck inventory, and withheld blockout pending exact chassis/body evidence.

- 2026-12-31: documented Gujranwala district 2024–25 local support fleet counts, Mobile Khidmat Markaz, water bowser, tow-truck/APC shortages and Special Branch rickshaw evidence; no speculative chassis blockouts.

- 2026-12-31: recovered continuation rows 17–20 of Gujranwala's official 2024–25 vehicle table: 345 CG125, 60 CB-X 500, 1 Hyundai Shahzore (1/1), and 1 Foton Tunland D/C. Updated local fleet research, structured catalogue and asset specs. Existing CB500X blockout retained; no duplicate model created. Exact motorcycle manufacturer/batch and pickup generation/trim remain unverified.

- 2026-12-31: cross-checked Gujranwala plan vehicle rows against source page; added provisional Pakistan H-100 dimensions for Hyundai Shahzore and official G7 comparison dimensions for Foton Tunland, with explicit confidence boundaries. No model year/generation inferred and no blockouts created.

- 2026-12-31: researched Gujranwala patrol operations from district plan and 2026 Punjab Police statements; added evidence-qualified patrol catalogue and reusable dispatch director (unit registration, incident queue, nearest eligible unit assignment by jurisdiction, arrival/completion state, off-duty and summary APIs), integrated director node into main startup, and documented limits. No unverified NPC/vehicle spawn; Godot runtime/Android validation pending.


### Punjab Police Elite Force — specialist support foundation
- Extended existing police dispatch and existing Elite fleet/uniform catalogue; no duplicate police subsystem created.
- Added docs/PUNJAB_POLICE_ELITE_FORCE_RESEARCH_2026-12-31.md and godot/data/elite_force_operations.json. Formations: DEU, REU, SOU, Monitoring Branch and Elite Training School. DEU is under CPO/DPO administrative and operational control per Punjab Police annual report.
- Published standing orders describe black shirt/trousers/socks/cap and black/camel field boots. Provincial procurement lists 60 fabricated Toyota single-cabin pickups and 56 Elite-pattern fabricated single-cabin vehicles; neither is a Gujranwala local allocation.
- Extended godot/data/pakistan_police_patrol_system.json with elite_force_deu, elite_specialist_support and sensitive_site_security. Added godot/scripts/elite_force_coordinator.gd to register DEU units manually with shared patrol director and request specialist support; main.gd startup integration added.
- No personnel/vehicles auto-spawn. Gujranwala DEU headcount, exact base, local vehicle chassis/allocation and current deployment remain unverified. Godot parser/runtime and Android validation pending.


### Gujranwala Police Station System — directory and management foundation
- Added `godot/data/gujranwala_police_stations.json` from current official CPO Gujranwala directory: ten circles and 30 station entries. Preserved discrepancy with 2024–25 annual plan (24 stations, different division/circle snapshot); no invented coordinates or boundary polygons.
- Added `godot/scripts/police_station_manager.gd`: station lookup, staff role/shift roster, on-duty state, vehicle parking/deployed/maintenance register, station-scoped patrol registration and incident dispatch via existing `RavenPolicePatrolDirector`.
- Integrated `PoliceStationManager` at startup after shared patrol director. Station ID is currently a gameplay jurisdiction key; accurate map dispatch still requires official jurisdiction polygons and georeferenced station positions.
- Elite Force coordinator remains separate and district-level; no unverified DEU station/base assignment. No automatic personnel or vehicle spawning.
- Research: `docs/GUJRANWALA_POLICE_STATION_SYSTEM_RESEARCH_2026-12-31.md`. JSON parsed successfully, station IDs checked unique, 10 circles/30 stations confirmed, manager APIs and startup integration re-fetched from GitHub. Feature commit before this ledger verification update: `be38afe6031e4837c94182754974e390fdaeaec3`. Godot runtime/Android validation pending.


### Police station architecture — first exterior/public lobby prototype
- Added `godot/scenes/police_station_prototype.tscn` and `godot/scripts/police_station_prototype.gd`: original modular single-storey station greybox with public entry door, shell/floor collision, windows/security bars, canopy, bilingual generic sign, reception counter, waiting benches, information board and locked staff-only door.
- Integrated the prototype only into the fallback test world at an arbitrary temporary position. It is not placed on the imported Gujranwala GIS map because no station coordinates, surveyed footprint or entrance orientation are verified.
- No official station name, insignia, exact real building or police security layout is copied. Final realistic materials/assets, lighting, furnishing, station-specific design and actual enter/exit interior streaming remain pending.
- Research/status: `docs/POLICE_STATION_ARCHITECTURE_PROTOTYPE_2026-12-31.md`. Re-fetched scene/script/main/README/ledger from GitHub; checked scene-script linkage, fallback-only placement, shell collision nodes, public door, locked staff door, reception and waiting-room nodes. Verified feature commit chain: script `b3b86206c220d16ae867d81cdd75a9ec1c296b8f`, scene `72ea5887b251f74245eb337a7e9e0eec0739a8b8`, main integration `b0b2d7194b373fcc4a8b814b84daebbc4823a549`. No Godot executable available in the development environment; Godot editor import/GDScript parse, collision walk-through and Android performance testing remain pending.

## Founder priority update — real Gujranwala city-first workflow (2026-12-31)

This section supersedes the earlier police-only-first sequencing. It does NOT cancel or discard any police work already completed or researched.

- New primary order: build the real Gujranwala geographic/city foundation first, then place and develop all systems in their correct map context as the map becomes available.
- Use legally usable satellite/geospatial reference data and authoritative/open geographic datasets. Do not copy Google Maps/Earth tiles or imply satellite imagery is licensed for redistribution. Record each source, date, licence/terms, coverage, resolution and confidence.
- Expand beyond the existing prototype bbox [74.17, 32.15, 74.19, 32.17]. That bbox is only a small test tile, not the complete city or municipal boundary. Verify the correct study/gameplay extent and administrative boundaries before claiming full-city coverage.
- City build sequence: (1) georeferenced terrain/landform, rivers and water; (2) complete road network, street hierarchy, junctions, bridges, railway and route connectivity; (3) neighborhoods, colonies, villages, industrial/commercial zones and city edges; (4) building footprints, landmarks and public facilities; (5) traffic, transit and street-life simulation; (6) integrate police stations, verified nakas/checkpoints, Safe City camera infrastructure and other police systems at evidence-supported locations; (7) continue detailed interiors, businesses, NPCs and remaining city simulation.
- Use streamed geographic tiles/chunks and level-of-detail/batching so the Android target does not load the entire city at once. Preserve cross-platform modular architecture.
- Integrate prior police station directory, police dispatch, Elite support, fleet/uniform research and station prototype later against georeferenced map data. Do not delete, overwrite or recreate these completed assets. Keep unresolved station boundary/coordinate and directory-versus-annual-plan discrepancies visible.
- Preserve all prior completed work, source research, catalogues, models, code, commits and known limitations. Continue updating this one canonical ledger after each meaningful change; explicitly track done/in-progress/pending and inspect existing files before adding anything to avoid duplication.
- Satellite basemap/reference imagery is for research/validation unless licence explicitly permits bundling. Prefer open/licensed vector data and original game art for shipped assets. Never invent exact routes, locations, footprints or deployments; label estimates and gameplay additions separately.
- Immediate next task: inspect and extend the existing Gujranwala GIS pipeline and source research; establish a defensible full-city extent and source/licence matrix, then expand geographic coverage in staged chunks. Do not restart the GIS importer or duplicate the OSM builder.


## Founder execution session — Pakistan world / real Gujranwala map foundation (31 December 2026)

- Reconfirmed the new top-level world structure: one Pakistan-wide connected geographic world, with Gujranwala as the first detailed city in its real geographic position. Other regions remain lower-detail geographic context until developed; no detached city miniature.
- Re-read the canonical ledger and inspected the existing Gujranwala catalogue, OSM builder, validator, KMZ inspector, map-source research and GitHub Actions workflow before editing. Existing player, mobile controls, GIS importer, police systems and vehicle work are preserved.
- New authoritative boundary evidence added to `docs/GUJRANWALA_MAP_SOURCES.md`: 2015 JICA/GWMC location map distinguishes city, peri-urban and district boundaries and depicts the canal, distributary, rail corridor and main road approaches; 2025 Urban Unit CBAP supplies city-boundary, parks and population-density context; PMU-LGCDD portal lists district KMZ and MC structure-plan material. Sources are recorded with date and limitations.
- Boundary decision: do not use the full 2,433 sq km district as the detailed municipal city. Reconcile dated MC 2013/2019, EBA, urban-growth/PUSP, and historical city/peri-urban references first. The high-detail city candidate is the latest official MC Gujranwala boundary, with a separately identified peri-urban streaming buffer. No final polygon or exact full-city coverage is claimed yet.
- Extended the existing `tools/build_gujranwala_osm.py` in place: it can now clip by a reviewed Osmosis `.poly` polygon using `GUJRANWALA_OSM_POLYGON`, or retain the original prototype bbox fallback. It records extent method/name, boundary source/confidence and bbox envelope in metadata, and validates the configured bounds. The old 0.02-degree test tile remains explicitly a prototype.
- The official PMU district KMZ URL was checked but direct retrieval from this execution environment failed. The existing Actions KMZ inspector and workflow are retained; no fabricated KMZ manifest, polygon or generated full-city GeoJSON was added.
- Validation status: source/code changes require GitHub re-fetch and Python syntax/structural checks. OSMium extraction, full-city boundary reconciliation, GeoJSON generation, Godot import/runtime, visual accuracy and Android performance are still pending.


- Post-write verification: re-fetched the updated builder, source document and ledger from GitHub. Structural checks confirmed polygon clipping, bbox fallback, boundary metadata, Pakistan-world scope and city-versus-district separation are present. Push-triggered Actions run 52994802468 failed at job initialization with `steps: null`, matching the previously observed runner-level failure; this does not validate or invalidate the Python/GIS script. No GeoJSON artifact was produced or claimed. Latest code/runtime checks and full-city data generation remain pending.


## Continuation — Pakistan world geography manifest and streaming foundation (31 December 2026)

- Re-fetched the working branch head, canonical ledger, existing map source document, OSM builder, KMZ inspector and Actions workflow before continuing. No existing GIS importer, builder, player system or police feature was recreated.
- Added `godot/data/pakistan_world_geography_manifest.json`: a structured national layer inventory for country/province/district/local-government boundaries, terrain, rivers/water, coastline/landforms, roads, rail, settlements/buildings and Gujranwala detailed-city coverage. Every layer is explicitly marked pending or prototype-only where geometry has not been acquired.
- Added `docs/PAKISTAN_WORLD_GEOGRAPHY_AND_STREAMING_2026-12-31.md`: source matrix, licence caveats, boundary rules, national-to-street LOD/streaming model and geographic acceptance gates.
- Sources recorded: Geofabrik daily Pakistan OSM extract (ODbL); PBS GIS (authoritative hierarchy/change reference); OCHA COD-AB Pakistan (2022 source, reviewed 2024; licence/currency verification required); HydroRIVERS (generalized network and HydroSHEDS licence terms); and PMU-LGCDD Gujranwala planning portal. No source geometry was represented as downloaded or imported in this session.
- Streaming design preserves WGS84 source coordinates, uses suitable local metric CRS for mesh/distance calculations, maintains chunk-edge continuity, and separates national context, regional context, city detail and street detail. It explicitly forbids geographic scale compression or speed manipulation.
- GitHub structural verification: manifest JSON parsed successfully with 11 layer definitions and 5 source records; companion document re-fetched (7772 characters). These are source/configuration checks only, not GIS geometry or Godot runtime tests.
- Latest Actions history still shows the OSM build failing at job initialization with no useful step logs; no successful artifact is confirmed. Avoid repeated blind reruns. Root cause remains unresolved.
- Remaining major blockers: acquire and legally verify actual Pakistan administrative/terrain/hydrography geometry; obtain and reconcile official MC Gujranwala boundary geometry; build full-city OSM extract; validate and import streamed map; then integrate the live player into that same world. Do not claim full Pakistan/Gujranwala map completion until these gates pass.


## Continuation — Pakistan world manifest quality gate (31 December 2026)

- Inspected the existing Gujranwala GeoJSON validator and Actions workflow before extending the pipeline. Added a separate `tools/validate_pakistan_world_manifest.py` rather than mixing national manifest checks into the city GeoJSON validator.
- The new validator checks schema version, connected-world identity, Pakistan/Gujranwala priority, required fields, unique layer/source IDs, HTTPS source URLs, source metadata presence and streaming LOD/quality-gate definitions. It explicitly reports that it validates manifest structure only, not licence rights, geographic accuracy or actual source geometry.
- Updated the existing Gujranwala GIS Actions workflow to run this manifest check before attempting KMZ acquisition and city extraction, and added the manifest/validator to workflow path triggers. Existing extraction and GeoJSON validation steps remain intact.
- GitHub re-fetch verification: manifest JSON parsed successfully (11 layers, 5 candidate sources); validator and workflow changes were re-fetched. Structural inspection: {"validatorHasUniqueIds":true,"validatorHasHTTPS":true,"workflowRunsValidator":true,"workflowTriggersOnManifest":true,"manifestJSON":true}. No Actions runtime success is claimed; the known runner initialization issue still prevents treating the workflow as executed.
- Next: resolve CI runner availability, acquire source datasets with verified terms, then validate actual geometry and build Gujranwala from a reconciled municipal polygon. Player-on-map integration remains downstream of valid geographic data.


## Continuation — Gujranwala boundary evidence and data-rights refinement (31 December 2026)

- Re-fetched the branch head, canonical ledger, existing Pakistan world manifest, source/streaming document and Gujranwala OSM builder before editing. Working branch remains `develop-gujranwala-city`; starting head was `fc848d3b38cf7b59c6116b988a09cbd02a90add7`.
- Reviewed the PMU-LGCDD 2023–2043 Site Development Zone Structure Plan PDF for MC Gujranwala and MC Ladhewala Warraich. Its legend separately identifies MC Boundary (2013), MC Boundary (2019), Established Builtup Area, PUSP Boundary, Urban Growth Boundary, existing road hierarchy/settlements and proposed structure-plan roads/zones. MC Ladhewala Warraich is mapped as a separate local government; MC Gujranwala plan notification is stated as 29 April 2024.
- Updated the existing Pakistan world manifest with this planning source and its distinct boundary/land-use classes. Added a separate PBS data-dissemination policy source record so geospatial access/reuse is not assumed open by default. Updated the existing source/streaming document with the same findings.
- Important limitation: the SDZ PDF is a planning-map reference, not vector GIS geometry. It has not been georeferenced/vectorized and cannot yet be used as the official MC polygon or the OSM clipping polygon. No full-city GeoJSON or boundary is claimed.
- PBS policy review: Tier 1/2 products carry open-government reuse terms with attribution, but block maps/shapefiles/coordinates are specifically classified and map products may require approval/MOU or fees. Exact asset-level permission must be checked before acquisition or redistribution.
- External source references reviewed: PMU-LGCDD SDZ plan https://pmu-lgcdd.gop.pk/wp-content/uploads/2025/03/02-MC-Gujranwala.pdf and PBS data-dissemination policy https://www.pbs.gov.pk/data-dissemination/.
- Next: acquire a lawful vector boundary or obtain a suitable georeferenced source map with scale/control points; reconcile MC 2013/2019 versus EBA/PUSP/growth extent; only then configure the existing polygon-based OSM builder. Do not promote a visually traced PDF line to verified legal boundary without independent checks.


## Founder sequencing clarification — Gujranwala first (31 December 2026)

- Founder clarified the production sequence: finish Gujranwala city development first, then test it; only after that begin detailed development of other Pakistani cities/provinces. Gujranwala is the active detailed-production focus.
- Preserve the long-term single connected Pakistan world architecture. During Phase 1, national/regional layers are only the minimum verified context needed to place Gujranwala correctly and keep future connectivity; do not start detailed street/building production for other cities.
- Added `production_sequence` and explicit phase/acceptance gates to `godot/data/pakistan_world_geography_manifest.json`.
- Updated `docs/PAKISTAN_WORLD_GEOGRAPHY_AND_STREAMING_2026-12-31.md` with the Gujranwala-first sequence, Android founder-test gate and acceptance checklist.
- Phase 1 includes full Gujranwala extent reconciliation; full-city GIS acquisition/validation; roads, rail, canals, terrain and buildings; neighbourhood chunks; traffic/NPCs/vehicles/businesses/interiors; evidence-based police/service placement; player/camera/mobile controls; Godot runtime and Android device testing.
- Phase 2 (detailed work on other cities) is blocked until Gujranwala reaches the first playable acceptance standard and founder Android test is completed, with blockers fixed or explicitly accepted.
- This is a sequencing/requirements update only. It does not claim that full Gujranwala GIS, runtime integration or Android testing is complete.


## Continuation — Gujranwala OSM feature coverage refinement (31 December 2026)

- Inspected the existing builder and validator before editing. Extended the existing OSM tag-filter profile in place so amenity, shop, tourism, historic and public-transport features are extracted from nodes, ways and relations where OSM tagging supports them; the earlier profile only included nodes for amenity/tourism/historic and node/way shop features.
- Recorded the exact tag-filter expressions in generated source metadata so future validation/review can identify the extraction profile used for an artifact.
- This is a pipeline coverage improvement only. It does not create or validate a full-city dataset, prove feature completeness, or resolve the official municipal boundary. The current prototype bbox remains unchanged, and OSMium extraction plus Godot/Android runtime are still pending.


## Continuation — Gujranwala linear infrastructure importer extension (31 December 2026)

- Re-fetched the latest branch files and canonical ledger before editing. The existing GeoJSON importer was a first-pass blockout and did not render OSM railway or linear waterway features, even though the extraction pipeline already collected those tags.
- Extended `godot/scripts/gujranwala_geojson_world.gd` in place with separate railway and waterway materials plus a reusable line-geometry builder. It now renders tagged rail/light-rail/tram/disused/abandoned line features and river/canal/stream/drain/ditch line features when those geometries are present in the imported GeoJSON.
- Widths are provisional visual blockout widths, not surveyed channel or railway dimensions. OSM feature coverage and operational status are not guaranteed; abandoned/disused features are included as visible reference geometry and must be distinguished in later gameplay/data layers.
- Structural GitHub re-fetch verification: {"railwayMaterial":true,"canalMaterial":true,"railwayDispatch":true,"waterwayDispatch":true,"linearBuilder":true}. Commit: `cbd2676fa8f64a3056d9bbecd2eacd244f2009e6`.
- Not runtime verified: no Godot parser/runtime or Android device test was available in this workflow. This change does not provide full-city geometry, a validated municipal boundary, terrain, detailed track/bridge engineering, navigable water or collision-ready canal banks.
- Next: improve importer QA and chunking against the first verified full-city dataset; acquire/reconcile the lawful municipal/game-coverage polygon before expanding beyond the prototype tile.


## Continuation — reproducible OSM snapshot provenance and artifact integrity (31 December 2026)

- Improved the existing Gujranwala OSM builder to record the UTC retrieval timestamp, source PBF filename/byte size/SHA-256, generated GeoJSON SHA-256, and the already-recorded exact extraction filters in `source_metadata.json`.
- Improved the existing GeoJSON validator to require the generated-artifact checksum, calculate it in streaming 1 MiB chunks, and fail if the GeoJSON no longer matches its metadata. The validation report now carries the GeoJSON digest, source snapshot digest and retrieval timestamp.
- Checksum calculation uses bounded-memory streaming rather than loading the large Pakistan PBF/GeoJSON wholly into RAM.
- Changes committed on `develop-gujranwala-city`: builder `b0e7d2f05afebc25f4b0048f07ff0a7558dde197`; validator `708981749c99ace68d2ee0d6e1bc5f5513487eef`.
- Re-fetched both files from GitHub and structurally verified source hash, output hash, timestamp, streaming hash helper and validator mismatch rejection.
- Not yet executed against a newly downloaded PBF or generated GeoJSON in this session. This is reproducibility/integrity tooling, not proof of a successful GIS build or complete city coverage. The prototype bbox and unresolved official municipal polygon remain unchanged.
- Next: obtain/reconcile a permitted vector extent, run the pipeline in a functioning CI environment, inspect actual feature counts/coverage, then build chunk-ready city data.


## Continuation — Gujranwala boundary acquisition and polygon audit gate (31 December 2026)

- Re-fetched the branch head, canonical ledger, existing OSM builder, GeoJSON validator and city catalogue before continuing. Branch head at start: `eaed17385d2c739ad8fd1840dd5ac281a95fa369`.
- Reviewed current public boundary leads: PMU-LGCDD Gujranwala portal (district KMZ plus separate municipal planning resources), the 2023–2043 MC Gujranwala / MC Ladhewala Warraich SDZ structure plan, Punjab LG&CD's Metropolitan Corporation map, OCHA/HDX COD-AB and the 2015 JICA/GWMC city map. These sources depict different administrative and planning concepts; district, proposed metropolitan, current/historical MC, established built-up and peri-urban extents must remain distinct.
- Added `tools/validate_gujranwala_boundary_poly.py`. It audits Osmosis .poly WGS84 ranges, finite coordinates, ring closure/minimum vertices, outer-ring presence, hole first-point containment, non-zero extent and approximate area; optional JSON report output is supported.
- Added `docs/GUJRANWALA_BOUNDARY_ACQUISITION_AND_AUDIT_2026-12-31.md` documenting source leads, boundary-selection rules, provenance requirements and the next gate. No official MC vector polygon has yet been acquired.
- GitHub commits: audit tool `b1920f1de1d7751e4c0f18b726c89951f09d5548`; source/audit documentation `dd0b955ed411fed8d5389c5c368c80944f470d3a`.
- Re-fetched both new files from GitHub. Structural presence checks passed for parser, ring closure, hole containment, bounds reporting and CLI; documentation includes the official-source leads.
- Important limitation: the new tool is a structural sanity check, not legal/current boundary certification or a full topology validator. It does not detect all self-intersections/overlaps. No candidate polygon has been run through it, and no full-city OSM extract has been built. Existing prototype bbox remains unchanged.
- Next: obtain an actual vector MC boundary or officially supplied KML/KMZ layer; verify exact layer name, version/date, reuse terms and SHA-256; reconcile it against the planning references; only then create and audit the .poly and run the existing OSM builder.


## Continuation — official Gujranwala KMZ polygon candidate extraction (31 December 2026)

- Re-fetched current branch head, canonical ledger, existing KMZ inspector and GIS workflow before continuing. Branch head at start: `cbff528f0aa100f912da983e24b5096f90e827d7`.
- Public-source review clarified that PMU-LGCDD publishes a distinct MC Gujranwala SDZ PDF and a District Gujranwala KMZ. The MC SDZ plan legend distinguishes MC Boundary 2013, MC Boundary 2019, PUSP Boundary and Urban Growth Boundary; it records the MC Gujranwala plan notification date as 29 April 2024. Punjab LG&CD's administrative map separately depicts existing Municipal Corporation and proposed Metropolitan Corporation extents. These concepts must not be conflated.
- Added `tools/extract_gujranwala_boundary_candidates.py`: standard-library KMZ/KML utility extracting every polygon placemark, preserving folder hierarchy, names, description excerpt, holes and multipolygons. It writes a GeoJSON candidate inventory plus a provenance manifest with source archive SHA-256. Every feature is explicitly marked unreviewed; no candidate is selected automatically.
- Added `tests/test_gujranwala_boundary_candidates.py` with two tests covering extraction of named/foldered polygon with a hole and rejection of an unclosed ring.
- Added `docs/GUJRANWALA_KMZ_POLYGON_CANDIDATES_2026-12-31.md` with direct official source links, boundary distinctions and review gates.
- Updated `.github/workflows/build-gujranwala-osm.yml` path triggers and added the candidate extractor unit-test step before KMZ acquisition.
- GitHub commits: extractor `c9328a83edb75e930cc41f71b5ae68959354f5a6`; documentation `01b004c1c28400d1e301a6a5590fc8844234baf7`; tests `9e8498b52141ed05e2e7781422a55137adf33a64`; workflow `537abe40aeba5c55934e51dbdf7dfdc9d3e5ae79`.
- Re-fetched extractor, test, documentation and workflow from GitHub. Structural checks confirmed polygon/multipolygon and hole handling, no-auto-selection marker, source hash, two test cases and workflow test step.
- Not yet runtime executed: CI runner has previously failed at job initialization; no successful unit-test run is claimed. The official KMZ download also failed in the current development environment, so no real candidate polygons have been extracted or selected. Current prototype bbox remains unchanged; no full-city GeoJSON is claimed.
- Next: get a functioning CI/download path, run the new extractor and existing inspector against the official district KMZ, inspect exact named candidates and extents, reconcile MC 2019 against the notified SDZ plan, then audit only the reviewed candidate polygon before full-city OSM extraction.


## Continuation — official MC 2019 boundary export route and KMZ workflow wiring (31 December 2026)

- Re-checked the latest branch head and canonical ledger, then inspected the existing KMZ inspector, candidate extractor, boundary validator and workflow before editing. No GIS/player/police system was recreated.
- Fresh public-source review of the PMU-LGCDD Planning Support System page shows a visible **MC 2019 Boundaries** layer, **Established Built-Up Area (EBA)**, mauza/khasra/union-council boundaries, road/rail/bridge layers and a KML tool area. This is now the leading official vector-acquisition route to investigate, because it may provide MC 2019 geometry without tracing the PDF. It is not yet confirmed that the layer can be exported anonymously, that KML export includes selected portal layer geometry, or that redistribution is permitted. Those facts must be verified before using any export.
- Added this portal acquisition procedure and explicit distinctions (MC 2019 vs EBA vs proposed Metropolitan Corporation vs district) to `docs/GUJRANWALA_MAP_SOURCES.md`.
- Corrected an integration gap in the existing Actions workflow: after the existing official KMZ inspector downloads and stores `district_gujranwala_official.kmz`, the workflow now invokes the existing candidate extractor on that exact archive and writes the candidate GeoJSON + provenance manifest under `godot/data/planning_reference/`. The existing artifact upload already includes that directory. This makes the candidate extraction step part of the pipeline when Actions can run.
- Workflow commit: `89f7b56daa442cc6cf86b9dce0cd15d9b7eb9602`. Source-document commit: `d279c8d2d593d62338febe48ef5b76b6d47e6756`.
- Re-checked latest Actions run #16 (run ID `53005892240`): it failed during job initialization and GitHub returned `steps: null`; there are still no step logs and no artifacts. This confirms the current blocker is before workflow steps execute; it does not prove the Python scripts pass or fail. Do not claim that the KMZ has been downloaded or candidate extraction executed.
- No official MC 2019 vector has yet been acquired; no candidate polygon has been reviewed/selected; no .poly audit or full-city OSM extraction has run. The tiny prototype bbox remains the only configured extent. No Godot runtime or Android device test is claimed.
- Next: obtain the MC 2019 vector/KML from the public PSS export if available and permitted, otherwise request it from PMU-LGCDD/MC Gujranwala. Independently keep the district KMZ candidate route ready. Once a candidate is acquired, inspect exact layer/folder names, date, bounds and geometry, reconcile it with the notified SDZ map and administrative reference, then audit a separately documented playable-area polygon before building the full-city OSM extract.


## Continuation — PSS layer catalogue interpretation and CI runner diagnosis (31 December 2026)

- Re-fetched latest branch head and canonical ledger, then inspected the existing PSS source notes, KMZ inspector/extractor and Actions run history before making changes.
- Opened the live PMU-LGCDD PSS portal. Its public layer catalogue explicitly lists **MC 2019 Boundaries** and **Established Built-Up Area (EBA) Boundaries** separately, along with mauza/khasra/union-council boundaries, railway, road hierarchy and bridges/flyovers. The portal also displays separate Coordinate, Area and KML tools and a draw/mark-locations workflow for zoning analysis.
- Important interpretation correction: the visible KML tool is **not proof** that the selected official MC 2019 layer can be exported. It may be an input/drawing tool for a user-defined analysis boundary. Public page text does not establish a documented layer export endpoint, vector download URL or redistribution permission. Updated `docs/GUJRANWALA_MAP_SOURCES.md` to prevent treating a drawn polygon or the KML button as official MC geometry.
- Public sources: PSS portal https://pmu-lgcdd.gop.pk/portal/ ; Gujranwala planning portal https://pmu-lgcdd.gop.pk/gujranwala/ ; the published SDZ plan independently distinguishes MC 2013 and MC 2019 boundaries https://pmu-lgcdd.gop.pk/wp-content/uploads/2025/03/02-MC-Gujranwala.pdf .
- Inspected latest workflow run #17 (ID `53006088572`, commit `89f7b56daa442cc6cf86b9dce0cd15d9b7eb9602`). GitHub returned a completed failed job with `steps: null`; fetching job logs returned 404/BlobNotFound. Thus the job is failing before any observable step execution/logging. This still does not identify the underlying cause or validate the workflow scripts. No blind rerun was started.
- Existing workflow wiring remains: inspector downloads/inspects the district KMZ; candidate extractor is then invoked on the inspector's archive; artifacts include the planning-reference directory. This code has not run successfully in Actions.
- No MC vector has been acquired; no polygon candidate has been extracted or reviewed; no boundary .poly audit/full-city OSM build has run. Prototype bbox remains unchanged. No Godot runtime or Android test is claimed.
- Next: pursue an explicit official MC 2019 GIS/KML/Shapefile request or a clearly documented source-layer export, with date, metadata and reuse terms. In parallel, investigate repository Actions configuration/runner availability separately from GIS code; do not infer a Python failure from job-init failure. Once a legitimate vector arrives, reconcile and audit it before full-city extraction.


## Continuation — GIS regression coverage and Actions retry (31 December 2026)

- Re-fetched branch head and ledger before continuing. Inspected the current builder, KMZ inspector, polygon candidate extractor and test suite. The builder still clearly labels the default 0.02° rectangle as a prototype; no full-city boundary was silently substituted.
- Re-tried the latest failed Actions job #17 using GitHub's failed-job rerun. Attempt 2 was accepted and queued, then completed failed again. Latest job record again exposed `steps: null` and no log URL. This is a repeatable pre-step/runner bootstrap blocker, not evidence of a Python GIS test failure. No further blind retries were started.
- Re-checked the official district KMZ direct URL from the development environment; the web retrieval endpoint reported it inaccessible and container download failed again. No archive was acquired in this session.
- Expanded `tests/test_gujranwala_boundary_candidates.py` with three additional regression cases: MultiGeometry polygons are retained as MultiPolygon; out-of-range WGS84 coordinates are rejected; non-polygon placemarks are skipped rather than falsely counted as boundary candidates. Existing folder/hole/provenance and unclosed-ring tests remain.
- Test expansion commit: `c1e80e32a0f1dfe937d247e0a572840da869efe7`. The tests are committed but not runtime-executed because Actions runner bootstrap remains unavailable; do not report them as passing.
- The live PSS portal remains a useful visual layer catalogue, not an acquired dataset. It lists MC 2019 and EBA separately, plus road/rail/bridge layers; its KML control is not verified as an export of selected source layers. Source references: https://pmu-lgcdd.gop.pk/portal/ and https://pmu-lgcdd.gop.pk/gujranwala/ .
- No MC vector, candidate polygon, .poly audit, full-city OSM GeoJSON or Android test has been produced. The default prototype extent remains unchanged. No detailed work on other Pakistani cities has begun.
- Next: resolve runner/Actions service availability or use a separately functioning build environment; obtain official MC 2019 geometry from PMU-LGCDD/MC Gujranwala with metadata and reuse terms; only then select/audit the city boundary and generate the full-city OSM extract.

## Continuation — additional municipal-boundary evidence (31 December 2026)

- Re-read the canonical ledger, source notes, OSM builder, .poly validator and official KMZ inspector before continuing. No existing map pipeline files were recreated.
- Checked the latest Actions workflow definition and status. Workflow `Build Gujranwala OSM tile` remains enabled, but run #18 (ID `53006633154`) attempt 2 is completed failure with `steps: null`; no step logs or artifacts are available. This still points to a runner/job bootstrap problem before observable steps, not a proven Python/GIS test failure. No further blind retry was started.
- Researched the official PMU-LGCDD upload index: it lists `02-MC-Gujranwala.pdf` (41 MB, 27 March 2025) separately from the District Gujranwala KMZ and other local-government plans. The MC 2023–2043 SDZ map explicitly distinguishes MC Boundary 2013 and MC Boundary 2019. The PDF download endpoint was not retrievable by the current environment; no local PDF inspection, vector extraction or georeferencing was performed.
- Found OSM-derived relation 16108369 identified as **Gujranwala City Tehsil** (admin_level 7 / subdistrict), not confirmed MC 2019 geometry. Recorded it only as a separate administrative-context lead; it must not be substituted for MC boundary or game playable boundary.
- Urban Unit 2025 CBAP describes an approximate 300 km² city geographical area and provides a municipal-boundary map; GHSL-based urban-centre context reports 56 km² built-up area in 2020. These are different spatial definitions and are recorded as cross-checks only, not boundary geometry.
- Updated `docs/GUJRANWALA_MAP_SOURCES.md` with these sources, the distinctions, and a ranked acquisition path: official MC 2019 GIS request/export first; documented source-layer PSS export second; georeferenced official PDF only as provisional cartographic reference; OSM City Tehsil relation as separate context.
- Still no official MC 2019 vector, reviewed polygon, .poly audit, full-city OSM extract, successful CI build, Godot runtime verification or Android test. The 0.02° prototype bbox remains unchanged. No other Pakistani city detailed production has started.
- Next: pursue an explicit MC 2019 GIS source/export; in parallel, investigate a runner-independent way to execute the existing GIS tests and inspect the workflow bootstrap failure. Only use a polygon for full-city extraction after source identity, vintage, licence and geometry checks are documented.

## Continuation — official boundary-data request route identified (31 December 2026)

- Identified current official contact routes from Punjab LG&CD / PMU pages: Metropolitan Corporation Gujranwala directory entry lists **055-9230096** and **mcg.gujranwala@gmail.com**; PMU-LGCDD lists **(042)-99202313-14** via its contact page; LG&CD Public Information Officer lists **042-99214320** and **lgcd.dept@gmail.com**.
- Added these contacts and their intended use to `docs/GUJRANWALA_MAP_SOURCES.md`. No email or phone call has been sent; the user must authorize/contact the offices if an external request is to be made.
- Preferred next step is to request MC 2019 boundary GIS/KML/Shapefile, coordinate reference system, source date, metadata, and permitted reuse/redistribution terms directly from Metropolitan Corporation Gujranwala, copying PMU-LGCDD if needed. Request separate MC 2013, MC 2019 and EBA layers if available.
- Repository source notes and canonical ledger remain the sole tracking records. No data file or boundary geometry has yet been acquired; no full-city extraction or Android test is claimed.

## Continuation — Gujranwala satellite, aerial and street-imagery research (31 December 2026)

- Re-read the canonical ledger and existing Gujranwala map source register before adding new research. Added `docs/GUJRANWALA_IMAGERY_RESEARCH_2026-12-31.md` (commit `3578abb8b5babebed36ec280c6a2f7499a16ad54`) as a dedicated register; no existing GIS files or trackers were recreated.
- Identified Copernicus Sentinel-2 as an openly licensed satellite source. Its 10 m bands are appropriate for broad land-cover, water/green-space and urban-edge/change QA, not individual building footprints, narrow streets or facade-level detail. Record scene IDs, sensing dates, CRS, cloud cover, pixel size and processing metadata.
- Identified The Urban Unit HMIS metadata/viewer as a strong Gujranwala urban-expansion evidence source: its metadata describes multi-date high-resolution satellite-image-derived urban extents, including Gujranwala and a 2023 city layer. Direct downloadable Gujranwala data/API and commercial redistribution terms remain unverified; its visible KML function is documented as KML upload for user-defined geometry, not proof of layer export.
- Identified OpenAerialMap as an open aerial-imagery discovery platform, but Gujranwala coverage has not been confirmed.
- Identified Mapillary and KartaView as potential street-level imagery sources. Their platform documentation describes crowdsourced imagery and CC-BY-SA licensing, but actual Gujranwala sequence coverage, timestamps and density have not been verified. A KartaView nearby-photo API lookup was inaccessible in this environment; do not claim coverage.
- Added two named Explore PK Gujranwala drone-tour references (11 May 2025 and 10 April 2025) with publisher-described landmark lists. These are observation leads, not survey geometry; YouTube rights do not permit downloading/reusing footage without permission/licence.
- Added three Gujranwala Pexels aerial assets (one aerial highway video and two aerial photographs). Pexels licence allows commercial use subject to its restrictions; standalone redistribution is prohibited and depicted brands/people/third-party works may carry separate rights. Retain contributor, URL, retrieval date and licence evidence if any shipped asset is used.
- Added a separate Pakistan map-publication compliance gate referencing the Surveying and Mapping Act 2014, 2020 amendment and Survey of Pakistan public registration guidance. This is not a legal opinion: before distributing a Gujranwala/Pakistan map in the game, obtain qualified legal guidance and written Survey of Pakistan clarification on registration, map vetting/clearance and applicable data-use requirements. Open-source data licences do not automatically resolve local regulatory requirements.
- No satellite scenes, street-imagery sequences, drone videos or Pexels assets were downloaded or added to the game. No actual city-scale polygon, full-city OSM extract, Godot runtime test or Android test was produced by this research update. The 0.02° prototype bbox remains unchanged.
- Next: verify real Gujranwala street-imagery coverage by coordinates; inspect Urban Unit's documented data-download/API route and reuse terms; acquire cloud-filtered Sentinel-2 scenes with provenance; then cross-check them against existing OSM and official boundary evidence. Preserve the founder-approved Gujranwala-first sequence.

## Continuation — Urban Unit GIS evidence and KartaView coverage probe (31 December 2026)

- Re-read the canonical ledger and existing imagery/source documents before continuing. No existing GIS importer, boundary extractor or map tracker was recreated.
- Expanded the imagery register with concrete Urban Unit HMIS metadata evidence: 2023-24 satellite-derived built-up layer; Gujranwala urban-expansion layers for 1995/2005/2015/2022/2023; water-supply network coverage for Gujranwala (2016-24); sewerage network coverage for Gujranwala (2016-24); and historical railway track/station layers (2014-16 / 2015-16). These dates are retained as source vintages, not assumed current conditions. Public metadata does not establish a bulk GIS download URL or commercial reuse permission. The GIS viewer's KML panel is an input/upload control, not verified export of official layer geometry.
- Updated `docs/GUJRANWALA_IMAGERY_RESEARCH_2026-12-31.md` and `docs/GUJRANWALA_MAP_SOURCES.md` with the above evidence and explicit download/reuse limitations. Commits: imagery register `8fbe18d42290cfac8592d96fc75b5788b20648a3`; map sources `a8124238ae62d94bf7bb5d970e531d283a9b5308`.
- Added `tools/probe_gujranwala_kartaview.py`, a standard-library-only public KartaView metadata coverage probe. It requires an explicit WGS84 bbox (no guessed municipal boundary), samples a deterministic bounded grid, conservatively paces the unauthenticated public API at 36.5 seconds/request (documented 100 requests/hour tier), deduplicates geotagged photo/sequence metadata, and writes GeoJSON plus a provenance report/checksum. It intentionally does not download or redistribute image files. Commit: `fa7d7675e50b941de1547b4d157699ec95eaa1fc`.
- Added `tests/test_gujranwala_kartaview_probe.py` with five tests for bbox ordering, bounded sampling, small-area sampling, metadata-to-GeoJSON conversion and invalid/missing coordinates. Commit: `ff9e69d8ff38dffc87d9413c7c00f40845903fe5`.
- Updated `.github/workflows/build-gujranwala-osm.yml` to trigger on the new probe/test files and run the complete Python test suite via unittest discovery, rather than only the boundary-candidate tests. Commit: `6917a881823611771bdd23699e018dd2dba07f71`.
- Structural verification by fetching all new/updated files from GitHub confirmed the probe API endpoint, conservative request budget, metadata-only output policy, five test cases, and workflow test command/path triggers. **The tests have not yet executed successfully.** Push-triggered workflow run #19 (ID `53011991055`) was queued at the last check; no passing result or artifact is claimed.
- Direct KartaView API retrieval from the current web environment was inaccessible. Therefore actual Gujranwala street-imagery coverage remains unknown; the new probe must be run only after a reviewed city/playable-area polygon is available. The Urban Unit data files themselves have not been downloaded.
- No satellite imagery or aerial footage has been downloaded into the game; no official MC 2019 boundary, reviewed city polygon, full-city OSM extract, Godot runtime test or Android device test has been produced. The existing 0.02° central-city prototype bbox remains unchanged.
- Next: inspect workflow #19's actual outcome and runner diagnostics; once a lawful reviewed Gujranwala extent is acquired, run the bounded KartaView metadata probe; continue verifying documented Urban Unit data access/reuse routes and acquire suitable Sentinel-2 scenes with full provenance. Keep Gujranwala as the only detailed city production target until the founder's Android test gate is met.

## Continuation — first successful remote GIS execution, Sentinel-2 inventory and OSM validation correction (31 December 2026)

- GitHub Actions runner infrastructure is now functioning. The first manifest failure was a real schema issue: `gujranwala_detailed_city` had no `candidate_sources`. Added four grounded source candidates to `godot/data/pakistan_world_geography_manifest.json` (commit `8feaa94c9ff2c74666161e60d50acae299bfe4eb`). Subsequent workflow manifest validation passed.
- The all-tests workflow run completed 14 Python tests successfully (boundary candidate extraction, KartaView probe and Sentinel-2 catalogue search tests). The full test discovery is now part of the workflow.
- The Copernicus Sentinel-2 STAC search step executed successfully in GitHub Actions for the broad regional research envelope `74.0,31.95,74.4,32.35`, date range 2025-01-01 to 2026-12-31, cloud cover below 20%, limit 100. It returned 100 scene records and generated footprint GeoJSON plus scene inventory JSON. These are catalogue metadata/footprints only; no satellite raster imagery was downloaded. The search extent is not an MC, municipal or playable-area boundary.
- Official PMU-LGCDD district KMZ acquisition succeeded: archive size 14,680,684 bytes; SHA-256 `7705430b6cf6a4bd473efd5e5c57b85b873a306b51920589e2e565211f32a0bd`. Its only KML document contains zero placemarks and zero geometries; the existing candidate extractor correctly returned zero polygon candidates. This district KMZ therefore does not supply the required MC 2019 vector.
- The Pakistan Geofabrik PBF download succeeded in the later workflow run despite an earlier transient network-unreachable error. The existing builder generated a 961-feature GeoJSON for the original tiny central-city prototype bbox. This is not full-city coverage.
- The GeoJSON validator then reported 794 coordinate pairs outside the bbox tolerance. Investigation of the official Osmium manual confirmed this is expected for `complete_ways`: Osmium deliberately retains every node of ways intersecting the selected region and does not clip OSM objects at the boundary. The validator was incorrectly treating reference-complete roads as an extraction failure.
- Corrected the existing builder to make extraction strategy configurable (`GUJRANWALA_OSM_EXTRACT_STRATEGY`, default `complete_ways`), record it in source metadata, and accurately describe that Osmium does not clip OSM objects. Updated the validator to allow outside-bbox coordinates only for `complete_ways` or `smart`, report the actual geometry extent and outside-coordinate count, and explain the required downstream tile clipping/splitting. Commits: builder `9dd10bc232bc524085ca8ff0f1ff7d2a5f837d09`; validator `492083361843499cb45347c4f259f7b24ca57237`.
- Found BBBike's public Pakistan PBF as an alternative OSM source. Its page listed a weekly extract last updated 27 Dec 2026 at the time of research. Added `tools/osm_extract_download.py` to try Geofabrik first and BBBike second, clean partial downloads, reject undersized files and record provider/source URL. Added tests; default fallback timeout was reduced to 45 seconds. Commits: helper `396048a614d429255cc940b31471408fb0a144a6`, tests `b65f1762b2e9be952a7337aca373fa416cb44b12`, timeout/test cleanup correction `58a21123bdb3b7ee89a0ae60028d56068245a32a` and `67a74dcfeef77dda5a2c5dfc367f69d2b72ff571`. Updated existing builder to use the helper with optional `GUJRANWALA_OSM_PBF_URLS` override (commit `8bb1ddaad1ae28797b38730ab27a6823a4090091`).
- Updated workflow to always attempt artifact upload, including research inventory, even when a later build/validation step fails; renamed the build step to clarify it creates a reference-complete extract, not a clipped file. Commit `fb5a9633c2970c29c4fb34adfc7f1270901ba961`.
- Updated imagery research documentation with BBBike source details, Sentinel-2 STAC endpoint migration (new endpoint scheduled to replace old on 12 Jan 2027), and the new scene-search utility. Commits include `dd6823dd07c85b8aa1d9b5c3f5b6a284d188155f` and `8b23bfccebd875fc17095d429c72394387f1eb29`.
- Workflow run #21 (ID `53012278530`) confirmed: manifest validation passed; all 14 then-current tests passed; Sentinel-2 catalogue search returned 100 items; official district KMZ download/inspection succeeded but contained no placemarks; candidate extractor returned zero polygons; OSM builder generated 961 features. The run failed only at the old GeoJSON outside-bbox check, which is now corrected in code. The run's upload step was skipped because the old workflow used success-only artifact upload; the updated workflow now uses `if: always()`.
- The newer downloader tests, fallback, corrected validator and artifact-retention changes are committed, but their combined workflow verification is still pending. No successful corrected validator run or artifact download is claimed yet.
- No MC 2019 polygon, full-city OSM dataset, full city map, raster scene, KartaView coverage report, Godot runtime test or Android test exists yet. The 0.02° prototype bbox remains unchanged. The detailed-city source research and full-city boundary acquisition remain active blockers.
- Next: inspect the latest CI run after the downloader/validator changes; retrieve and inspect the Sentinel-2 inventory and OSM artifacts; verify geometry bounds and feature counts; then acquire a legitimate MC/playable-area boundary before any full-city extract. Preserve all source licences, attribution and Pakistan map-publication compliance checks.

## Continuation — successful OSM prototype artifact and expanded Sentinel-2 time coverage (31 December 2026)

- Workflow run #28 (ID `53012561357`) confirmed the manifest validation and first 16 GIS tests passed, but the new OSM downloader cleanup test itself had a path-parentheses error. Fixed the assertion in `tests/test_osm_extract_download.py` (commit `db973d1f48fb392563a39f9fad25961e9535faaa`).
- Workflow run #29 (ID `53012685442`) then completed **successfully**. It passed manifest validation, all 17 Python tests, Sentinel-2 catalogue search, official KMZ acquisition/inspection, candidate extraction, OSM PBF download/build, GeoJSON validation and artifact upload.
- Downloaded and inspected the GitHub Actions artifact `raven-city-gujranwala-osm.zip`: 13,458,804 bytes; SHA-256 `693a5f9470299dd5e3758133a023da7d5d225652c489f5b11dbef0472745c811`; expiry 30 January 2027. Contents include:
  - `gujranwala_core.geojson` with 961 features and 5,526 coordinate pairs (830 LineString, 40 MultiPolygon, 91 Point).
  - Source metadata and a passed validation report.
  - Official district KMZ plus candidate manifest (zero placemarks / zero polygons).
  - Sentinel-2 scene inventory and footprint GeoJSON (initial 100-item query).
- The OSM source was Geofabrik Pakistan PBF: 159,862,614 bytes; SHA-256 `6d6147d0eb34476a7fa28dcac123fa30b2548c34aa0a51078ca2a76c7dd85079`. The BBBike fallback was added and unit-tested, but was not needed in this successful run.
- OSM feature counts: highway 796; building 43; railway 13; amenity 64; shop 13; tourism 5; other classes recorded in the validation report. This is still only the original tiny central prototype selector bbox `[74.17,32.15,74.19,32.17]`, **not** full Gujranwala. Complete-way geometry envelope is `[74.1488972,32.1167679,74.1970082,32.2154429]`; 794 coordinates extend beyond the selector bbox because reference-complete ways are retained. The validator now passes and records this; downstream chunk rendering must clip/split at tile boundaries.
- Initial Sentinel-2 search returned 100 scene records dated 3 June–17 December 2026, cloud 0.0–19.98% (median 0.355%), across tiles T43SCR/T43SDR. The approximate central anchor (74.18,32.16) lies within 50 returned footprints; one 17 Dec 2026 T43SDR scene has reported cloud cover 0.0%. No raster image was downloaded.
- The first 100-item cap hid older scenes: the initial inventory did not cover all of 2025–2026. Updated `tools/search_gujranwala_sentinel2.py` to split the requested range into six-month periods, deduplicate scenes and flag any period at the item cap. Added date-window test. Commits: script `bffa2c8171c38940bf50ec742643bcbd00423126`; test `5958826ad9563aaaa7cc725165c3e52a63b63e54`. Multi-period CI verification is pending.
- Updated `docs/GUJRANWALA_IMAGERY_RESEARCH_2026-12-31.md` with the artifact contents, checksums, coverage limits and temporal-search correction (commit `eda549da1376bbf78c5844f29493ed334b4e2848`).
- The official district KMZ still has no KML placemarks or polygon geometry; no MC 2019 vector has been acquired. No full-city polygon/OSM extract, raster scene download, KartaView coverage report, Godot runtime test or Android test is claimed. Keep the 0.02° prototype tile distinct from full city coverage.
- Next: verify the six-month Sentinel-2 query, inspect the larger scene inventory, then acquire/reconcile the lawful Gujranwala playable-area boundary before expanding the OSM extract. Use the downloaded prototype artifact only as a QA/reference slice, not as the finished city map.


## Continuation — multi-period Sentinel-2 inventory verified (31 December 2026)

- Workflow run #30 (ID `53012953738`) completed successfully for the six-month-window Sentinel-2 query. Workflow run #31 (ID `53012966201`) also completed successfully and executed the updated regression suite: **18/18 Python tests passed**, including the date-window coverage test.
- The verified run queried four non-overlapping periods for the broad regional research envelope `[74.0,31.95,74.4,32.35]`, cloud cover below 20%, with a limit of 100 per period. Returned counts were 92 (Jan–Jun 2025), 93 (Jul–Dec 2025), 86 (Jan–Jun 2026), and 85 (Jul–Dec 2026): **356 unique scene records total**, zero search errors, and zero periods reaching the 100-item cap.
- Inspected the run #31 artifact `raven-city-gujranwala-osm.zip` (13,477,358 bytes; artifact digest reported by GitHub: `sha256:3b307a1456210973b0f6a3a6c43b653ca92d4e18411db787264683f55f1b3eba`). Inventory dates range from 4 January 2025 to 17 December 2026; cloud cover is 0.0–19.98% (median 0.06%); platform counts are Sentinel-2C 149, Sentinel-2B 148 and Sentinel-2A 59; tile counts are T43SCR 184 and T43SDR 172.
- The artifact contains catalogue metadata and scene footprints only. **No Sentinel-2 raster imagery was downloaded.** The query envelope is a regional research extent, not an official MC boundary or playable-city polygon; 10 m imagery is suitable for broad land-cover/urban-edge QA, not detailed buildings or narrow streets.
- The OSM output in this artifact remains the same tiny central prototype bbox and 961-feature QA slice. The official district KMZ still contains zero placemarks/polygons, so the MC 2019 boundary blocker remains unresolved. Do not expand the OSM extract or claim full-city coverage based on this run.
- Latest observed checkout SHA in the successful workflow log: `79642091122ca9d6588d2e889f9f1c508ba745ab`. Development remains on `develop-gujranwala-city`; no merge to `main`.


## Continuation — Urban Unit HMIS PLGA 2019 boundary source lead (31 December 2026)

- Continued boundary acquisition research against the existing source register and canonical ledger; no existing GIS pipeline or tracker was recreated.
- Found the Urban Unit's public HMIS v2 spatial metadata explicitly listing **MC boundary — PLGA 2019**, defined as city administrative limits under the Local Government Department's Local Government Act 2019. The HMIS v3 user manual also documents the formal MC (PLGA 2019) administrative overlay in its GIS viewer.
- Added the evidence and source URLs to `docs/GUJRANWALA_IMAGERY_RESEARCH_2026-12-31.md` and `docs/GUJRANWALA_MAP_SOURCES.md`.
- This narrows the next acquisition route to the correct municipal boundary class, but it is **not yet the Gujranwala polygon**: no downloadable feature geometry, CRS, accuracy, exact vintage, service endpoint or commercial reuse permission has been verified. The documented KML tool is an upload/input tool, not proof of official layer export.
- Next: inspect the normal documented HMIS viewer workflow for selecting Gujranwala and any explicit export/download control. If unavailable, request the specific MC PLGA 2019 GIS feature and written reuse terms from the Urban Unit/PMU. Do not scrape undocumented endpoints, use a hand-drawn polygon as official, or expand the OSM extract before boundary review.
- No code runtime or Android test was run in this research-only continuation; the existing 0.02° prototype bbox remains unchanged.


## Continuation — metric GeoJSON chunking foundation added (31 December 2026)

- Added `tools/chunk_gujranwala_geojson.py` and regression tests in `tests/test_gujranwala_metric_chunks.py`. The tool projects WGS84 input into UTM zone 43N (EPSG:32643), clips vector geometries to exact **1,000 m × 1,000 m** tile rectangles, transforms the clipped results back to WGS84 GeoJSON, and writes a deterministic chunk index with source hash, feature counts, clipping counts, metric bounds and source-boundary provenance.
- The chunker preserves feature IDs and source properties, adds per-chunk source-index/clipping flags, and rejects invalid/empty geometries instead of silently repairing or dropping them. Cross-tile features are deliberately represented in each intersected tile with geometry clipped to that tile; shared edge geometry may therefore appear in adjacent chunks.
- Added Shapely and pyproj installation to the existing Gujranwala GitHub Actions workflow; the regression suite runs before chunk generation. The generated chunks and index are included in the workflow artifact.
- **Scope warning:** the chunker consumes the existing tiny central-city prototype GeoJSON. Its output is explicitly labelled `prototype_extent_chunked_not_full_city`; this is a streaming/geometry pipeline test, not a full Gujranwala map or an official city boundary. The source bbox remains unchanged.
- Initial CI verification is pending. No Godot runtime, visual rendering or Android device test is claimed. If CI reveals geometry/topology issues, fix them before integrating chunk loading into the game.
- Commits: chunker `4ef221bbc3cc87d0bd7ff7ef4dac4e6f0f77ee43`; tests `8dc973b82af29496197ed1f7851ed9252cbd9981`; workflow `6198806fc49e57197840049a9ffec7c7c1600779`.


### Chunker integration follow-up — workflow and test corrections (31 December 2026)

- Corrected the existing workflow file to actually include the chunker/test paths, install `shapely` and `pyproj`, execute chunk generation after GeoJSON validation, and upload the generated chunk directory. The earlier workflow edit commit did not change the file contents; the effective workflow integration is commit `4aea5aabf9fb72402d54fee1184bc329d3b3c538`.
- Strengthened the clipping regression test to assert that polygon holes survive clipping and that every output geometry stays within its own 1 km metric tile after round-trip projection. The hole assertion handles both Polygon and MultiPolygon outputs. Test correction commit: `363c46479e77551960eb4dd649f33ae7285ced2b`.
- Current branch head should be checked from GitHub before the next task. CI has not yet been observed for these commits, so the full workflow result remains **pending**; do not claim the new tests or artifact generation have passed.


### HMIS acquisition route clarified (31 December 2026)
- Reviewed the official HMIS v3 GIS manual and viewer again. The manual documents KML as an upload/input tool and print/export as a map-view snapshot for reports; it does not document a vector download/export for the MC PLGA 2019 boundary. No public spatial feature-service endpoint or API contract for the MC layer was identified in the reviewed public documentation.
- Updated the dated imagery research note with the evidence and a precise data-request specification: Gujranwala MC PLGA 2019 geometry, native GIS format, CRS, coordinate accuracy, source/vintage and written commercial game redistribution terms. No data request has been sent.
- GitHub Actions run #32 (ID `53017109004`) has completed its dependency installation, Pakistan manifest validation and full GIS utility test step successfully, including the new metric-chunk tests. The rest of the workflow is still running; do not treat the full build/chunk artifact as passed until the run completes. Run #33 (ID `53017121852`) is queued behind the workflow concurrency group after the follow-up test correction.
- Current chunker code/test/workflow commits: `4ef221bbc3cc87d0bd7ff7ef4dac4e6f0f77ee43`, `363c46479e77551960eb4dd649f33ae7285ced2b`, `4aea5aabf9fb72402d54fee1184bc329d3b3c538`. The effective ledger head must be fetched before the next task.


### Verified metric chunk build — GitHub Actions run #32 (31 December 2026)
- Run #32 (ID `53017109004`, workflow commit `4aea5aabf9fb72402d54fee1184bc329d3b3c538`) completed successfully. All workflow steps passed: dependency install, Pakistan manifest validation, GIS unit tests, Sentinel-2 catalogue query, official KMZ inspection, boundary-candidate extraction, OSM build, GeoJSON validation, metric chunk generation and artifact upload.
- Downloaded and inspected artifact `raven-city-gujranwala-osm` (artifact ID `18352140124`, 13,567,782 bytes, GitHub SHA-256 `b54c94cf93631f12103dd0689dac5beb1533deb78ce6c80237567d17fae8455e`).
- Verified validation report: 961 OSM features / 5,526 coordinate pairs; 830 LineStrings, 40 MultiPolygons and 91 Points; structural/integrity status passed. It remains the original bbox `[74.17,32.15,74.19,32.17]`, with 794 coordinate pairs beyond the selector bbox because complete ways are retained.
- Verified chunk index: **34 non-empty 1 km × 1 km UTM 43N chunks**, 1,207 feature instances across chunks, 426 clipped feature instances, source hash recorded. Projected complete-way geometry envelope spans about 4.50 km east-west by 10.95 km north-south. The chunk index correctly labels its status `prototype_extent_chunked_not_full_city` and boundary source `prototype_bbox_only`.
- Verified Sentinel-2 catalogue inventory again: 356 scene records, no search errors, no periods at the item cap. These are scene footprints/metadata only; no raster imagery was downloaded.
- **This validates the chunking pipeline on the tiny prototype only. It does not validate full-city coverage, the legal MC boundary, visual rendering, Godot runtime, Android performance or gameplay.** Do not give the user a false impression that Gujranwala is complete.
- Artifact expires 30 January 2027. Run URL: https://github.com/mrjoker0001/RAVEN-CITY/actions/runs/53017109004 .

### KartaView probe integrated into the next CI run (31 December 2026)
- Added a conservative metadata-only KartaView API probe to the existing workflow, sampling at most four points in the already configured prototype bbox, with 36.5-second spacing and zoom level 17. It records GeoJSON photo locations/sequence metadata only; it does not download photos or preserve image URLs.
- The step is non-blocking (`continue-on-error`) and included in the research artifact. A zero-result sample is not evidence of no city-wide imagery. Full city probing must wait for a reviewed extent and a carefully budgeted request plan.
- Workflow integration commit: `ae0aaf3433fd0e73b3a0d865a2635f0dd8cc9833`. Research register updated in commit `c1800654ce0e4781056a428aa66a51dd0350c82c`.


### Official Gujranwala GIS data request prepared (31 December 2026)
- Added `docs/GUJRANWALA_OFFICIAL_GIS_DATA_REQUEST_DRAFT.md`, a ready-to-review request for the notified MC PLGA 2019 boundary, CRS/accuracy/vintage/notification details, and available infrastructure layers plus written commercial-game redistribution terms.
- The draft explicitly distinguishes MC 2013, MC PLGA 2019, proposed metropolitan, established built-up, urban-growth, tehsil and district boundaries. It also asks for roads, rail, waterways, water/sewer utilities, zoning, parks and public facilities where available.
- It is **not sent**. No email or call has been made. Do not state otherwise or contact the agency without the project owner's explicit approval.
- Commit: `5328d018e81b953ec74725e51b3a90dc7ce3c73f`.


### Current boundary law review — PLGA 2025 (31 December 2026)
- New legal-status check found the Punjab Local Government Act 2025 in the Punjab Gazette dated 20 October 2025. Section 6 requires Government to demarcate local-area limits by Gazette order; section 7 defines local-government classification. LG&CD's current **Demarcation Notifications Under PLGA 2025** index explicitly includes Gujranwala, and its Rules page lists the Punjab Demarcation, Classification and Naming of Local Areas Rules 2025 dated 26 December 2025.
- The older Gujranwala PLGA 2019 order (5 November 2019, Gujranwala_8.pdf) identifies Metropolitan Corporation Gujranwala local area 09100, population 2,477,375 (2017 census), and enumerates revenue estates/census blocks. This is now treated as historical evidence only until the 2025/2026 notification and any transition/corrigenda are checked.
- Exact Gujranwala PLGA 2025 notification file, authenticated map/vector, effective date and amendments were not retrieved. The 2025 MC SDZ PDF's MC Boundary 2019 remains a cartographic reference, not proof of current post-2025 legal limits.
- Updated source register docs/GUJRANWALA_MAP_SOURCES.md and imagery research docs/GUJRANWALA_IMAGERY_RESEARCH_2026-12-31.md with this legal-status revision and revised acquisition gate. No boundary geometry was fabricated or digitized; OSM extract remains prototype-only.
- References: https://lgcd.punjab.gov.pk/system/files/PLGA_2025.pdf ; https://lgcd.punjab.gov.pk/node/889 ; https://lgcd.punjab.gov.pk/Rules ; https://lgcd.punjab.gov.pk/system/files/Gujranwala_8.pdf .
- Workflow run #33 (ID 53017121852) completed successfully; all 13 build steps passed including GIS tests, OSM validation, metric chunk generation and artifact upload. Run #34 (ID 53017432588) remains in progress at the non-blocking KartaView metadata probe; upload is pending. No KartaView result/artifact claim until completion.


### KartaView probe result — workflow run #34 (31 December 2026)
- Run #34 (ID 53017432588) completed successfully. All workflow steps passed, including the non-blocking KartaView metadata probe and artifact upload.
- Four sample points were queried in the tiny prototype bbox [74.17,32.15,74.19,32.17]. The report returned **0 photo features / 0 unique sequences**, with no request errors. This is only a sparse sample and does not prove city-wide absence of KartaView coverage.
- Downloaded and inspected artifact ID 18350803710, name raven-city-gujranwala-osm, size 13,568,886 bytes, SHA-256 64ba4d7e5434a64ef02e8a8e54ef3713c578d507802a846f89373350d54c30be; expires 30 January 2027. The KartaView output is metadata-only; no photos or URLs were downloaded.
- Updated the source/research records with this bounded interpretation and revised the official GIS request draft to ask first for the current PLGA 2025 demarcation and separately for the 2019 historical comparison geometry.
- Run URL: https://github.com/mrjoker0001/RAVEN-CITY/actions/runs/53017432588 .


### PLGA 2025 Gujranwala Town Corporation Gazette transcription and tests (31 December 2026)
- Discovered the Gujranwala PLGA 2025 demarcation order: SOR(LG)5-1/2026(Gujranwala), dated 2 March 2026, published as Punjab Gazette Notification 35 of 2026 on 4 March 2026. LG&CD's official PLGA 2025 index lists Gujranwala. A Gazette-formatted mirror copy was read; direct official-hosted PDF and authenticated certified copy were not independently verified.
- The mirrored Gazette includes a corrigendum dated 25 March 2026, published 30 March 2026. Corrected revenue-estate population figures and totals are used in the transcription.
- The order lists three separate Gujranwala city Town Corporations: Khiali Town (19 revenue estates, 42 UCs, corrected total 1,039,575); Aroop Town (25 estates, 38 UCs, corrected total 945,186); Peoples Town (22 estates, 35 UCs, corrected total 918,911). Combined reference total: 66 estate entries, 115 UCs, 2,903,672 population. Population reference year is not assigned in the dataset because it is not explicitly stated in the transcribed table.
- Added godot/data/gujranwala_plga_2025_demarcation.json, with source confidence and no-geometry limitations explicit. Added tests/test_gujranwala_plga_2025.py to check Gazette/corrigendum identifiers, counts, corrected totals, estate-population arithmetic and ensure the dataset does not claim to contain polygons.
- Updated .github/workflows/build-gujranwala-osm.yml to include the new test/data file in workflow triggers and include the dataset in the QA artifact.
- Updated docs/GUJRANWALA_MAP_SOURCES.md, docs/GUJRANWALA_BOUNDARY_ACQUISITION_AND_AUDIT_2026-12-31.md, and rewrote docs/GUJRANWALA_OFFICIAL_GIS_DATA_REQUEST_DRAFT.md to request the three current Town Corporation geometries and constituent revenue-estate polygons, authenticated Gazette/corrigendum, historical 2019 comparison and Cantonment/special-jurisdiction data.
- Spatial decision: keep Khiali, Aroop and Peoples as separate legal layers. Do not assume they form one contiguous polygon; obtain estate/Town Corporation geometry, test gaps/enclaves/special jurisdictions, then derive a combined playable footprint and separate streaming buffer. The 2019 MC boundary, built-up extent, 2015 JICA city/peri-urban lines and game buffer remain distinct.
- No current boundary geometry, CRS or coordinates were obtained. No full-city OSM extract is claimed. The 0.02° prototype bbox remains unchanged.
- Commits: data 28cd7b73fd7e7c35255ff7c7245f92b6bc731692; tests 42d56cc93dda1cf3949d311d1ca1fbb1326b3a50; workflow ef94a0ff3fdfc00083b6a383303aebec68d90993; source register e0879e195e810d4f4f6cabcdb3918e6398707e56; boundary audit 2dbeae56f71b006c06873baed0ef710999f03a64; GIS request bd208e439460a7c8ea9c1768777adaaf9b6dcdc9.
- New workflow run #35 (ID 53018997684) triggered by the workflow integration commit; it was in progress at last check. URL: https://github.com/mrjoker0001/RAVEN-CITY/actions/runs/53018997684 . Verify its result before claiming tests pass.


### Additional official revenue-estate / mouza map leads (31 December 2026)
- Found the official LG&CD Tehsil Council Sadar Gujranwala map issued by the Deputy Commissioner / Demarcation Officer. It depicts mouza boundaries, roads, Cantonment Board and proposed/existing municipal jurisdictions at printed scale 1 inch = 2 km. Its legend reflects older municipal classes, so it is a historical/admin cross-check, not the PLGA 2025 three-Town-Corporation map. URL: https://lgcd.punjab.gov.pk/system/files/Tehsil%20Council%20Sadar%20Gujranwala.pdf .
- The official LG&CD Division Wise Demarcation Maps index lists Gujranwala Division, but a 2025 Town Corporation map/vector was not retrieved from accessible indexed material: https://lgcd.punjab.gov.pk/node/605 .
- PULSE public GIS is based on Mussavie maps, but its own disclaimer says property lines are indicative only and not legal boundaries; complete parcel details require login. No public Town Corporation export was verified: https://lis.pulse.gop.pk/ .
- PBS GIS confirms mauza/urban maps were procured from Boards of Revenue / Local Government and that 2023 census block boundaries were digitized. This supports a formal request for mauza and census geometry, not a claim that it is openly downloadable: https://www.pbs.gov.pk/gis/ .
- PDMA Gujranwala DDMP 2025 provides district-scale tehsil/mouza/QH/PC, Cantonment, river/nullah and hazard context only: https://pdma.punjab.gov.pk/system/files/Gujranwala%20DDMP%202025.pdf .
- Updated source register, boundary audit and imagery research with these leads. No scanned map has been digitized or labelled current PLGA 2025 geometry.
- Run #35 (ID 53018997684) has passed manifest validation, full GIS unittest suite (including new PLGA 2025 tests), Sentinel-2 catalogue search, KMZ inspection, candidate extraction, OSM build, GeoJSON validation and metric chunk generation. It is currently at the non-blocking KartaView probe; artifact upload is pending. Do not claim the whole run complete until it finishes. URL: https://github.com/mrjoker0001/RAVEN-CITY/actions/runs/53018997684 .


### PLGA 2025 corrigendum replacement sequence caveat (31 December 2026)
- The final mirrored Gazette PDF's 30 March 2026 page is headed “TO BE SUBSTITUTED BEARING NOTIFICATION OF EVEN NUMBER DATED 14.03.2026”, followed by the 25 March 2026 corrigendum to Notification 35 of 2026. This indicates the 25 March text is a substituted version associated with an earlier corrigendum dated 14 March 2026.
- The 14 March version was not located. The structured data now records `corrigendum_replaces_date=2026-03-14` and uses the 25 March substituted text; the unit test checks this sequence marker. The official request draft now asks LG&CD to provide both versions and confirm the sequence.
- Dataset update commit e10ba8de42cd1d9b7e72b0514bfd1378928977cc; test update f120133279f5f6a05bf0e693283f8f16e8572351; source register e3fafb63644fc09e7ade9e3e0d93c5d946a9112c; boundary audit fa2987d2f8ea45ec37511cd86dd39117d32e1f2f; request update 4a6f032f478560c791fd42ea1eb66a791cb27726.
- Workflow run #36 (ID 53019282883) was cancelled because the previous run held the workflow concurrency group. Run #37 (ID 53019292904) is queued/pending to validate the updated data/test. Run #35 (ID 53018997684) remains in progress at the KartaView probe at the latest status check; its GIS tests and city extraction/chunk steps have passed. Do not claim run #35 complete until artifact upload and final status are verified.


### CI runtime safeguard for KartaView metadata probe (31 December 2026)
- The KartaView probe is a deliberately slow, rate-limited research step. Updated the workflow so it runs only on scheduled or manually dispatched QA, not every push, and added a 5-minute step timeout. This prevents ordinary GIS/data commits from repeatedly calling the external API and prevents a stalled probe from holding the entire city-build job indefinitely.
- Workflow change commit: 679d891ffcc079f253e92c8743185d250056cd7d.
- At the latest check, run #35 (ID 53018997684) was still in progress at the KartaView probe; steps 1–12 including the full GIS unittest suite, OSM build/validation and prototype chunking had passed. Run #37 (ID 53019292904) was pending and was created before this workflow safeguard commit. Check the next run before claiming the safeguard has been exercised.


### CI verification and artifact inspection — runs #35 and #38 (31 December 2026)
- Rechecked GitHub Actions run #35 (ID `53018997684`): completed **success**. All 14 build steps passed, including manifest validation, full GIS unittest suite, Sentinel-2 metadata inventory, KMZ/candidate inspection, OSM extract, GeoJSON validation, metric chunk generation, the non-blocking KartaView metadata probe and artifact upload.
- Run #35 artifact ID `18352557009`, name `raven-city-gujranwala-osm`, 13,571,706 bytes, SHA-256 `539d3b759780c80df73bad347069736823f55cf1c533cd1cd504603663a67c59`, expires 30 January 2027.
- Rechecked run #38 (ID `53019433399`), commit `679d891ffcc079f253e92c8743185d250056cd7d`: completed **success**. Required build/test/chunk/upload steps all passed; KartaView was correctly skipped on a push event under the new schedule/manual-only safeguard.
- Downloaded and inspected run #38 artifact ID `18350704657`, 13,570,840 bytes, SHA-256 `1196b6bf249a1ac155d0d5803bdf64deec49bd789b4fcfe33db95fa424bf75af`. Confirmed it includes `gujranwala_plga_2025_demarcation.json`, generated core GeoJSON, validation report, 1 km chunk index/chunks, planning KMZ and candidate manifests, and Sentinel-2 footprint/inventory metadata.
- The artifact's inclusion of the Gazette transcription dataset and successful test step confirms the latest corrected dataset is carried into the QA artifact. This is structural/data-pipeline verification only.
- The output still uses the unchanged prototype bbox `[74.17,32.15,74.19,32.17]`; its chunks remain explicitly prototype-only. No full-city legal geometry, complete Gujranwala map, rendered Godot scene, Android install, or device performance test is complete.
- Run URLs: https://github.com/mrjoker0001/RAVEN-CITY/actions/runs/53018997684 and https://github.com/mrjoker0001/RAVEN-CITY/actions/runs/53019433399 .
- Latest known branch head at this verification: `679d891ffcc079f253e92c8743185d250056cd7d`. Do not merge to `main`.


### PMU-LG&CD Planning Support System GIS acquisition lead (31 December 2026)
- Added the official PMU-LG&CD Planning Support System portal to the Gujranwala source register: https://pmu-lgcdd.gop.pk/portal/ .
- Its visible layer catalogue includes EBA boundaries, MC 2019 boundaries, mauza, khasra, state-land and UC boundaries, plus railway, road hierarchy, motorway, bridges/flyovers and land-use/context layers.
- Confirmed the portal is an official visual/data-access lead, but the inspected public page did not expose a documented public GIS service endpoint, direct download, layer metadata or reuse licence. No undocumented endpoint was probed and no data exported.
- The MC layer is explicitly historical PLGA 2019, not the current three PLGA 2025 Town Corporation boundaries. EBA, mauza and UC layers remain separate classes.
- Updated `docs/GUJranwala_MAP_SOURCES.md` (canonical path uses uppercase GUJRANWALA) with the portal and its limits, and expanded `docs/GUJRANWALA_OFFICIAL_GIS_DATA_REQUEST_DRAFT.md` to request Gujranwala exports, metadata and commercial reuse terms from PMU-LGCDD. The request remains unsent; no contact was made.
- Source register commit: `b65720ca7681b9e6b8dd2aeb46751969d1bb1f21`; GIS request update commit: `f6dee2a2769ddf2820056aba3b65e0e68dfaa46f`.
- Latest branch head after these documentation updates: `f6dee2a2769ddf2820056aba3b65e0e68dfaa46f`. No merge to `main`.


### PMU Gujranwala 2023–2043 report review and run #38 artifact re-verification (31 December 2026)
- Re-downloaded run #38 artifact ID `18350704657` from GitHub Actions. Local archive size: 13,570,840 bytes. Recomputed SHA-256: `1196b6bf249a1ac155d0d5803bdf64deec49bd789b4fcfe33db95fa424bf75af`, matching GitHub's artifact digest.
- Inspected archive contents: Gazette transcription JSON, core GeoJSON, validation report, chunk index and 34 prototype chunks, district planning KMZ, candidate manifests, and Sentinel-2 footprint/inventory metadata are present.
- Reconfirmed the output is still generated from bbox `[74.17,32.15,74.19,32.17]`; the archive must not be described as full-city coverage.
- Reviewed the official PMU-LGCDD District Gujranwala Land Use & Zoning Plan report (2023–2043): https://pmu-lgcdd.gop.pk/wp-content/uploads/2025/03/District-Gujranwala-Land-Use-and-Zoning-Plan-Report.pdf . It includes an MC Gujranwala classification map, 1992–2022 land-cover comparison, EBA, road/rail/canal/nullah context, growth/accessibility analysis and a 2023–2043 structure-plan road map.
- The report explicitly states that the MC Gujranwala boundary notified in 2013 was used for calculations, and its EBA extends beyond MC limits. Treat this report as historical/planning and visual QA context, not current PLGA 2025 legal geometry. Proposed roads remain a separate planned layer.
- The official PMU Gujranwala landing page separately links a 41 MB MC Gujranwala map PDF and the District Gujranwala KMZ: https://pmu-lgcdd.gop.pk/gujranwala/ . The PDF has not been georeferenced or converted into vectors; no reuse licence or native GIS export was established.
- Updated `docs/GUJRANWALA_MAP_SOURCES.md` with report content, boundary caveats, production interpretation and data-request requirements. Commit: `a4ab8549d2a2e52c5e7bfa9f4299d29c89c19fa5`.
- Next: add the 2023–2043 report and MC planning PDF to the unsent official GIS request; continue seeking authenticated PLGA 2025 Town Corporation/revenue-estate vectors. Do not digitize a legal boundary from the PDF or expand the OSM extract until an adequately sourced playable extent is approved.
- No Godot import/runtime test or Android test performed. No merge to `main`.


### Official GIS request draft extended for PMU planning source geodata (31 December 2026)
- Extended `docs/GUJRANWALA_OFFICIAL_GIS_DATA_REQUEST_DRAFT.md` to request native source geodata/QGIS project/GeoPackage or shapefiles behind the PMU 2023–2043 District Gujranwala report and MC Gujranwala planning PDF, with CRS, imagery date, scale, accuracy, field-validation coverage, boundary vintage and commercial-game permission.
- The request explicitly preserves the report's 2013 MC boundary and EBA as dated planning/historical layers, not current PLGA 2025 legal polygons.
- Commit: `5f8da8b89592c092f39599be60acce01c45d271e`. The request remains unsent; no agency was contacted.
- Latest branch head after this update: `5f8da8b89592c092f39599be60acce01c45d271e`. No merge to `main`.


### PBS map-price route and PMU district KMZ lead (31 December 2026)
- Verified PBS official GIS/data-dissemination pages describe administrative/mauza GIS sources and list private soft-copy map rates: Mouza/Deh PKR 900; Tehsil/Taluka revenue-estate map PKR 4,500; Urban Area Master Map PKR 3,600. These are map-product prices only; no vector dataset format or commercial reuse rights are implied. Sources: https://www.pbs.gov.pk/gis/ and https://www.pbs.gov.pk/data-dissemination/
- PMU-LGCDD Gujranwala page links a district KMZ at https://pmu-lgcdd.gop.pk/Land_Use_Plan/LUP_KML/District_Gujranwala.kmz . Attempted retrieval failed in the execution environment; file contents/geometry/date/CRS/legal status are not yet inspected. Treat only as an acquisition lead, not as verified city geometry.
- The linked District Land Use Plan PDF viewer displayed a password prompt during inspection; no extraction attempted.
- Updated map source register commit: `570888e7bf383a6224f95a5dde4a299630780ebf`.
- Expanded official GIS request to ask PBS whether its Gujranwala map products are available as native georeferenced vector data, with CRS, vintage, accuracy, schema and commercial-game reuse conditions. Commit: `bff8fe7f58bab7b46f9176f604711a4cb8c7c395`.
- No purchase or agency contact made. Prefer free/open vector exports first; no spending without founder approval.
- Latest branch head: `bff8fe7f58bab7b46f9176f604711a4cb8c7c395`. No merge to `main`.


### Zero-budget GIS research continuation — PakGeoJSON free boundary lead (1 January 2027)
- Reconfirmed repository head before work: `3ece96cb28e113d6b56366d6a25d550a0065509f` on `develop-gujranwala-city`; repository remains public and default branch remains `main`. No merge to `main`.
- Found PakGeoJSON, an independent project offering downloadable Pakistan administrative GeoJSON down to Union Council level under CC BY 4.0. Its About page states its data derive from Pakistan Census geography and related public datasets, and explicitly says it is not affiliated with PBS/Government. Public map reports 5,884 UCs nationwide. This is a promising no-cost reference geometry source, not an authoritative PLGA 2025 Town Corporation map.
- The Gujranwala UC GeoJSON has not yet been downloaded, inspected, hashed or validated. Its vintage/source lineage and compatibility with the Gazette's 2025 Khiali/Aroop/Peoples Town UCs remain unknown. Do not use it as legal boundary geometry or launch full-city extraction until these checks and crosswalks are completed.
- PBS Data Dissemination page distinguishes free standard non-confidential maps published for general download from specifically classified assets that include block maps/shapefiles/geo-coordinates; customized map products may also be chargeable. Therefore no free PBS vector entitlement is assumed. Free PBS publications/portal remain research references.
- Updated `docs/GUJRANWALA_MAP_SOURCES.md` with the PakGeoJSON lead, CC BY 4.0 attribution requirement, validation gates and PBS access caveat. Source-register commit: `b5ff21811f7e80e47b4eba926f8179711749895d`.
- Zero-budget policy: no paid map products, subscriptions, APIs or external assets; no purchase or external contact made. Next step is to obtain and inspect the free UC GeoJSON, isolate Gujranwala candidates, compare names/counts to the 2025 Gazette and preserve its source licence/attribution.
- No full-city polygon, full-city OSM extract, Godot runtime test or Android device test is complete. Existing 0.02-degree OSM bbox and 34 chunks remain prototype-only.


### Gujranwala-specific free GeoJSON candidate pages (1 January 2027)
- Follow-up search located PakGeoJSON pages for **Gujranwala City Tehsil** (https://pakgeojson.online/tehsils/gujranwala-city-tehsil) and **Gujranwala District** (https://pakgeojson.online/districts/gujranwala-district). Provider describes downloadable GeoJSON down to UC level and CC BY 4.0 licensing; it is independent, not PBS/Government.
- These are distinct administrative records and may help identify the city-tehsil/UC hierarchy, but neither page establishes current PLGA 2025 Town Corporation boundaries or the complete playable city extent.
- Actual GeoJSON download endpoint and feature geometry remain inaccessible/uninspected in this retrieval pass. No file/hash/CRS/topology/feature count is available. Do not treat the page URL as acquired geometry or expand the full-city OSM build.
- OCHA legacy Pakistan UC archive is explicitly listed as “No License Provided” on its CKAN record; exclude from commercial game data pending explicit licence clarification.
- Updated `docs/GUJRANWALA_MAP_SOURCES.md` with exact Gujranwala page URLs, separation rules and next validation checks. Commit: `7d1487bc399f6bcd15e4b795e1a86d4ea576f23d`.
- Zero-budget policy unchanged: no payments, subscriptions, paid APIs, or external contact. No purchase or contact made. No Godot/Android runtime test; existing 34 chunks remain prototype-only.


### Free geometry source review — pak-geodata and OCHA COD-AB (1 January 2027)
- Confirmed working branch head before this update: `cb181568d8a16827fd0d72c149078b8ad1a395c5`; branch remains `develop-gujranwala-city`. No changes to `main`.
- Reviewed `sohaibbinmohsin/pak-geodata`: Gujranwala has 156 area/place records, but the inspected JSON contains only point coordinates and metadata, no polygons. Keep it as a place-name/centroid reference candidate only; do not use it to define the city boundary.
- The repository's `LICENSE-DATA` specifies ODbL 1.0 for OSM-derived data and CC BY 4.0 for NGA/GeoNames/OCHA-derived gazetteer records. Preserve per-record upstream source provenance if later used; code MIT and dataset licences are distinct.
- Identified Pakistan COD-AB as a potentially useful tehsil-polygon source: ADM0–ADM3, 577 tehsils, geometry created 2 September 2022 and reviewed 27 September 2024. `pkmapr` 1.4.0 embeds tehsil MULTIPOLYGON GeoPackages from OCHA/HDX. The package code is GPL-3, which does not automatically establish the embedded boundary-data licence.
- Licence is unresolved for exact resource: the RIMES CKAN record says “No License Provided”; another secondary registry reports CC BY-IGO. No commercial ingestion until the exact HDX resource's licence and attribution conditions are verified.
- No COD-AB file was downloaded/inspected. No Gujranwala City Tehsil polygon, 2025 Town Corporation geometry, or full-city boundary is yet acquired. Do not expand the tiny OSM prototype bbox or label any tehsil geometry as current PLGA 2025 municipal limits.
- Next: verify COD-AB exact resource terms and obtain its actual tehsil GeoPackage/GeoJSON through a legitimate free route; inspect the Gujranwala district's tehsil names, geometry validity, CRS, bounds and area, then compare only as a historical reference against the Gazette. Continue searching for current 2025 estate/Town Corporation geometry separately.
- No spending, external contacts, main merge, Godot runtime test or Android test occurred.


### geoBoundaries ADM3 candidate identified (1 January 2027)
- Identified geoBoundaries gbOpen Pakistan ADM3 as a second tehsil-polygon candidate, separate from OCHA COD-AB. Public catalogues describe 554 features and circa-2017 data; source vintage and exact PAK ADM3 metadata need verification.
- geoBoundaries gbOpen uses source-specific licences (including ODbL, CC BY and CC BY-SA); exact PAK ADM3 `licenseDetail` / `licenseSource` must be checked before commercial use. No blanket licence assumption.
- No geoBoundaries file downloaded or inspected. It is only a candidate historical tehsil layer, not PLGA 2025 Town Corporation geometry. Continue zero-cost source acquisition and legal/geometry validation before full-city extraction.


### geoBoundaries gb80 and COD-AB licence cross-check (1 January 2027)
- Rechecked the live geoBoundaries documentation: current API snapshot was gb80 (availability check 30 December 2026); Pakistan ADM2 appears in the gb70→gb80 update list, PAK ADM3 does not. geoBoundaries requires source-specific year, source and licence metadata review.
- geoBoundaries GitHub repo confirms the PAK ADM3 GeoJSON and metadata are Git LFS objects; GeoJSON LFS pointer declares 9,172,490 bytes and SHA-256 OID cc18531b0b955d11bfe5875f6cf680a57c86bfde7d96be1ebba716906a529388. Actual object/API metadata could not be retrieved. Third-party catalogue says 554 features, 2017 vintage, ODbL 1.0, but another mirror says licence not recorded. Do not ingest until primary metadata confirms licence and attribution.
- COD-AB UWM catalogue confirms public download resource, 577 ADM3 tehsils and 2022 creation / 2024 review dates. HDX's own licensing guidance confirms CC BY-IGO allows commercial reuse with attribution and change notices; a secondary Pakistan COD-AB register reports CC BY-IGO, but RIMES CKAN mirror still says No License Provided. Treat exact Pakistan resource-level licence as unresolved pending HDX metadata/terms check.
- Attempts to download the UWM-linked HDX GeoJSON ZIP and geoBoundaries API/LFS objects failed in this environment. No actual candidate geometry has been downloaded, hashed or validated.
- Keep both sources as free acquisition leads only. Neither defines the 2026 PLGA three-Town-Corporation union. Do not expand the tiny OSM prototype bbox or begin full-city extraction.
- No payment, external contact, main merge, Godot runtime or Android test.


### COD-AB direct free GeoJSON route and audit automation (1 January 2027)
- Identified EduSpatia's direct public ZIP link for Pakistan ADM3 tehsil GeoJSON. Its data page attributes the source to WFP/OCHA COD-AB v01, valid from 9 September 2022, reviewed 27 September 2024; 577 tehsils, EPSG:4326 and CC BY-IGO. This is a historical tehsil reference, not a current PLGA 2025 Town Corporation boundary or legal city extent. Credit WFP/OCHA and state modifications; source page provides the recommended citation.
- Initial local container download failed; a GitHub Actions runner subsequently acquired the archive and completed the audit successfully (see the result below).
- Added `tools/audit_pakistan_codab.py` (commit `364db55412c0ec82615bd0048d3f0295e04fe81b`) and `.github/workflows/audit-pakistan-codab.yml` (commit `9f89ea903f2805b73117b08e379d651c7fff9887`). The workflow runs on push, manual dispatch or monthly schedule; downloads the source, hashes and CRC-checks it, validates geometry with Shapely, extracts only Gujranwala parent-district tehsil candidates, and uploads source/report/subset as a 30-day artifact. It commits only the labelled four-tehsil district extract and QA metadata; the original full archive remains a 30-day artifact.
- Await workflow result before claiming acquisition success. The candidate remains historical context only; compare its tehsil records against PLGA Gazette and do not use it as the current three-Town-Corporation union or full playable city boundary.
- No full-city OSM extraction, payment, external contact, main merge, Godot runtime test or Android device test.


### COD-AB archive acquired; Gujranwala tehsil geometry validated (1 January 2027)
- Workflow run 53024172268 completed successfully: https://github.com/mrjoker0001/RAVEN-CITY/actions/runs/53024172268 . Original source ZIP SHA-256: `ecbea7cdd6a4775c3f22d6948446c3120c58cd16c03347b403abe691c88263fc` (3,902,350 bytes); ZIP CRC check passed.
- Full Pakistan ADM3 GeoJSON has 577 features (568 Polygon, 9 MultiPolygon), zero empty geometries and zero invalid geometries. Source WGS84 extent: [60.8785974, 23.6946831, 77.8339671, 37.0894239].
- Four Gujranwala-district tehsil features extracted and committed: Gujranwala PK60901 (862.8873 km²), Kamoke PK60902 (675.7257 km²), Nowshera Virkan PK60903 (876.2442 km²), Wazirabad PK60904 (1204.9758 km²). All four passed geometry validity; WGS84 geodesic areas agree with source area_sqkm to rounding precision.
- Permanent branch files: `godot/data/reference/historical/gujranwala_codab_tehsil_context.geojson`, `godot/data/reference/historical/gujranwala_codab_tehsil_context_metadata.json`, and `godot/data/reference/historical/README.md`. README carries WFP/OCHA attribution, CC BY-IGO source note and strict warning that these are historical tehsils, not PLGA 2025 municipal boundaries.
- Latest automated geometry-data commit: `b3cb04ba810934ed5db777ee2a2ecd58f33b41e0`; attribution README commit: `9175c07b5517a335f10acdb18a122b7218c75f9b`.
- Use only as low-detail historical administrative context; no city footprint or municipal boundary has been selected. Do not expand the OSM extraction bbox yet. Continue current PLGA Town Corporation and revenue-estate geometry research.
- No payment, external contact, main merge, Godot runtime test or Android device test.


### COD-AB reference regression test (1 January 2027)
- Added `tests/test_gujranwala_codab_reference.py` and included it in the existing Gujranwala OSM workflow trigger paths. It checks source metadata, four Gujranwala-district tehsil names/P-codes, parent hierarchy, valid Polygon geometries and source-area/geodesic-area agreement.
- Workflow run 53024383586: `Test GIS utilities` step completed successfully after the new test was included. Remaining OSM prototype steps were still running; do not treat this as full-city or device validation.


### OSM prototype workflow completed; PMU district KMZ is raster-only (1 January 2027)
- Checked workflow run 53024383586: https://github.com/mrjoker0001/RAVEN-CITY/actions/runs/53024383586 . Job completed successfully. GIS utilities, Pakistan world manifest, Sentinel-2 catalogue search, KMZ acquisition/inspection, polygon-candidate extraction, OSM GeoJSON build, validation, chunk build and artifact upload all completed successfully; KartaView metadata probe was skipped.
- Downloaded and inspected artifact ID 18354301797 (13,570,839 bytes); local SHA-256 matched artifact digest `e6f551d5f39b0ba397d93bbcda0e0035b883617ac6d2740a42da4bad98c42ddf`.
- Official PMU-LGCDD district KMZ acquired by the workflow: 14,680,684 bytes; SHA-256 `7705430b6cf6a4bd473efd5e5c57b85b873a306b51920589e2e565211f32a0bd`. It contains one KML GroundOverlay only, zero Placemarks and zero vector polygon candidates. The overlay is a 8,998 × 5,998 JPEG titled “Site Development Zone (SDZ) Structure Plan of District Council Gujranwala (2023–2043)”; WGS84 image bounds [73.75730275453627, 31.70636684868564, 74.86342694016736, 32.44743191357937].
- The raster sheet shows historic MC 2013/2019 lines, district/tehsil boundaries, notified areas and proposed planning zones. It is planning context only, not current PLGA 2025 Town Corporation geometry or playable-city extent. KMZ bounds are not a city boundary. Reuse permission is not established; do not ship the image as a game asset pending rights review.
- OSM artifact remains a prototype only: 961 features, 5,526 coordinate pairs, 34 non-empty 1 km UTM43N chunks, selection bbox [74.17, 32.15, 74.19, 32.17]. Structural validation passed; complete ways extend beyond the selector bbox and require clipping/splitting downstream. This is not full Gujranwala.
- Sentinel-2 search produced footprint/inventory metadata only; no raster scenes were downloaded. KartaView metadata probe skipped.
- No current PLGA 2025 vector boundary or full-city playable extent acquired. Continue free/licensed boundary research; do not expand OSM extraction until extent is validated. Zero-payment policy maintained; no external contacts, main merge, Godot runtime test or Android test.
- Latest known branch head before these ledger/source-register updates: `d0d6147117b73b42cc1ece4b3b3379b03addd24d`.


### PakGeoJSON and historic Gujranwala UC source review (1 January 2027)
- Identified PakGeoJSON's Gujranwala City Tehsil page and its May 2026 About/licensing statement. It describes independent census/admin geography, claims downloadable GeoJSON CC BY 4.0 with attribution, and reports 650 tehsils / 5,884 UCs nationally. Direct Gujranwala geometry URL was not exposed/retrieved; no file downloaded or validated.
- The candidate is not proven equivalent to the three PLGA 2025 Town Corporations. Keep it as a potential cross-check only until geometry, source vintage, hierarchy and legal-unit crosswalk are validated.
- Revisited official LG&CD 2015 Gujranwala UC notification (dated 16 Feb 2017). It is a historic list of urban MC and rural District Council UC names, not geometry, and predates PLGA 2025. Use only for historical name cross-check, never as current boundaries.
- No new city polygon acquired; full-city OSM extraction remains blocked. No paid data, external contact, main merge, Godot runtime or Android test.
- Source register updated in commit `b87e3e669bea182ef2b9860479f146542bf82822`.


### PBS GIS and PLGA 2025/2026 authenticated-map route researched (1 January 2027)
- Official PBS GIS page confirms digitized administrative/census layers down to Mauza, Urban Area and Census Block, and says police jurisdiction, UC and ward layers have been digitized on demand for public departments. It does not expose a free public vector download catalogue. PBS's map-product schedule includes priced soft-copy map products; these are excluded under the founder's zero-payment policy.
- Official Punjab Gazette UC Delimitation Rules 2026 (11 February 2026), rules 6(2)-(3), 8 and 12, establish that the Deputy Commissioner supplies authenticated local-government maps/census block codes to the delimitation committee and that preliminary/final UC delimitation is accompanied by maps. Rule 13 describes a fee for copies from the District Election Commissioner, so fee-based acquisition remains excluded.
- LG&CD's official 2026 notifications index lists PLGA 2025 local-government demarcation and UC notifications; its division-wise demarcation map index lists Gujranwala Division. No downloadable Gujranwala vector/authenticated map was exposed in this research pass.
- An unofficial Scribd copy of the March 2026 Gujranwala order surfaced with population totals inconsistent with the corrected Gazette transcription already stored in this project. It is not used to change the canonical PLGA data; official source/corrigendum remains controlling.
- PakGeoJSON's About page confirms independent operator status and its stated CC BY 4.0 GeoJSON licence, but the direct Gujranwala file URL, geometry and vintage remain unavailable for inspection. Keep it as an unacquired candidate only.
- Updated docs/GUJRANWALA_MAP_SOURCES.md with the source trail, legal-map route, zero-cost limitations and next steps. Source-register commit: 5506c2577bf527ebe8764db65bd6857df618a7f0.
- No new geometry acquired; no expansion of the prototype OSM bbox, payment, account creation, external contact, undocumented endpoint probing, Godot runtime test or Android device test.


### Overture Maps open geodata route and bounded comparison workflow added (1 January 2027)
- Identified Overture Maps Foundation's official cloud-native GeoParquet distribution and official Python CLI. It supports free region-of-interest extraction from public S3/Azure storage by WGS84 bbox, without a paid account or API key.
- Overture `building` footprints and `transportation` `segment`/`connector` layers are useful candidate inputs. Official documentation says buildings are ODbL and global ML-derived footprints can have lower precision, especially in the Global South; transportation is ODbL and combines OSM with TomTom and other authoritative sources. Attribution and ODbL database share-alike obligations must be honoured before distribution. Do not treat footprints as survey-accurate; cross-check with OSM and local references.
- Added `tools/acquire_gujranwala_overture_prototype.py`: downloads only the existing 0.02° central-city prototype bbox, audits GeoJSON feature counts, geometry types, empty/invalid geometry, WGS84 bounds, SHA-256 and file sizes, and writes a provenance/licence report.
- Added `.github/workflows/audit-gujranwala-overture.yml`: manual/push-triggered cloud workflow, installs official CLI, downloads building/segment/connector layers for the prototype bbox, and uploads a 30-day artifact without committing source data.
- Initial workflow run: https://github.com/mrjoker0001/RAVEN-CITY/actions/runs/53026210264 . At time of this ledger entry its status was queued; inspect completion and artifact before recording a successful acquisition or comparing feature coverage.
- Researched PBS Pakistan Spatial Insights (Census 2023 visualization gateway) and PBS GIS/data dissemination. No free vector export established; PBS policy identifies block maps/shapefiles/geo-coordinates as classified assets and publishes charges for requested map products, so no paid route is used.
- Rechecked official LG&CD 2026 demarcation and division-map indices. Gujranwala is listed, but no current PLGA 2025 boundary vector surfaced. Official 2022 Gujranwala demarcation PDF states authenticated urban/rural maps were enclosed, but this is historic 2022 evidence only.
- Updated `docs/GUJRANWALA_MAP_SOURCES.md` with source details, licence caveats, QA workflow and official-source limitations. Source-register commit: e8674a1fb510e7c7da0fbc8d864ee4ec0a1bb8f5.
- City extent remains unresolved. Keep the OSM prototype bbox unchanged; do not claim full-city map coverage or use Overture sample as city boundary. No payments, external contact, main merge, Godot runtime test or Android device test.


### Overture sample acquired and first-pass source QA completed (1 January 2027)
- Workflow run 53026210264 succeeded and uploaded artifact 18354317710 (1,140,846 bytes compressed; ZIP SHA-256 `1924987ece923f85ed5d1319888e414cd2f004c0a664c6a0f9723d5b65b946a2`). Exact query bbox remained the 0.02° central-city prototype rectangle [74.17,32.15,74.19,32.17], not a city boundary.
- Overture output: 13,508 building polygons (0 empty/invalid), 1,985 transportation LineStrings (0 empty/invalid), 1,447 connector points (0 empty/invalid). Per-layer file sizes/hashes and WGS84 bounds are in the source register.
- Building source provenance: 12,683 Google Open Buildings records, 803 Microsoft ML Buildings records, 22 OSM records; all returned source licence labels were ODbL-1.0. Google confidence scores: min 0.65, median 0.7245, mean 0.7322, max 0.9575; 4,264 below 0.70. These scores are not a measure of positional accuracy.
- 126 building centroids lie outside the query bbox and transport segment aggregate bounds extend far beyond it. The returned features are bbox-intersecting candidates, not clipped geometry. Explicit polygon clipping/splitting is required before chunking.
- Downloaded and inspected matching OSM prototype artifact: 961 total features (830 LineStrings, 91 Points, 40 MultiPolygons), 796 highway-tagged and 43 building-tagged. Overture provides substantially denser candidate footprints, but most are ML-derived and Overture warns that building precision is lower in the Global South. Do not substitute these directly for validated city buildings; cross-check and visually QA.
- Structural geometry checks passed; no field verification, imagery overlay, runtime import or Android test occurred. Data remains only in a temporary Actions artifact, not committed into game assets.
- Source register records the result in commit 6437abf730ddebe25c79d457dd22048b5a7bd927, with a subsequent correction to the uncompressed artifact size in commit 6cad7f5836533baa0defd8889f9597f14fdfa75d.
- Enhanced audit script to report source dataset/licence counts and confidence stats. Follow-up run status must be checked before considering the revised script validated.


### Overture locality boundary candidate probe added (1 January 2027)
- Overture's ODbL `divisions` theme contains `division` points and `division_area` Polygon/MultiPolygon areas for official/unofficial places, including localities and neighborhoods. Its lower-level locality/neighborhood coverage is documented as spotty; it is not a substitute for PLGA 2025 Town Corporation legal geometry.
- Expanded the Overture prototype acquisition script to request `division` and `division_area` as well as building/segment/connector, and to report names, subtypes, administrative level, parent division and source provenance for returned boundary candidates.
- Only the existing tiny prototype bbox is queried; no full-city or district-wide extraction. Run 53026520159 (expanded types) was in progress and run 53026532037 (metadata enhancement) was queued at the time of this ledger entry. Await artifact inspection before recording boundary discovery.
- Source register updated with Overture divisions documentation and strict limitations in commit fe3ea155aa57dee906cbbb927cd59b94708e26a4.


### Overture division-area probe audit bug fixed (1 January 2027)
- The expanded runs 53026520159 and 53026532037 failed during report construction because the candidate-name list was not initialized. The earlier basic three-layer Overture acquisition run 53026210264 succeeded and its data/QA results remain valid.
- Fixed initialization in `tools/acquire_gujranwala_overture_prototype.py`, commit `3e129a02c4ab7e25a6a4b98d6de25d8e75e9d9b3`. The Overture division-area candidate search is not yet validated; await a fresh successful workflow run and artifact inspection.
- Source register records the failure and fix in commit `ecbd1ab5787d1ba953c9fbe193cd8700778ff54b`.


### Overture tehsil candidate polygons and ECP map provenance lead found (1 January 2027)
- Corrected five-layer Overture workflow run 53026628064 succeeded; artifact 18354667661 (9,427,827 bytes compressed, SHA-256 `7de8baa26feac359bff686f3ff4d05046c5d72e3dbfccf9313a35fa22a988c57`). Structural QA passed, but this is a regional-reference discovery only.
- Overture division_area returned valid OSM-sourced polygons for Gujranwala City Tehsil (147.000 km²; bounds [74.1266029,32.0298111,74.2812075,32.2445605]), Gujranwala Saddar Tehsil (750.523 km²; [73.9586347,31.9732575,74.4304654,32.3264047]), Nowshera Virkan Tehsil (877.324 km²) and Kamoke Tehsil (691.130 km²). Wazirabad was outside the tiny prototype bbox and is absent from this subset. These are tehsil candidates, not current PLGA 2025 Town Corporation polygons or the playable city extent.
- OSM relation 16108369 for Gujranwala City Tehsil explicitly cites an official ECP-hosted image, `https://ecp.gov.pk/storage/files/3/Gujranwala%20MC.jpg`. The image is labelled Gujranwala M.C 164, includes PBS emblem, red outer boundary, charge areas, roads/rail/canal/nala and handwritten constituency notes. Its date, CRS, legal status and reuse licence are not established. Keep as visual/historical reference only; do not redistribute or digitize into game assets until rights/vintage are resolved.
- This is a stronger provenance lead, not proof of current legal boundary. Cross-check the OSM tehsil polygons against 2026 PLGA Gazette/corrigenda and authenticated maps. Preserve historical OSM geometry and current Town Corporation geometry as separate layers.
- Added regional admin-only Overture acquisition script/workflow for padded research envelope [73.60,31.70,74.65,32.65] to retrieve the remaining tehsil candidate polygons and inspect the district-wide administrative hierarchy. Workflow/artifact status pending.
- Source register updated in commit 750f7c15fe7cce5c4a86a6e9d17f3585e5d6cbcb.


### Regional Overture tehsil/admin candidate workflow passed (1 January 2027)
- Run 53026873804 succeeded and uploaded artifact 18354542976 (2,389,509 bytes compressed; ZIP SHA-256 `d1cc0d83c16b708b24837fee778aec3389e4f82de67655f9ff4ad1db85fafb05`).
- The regional research envelope [73.60,31.70,74.65,32.65] returned 3,161 division points and 248 division_area polygons; Pakistan subset: 3,129 points and 211 areas. All Pakistan geometries passed validity checks.
- Four tehsil/locality polygons were identified: Gujranwala City 147.097 km², Gujranwala Saddar 751.011 km², Nowshera Virkan 877.822 km², Kamoke 691.615 km². Their OSM relation IDs, update dates and bounds are recorded in the source register. Wazirabad appears only as a separate locality polygon, not a Gujranwala District tehsil candidate in this current subset.
- Official Gujranwala District geography page lists City, Sadar, Kamoke and Nowshera Virkan as four tehsils, with Cantonment separately, corroborating the administrative names/hierarchy but not independently authenticating the geometry.
- The large subset remains in a temporary Actions artifact, not committed to game data. These are ODbL tehsil/locality reference polygons, not current PLGA 2025 Town Corporation geometry or the playable city extent. No full-city OSM extraction, Android test or Godot import has begun.
- Source register updated in commit bded911f8876e4e4da4ba441ccafc734a3ce2393.


### Wazirabad district split reconciled against historical COD-AB vintage (1 January 2027)
- COD-AB v01 is valid from 9 September 2022 and predates the Government of Punjab's Wazirabad district conversion effective 14 October 2022. Official FBR notice reproduces the effective date; Lahore High Court later restored/sustained the district-creation notification after the caretaker suspension, and the 2024 Gujrat Division notification retained Wazirabad as a district.
- This explains why the historical COD-AB Gujranwala parent extract includes Wazirabad, while the Overture 2026 tehsil candidates and District Gujranwala geography page list City, Sadar, Kamoke and Nowshera Virkan.
- Caveat: LG&CD's current District Gujranwala directory still lists a Tehsil Council Wazirabad under Gujranwala, conflicting with later district creation/legal/division records. Treat this directory as potentially stale; require current authenticated Board of Revenue/DC boundary maps before final administrative extent selection.
- Source register updated in commit acf72a16555456566d27f8b94fc82d5dc834192d. No geometry was changed or promoted to current legal boundary.


### Overture tehsil topology and vintage area comparison completed (1 January 2027)
- Local geometry QA of the regional Overture subset found City Gujranwala and Sadar Gujranwala tehsil polygons are valid and touch with zero overlap area; City does not intersect the Kamoke or Nowshera Virkan candidates.
- Overture City+Sadar combined area is 898.108 km² versus historical COD-AB Gujranwala 862.887 km² (+4.08%). Overture Kamoke is 691.615 km² vs COD-AB 675.726 (+2.35%); Overture Nowshera Virkan 877.822 vs 876.244 (+0.18%). These are only area comparisons across different vintages/sources, not proof of geometry correspondence or legal status.
- Source register updated in commit 19029f27e51a82e574df7bf72ee43bf4e9ca9673. Keep both sources separate; no city boundary has been promoted and no full-city extraction started.


### PLGA 2025 authenticated-map acquisition route clarified (1 January 2027)
- Verified the official LG&CD-hosted Punjab Gazette scan of the Punjab Local Government (Delimitation of Union Councils) Rules 2026: https://lgcd.punjab.gov.pk/system/files/UC_Rules_2026_compressed.pdf . Rule 6(3) requires the DC to provide local-area notifications, census-block codes and authenticated local-government maps to the delimitation committee; Rule 8 requires preliminary Form-I maps and public inspection; Rule 12 requires final Form-IV delimitation with maps and a copy to the Provincial Election Commissioner.
- Zero-payment constraint retained: Rule 13 sets Rs 10/page for copies from the District Election Commissioner and Rule 9(3) sets Rs 2,000 for a preliminary map copy to an objector. No paid copy will be obtained. Search for free public inspection/publication or openly licensed data only.
- LG&CD official indexes list Gujranwala under PLGA 2025 demarcation and Gujranwala Division under division-wise maps, but no current downloadable Gujranwala Town Corporation vector/map was exposed in this research pass. The older LG&CD 2019/2022 maps remain historical context, not current geometry.
- A National Assembly Secretariat reply records the ECP schedule dated 15 April 2026 and final UC list publication date 10 August 2026; the Rules require final Form-IV lists with maps. Searchable public Gujranwala final Form-IV map sheets have not yet been found.
- Lahore High Court's 4 December 2026 UC-delimitation judgment dismissed four petitions involving Gujranwala and Sialkot. Reported issues concern UC-level allocation of revenue estates/census blocks, not proof of Town Corporation outer-boundary geometry.
- No new geometry acquired; `godot/data/gujranwala_plga_2025_demarcation.json` remains geometry-free. Do not expand OSM extraction or promote Overture tehsil polygons to a city boundary. Next: locate free public Form-IV/maps and crosswalk UC/census-block evidence to the 66 PLGA revenue estates. No payment, external contact, main merge, Godot runtime or Android test.


### PULSE Mauza download interface and Overture estate-coverage check (1 January 2027)
- New public-interface lead: PULSE's Mauza QC page https://d2d.pulse.gop.pk/map-qc.html is indexed with Division/District/Tehsil selectors, a Mauza Download Options section, GET SHP / GET DATA controls, and a "Satellite Gujranwala" option. This suggests a possible official-facing Mauza data export path, but the page could not be opened through the research browser in this pass. No download was attempted, no undocumented service/API endpoint was probed, and no data licence/reuse permission or access conditions were verified.
- PULSE's main public GIS portal https://lis.pulse.gop.pk/ offers a public-user mode but expressly says its displayed property lines are indicative only and not for legal-boundary use. Do not treat a PULSE parcel/property layer as PLGA 2025 Town Corporation or authenticated revenue-estate geometry. Distinguish mauza outline data from parcel lines and survey-status/QC layers.
- Official PBS GIS page https://www.pbs.gov.pk/gis/ says PBS digitized administrative/census layers down to Mauza and census blocks using revenue/local-government maps; it does not itself provide a verified free public vector download/licence for those source layers.
- Re-inspected regional Overture admin artifact 18354542976 (ZIP SHA-256 `d1cc0d83c16b708b24837fee778aec3389e4f82de67655f9ff4ad1db85fafb05`). Its Pakistan subset contains 3,129 division point records and 211 division_area polygons: 2 regions, 5 counties, 53 localities, 109 neighborhoods, 18 microhoods, 22 macrohoods and 2 country features. The polygon subset provides the four tehsil candidates and scattered locality/neighborhood outlines, not a complete boundary set for the 66 PLGA 2025 Gujranwala revenue estates. Point labels may help locate settlements but are not estate polygons.
- Result: Overture remains useful as a provisional context/cross-check layer; it cannot supply the missing legal Town Corporation union. PULSE Mauza export is now the most promising no-cost official-facing lead, but remains unverified for access, licence and geometry semantics. Do not promote any PULSE/Overture layer to current legal boundary without validation.
- Next: inspect only the normal public-facing PULSE download workflow (no reverse-engineered endpoints), establish whether Gujranwala Mauza boundary files can be obtained freely and what reuse terms apply, then compare geometry/name coverage against the 66 Gazette estate entries. No payment, login/account creation, external contact, undocumented endpoint probing, main merge, Godot runtime test or Android device test.


### PULSE public-interface review and Overture estate-name cross-check (1 January 2027)
- Search-indexed public PULSE Mauza QC page https://d2d.pulse.gop.pk/map-qc.html exposes Division/District/Tehsil selectors, Mauza Download Options, filter statuses (including Survey Completed/QC Done/Ready for Public Display), imagery basemap choices and buttons labelled GET SHP / GET DATA (Ownership Not Attached / Revisit Logs / Accepted Logs). This is a survey/parcel QC workflow; the indexed interface does not establish that GET SHP is an unrestricted revenue-estate boundary download. The browser could not open the live QC page or PULSE GIS portal directly in this pass, so no button interaction/download was possible. No login, account, hidden endpoint or reverse-engineering was attempted.
- Public PULSE GIS portal search view https://lis.pulse.gop.pk/ lists Division/District/Tehsil/Mauza selectors and public-user access, but its own disclaimer says displayed property lines are indicative and not to be used as legal boundaries. PULSE social posts describe digitized mauza maps for viewing, not an open commercial reuse licence. Keep parcel/property geometry separate from revenue-estate/mauza outline geometry; reuse rights remain unverified.
- Inspected regional Overture division point candidates against the 66 PLGA 2025 revenue-estate names in `godot/data/gujranwala_plga_2025_demarcation.json`. Exact normalized English-name matches in the Overture point layer: Lohianwala and Ratta Bajwa (2/66). Close spelling/name candidates include Mandiala Warriach (near-exact spelling variant), Wadianwala/Wanianwala and Sehnsra Goraya/Sensara Goraya. These are OSM place-name points, not estate polygons or legal identifiers; fuzzy matches are unverified and must not be treated as confirmed estate equivalence. The Overture area layer does not provide a complete set of estate polygons.
- Result: no new boundary geometry or licence evidence acquired. PULSE remains an inaccessible/undocumented public-interface lead rather than a data source ready for ingestion. Overture point names provide sparse location clues only. Do not expand full-city OSM extraction or build a legal/playable boundary from these matches.
- Next: await/locate a freely viewable official Form-IV map or authenticated mauza/estate geometry with explicit reuse rights; otherwise continue with non-boundary context research and keep the playable extent blocked. No payment, external contact, login, endpoint probing, main merge, Godot runtime or Android device test.


### PakGeoJSON CC BY 4.0 candidate and PLGA notification-sequence clarification (1 January 2027)
- Verified PakGeoJSON's own About and Union Councils pages. The independent project says it offers downloadable GeoJSON down to Union Councils, licenses its downloads CC BY 4.0, and derives administrative boundaries from Pakistan Census geography and related public datasets; it is not affiliated with PBS/Government. It reports 5,884 UCs nationally. A Gujranwala City Tehsil page is indexed. This is a promising zero-cost candidate layer, but its actual GeoJSON was not acquired or inspected; exact lineage, vintage, feature coverage, CRS and whether it represents 2026 ECP/PLGA boundaries remain unverified. Do not treat it as official current legal geometry. Inspect the normal public download, metadata and geometries before ingestion; preserve it as a vintage-labelled reference and attribute PakGeoJSON if reused.
- Re-opened the mirrored 4 March Gazette plus 25 March corrigendum. The corrigendum heading explicitly says it is “TO BE SUBSTITUTED BEARING NOTIFICATION OF EVEN NUMBER DATED 14.03.2026”. The actual 14 March replacement notification remains unfound. The 25 March corrections adjust selected revenue-estate populations and three Town Corporation totals, but this does not resolve whether the 2 March estate-allocation wording was replaced or otherwise changed in the missing 14 March instrument. Therefore the 66-estate transcription is a provisional source transcription pending retrieval/authentication of the operative 14 March order and official copy; keep the data JSON status provisional. No boundary geometry is present in the Gazette text.
- The 2026 Delimitation Rules Form-IV template confirms that each UC record includes electoral-area/revenue-estate extent, census-block codes and population, with final lists accompanied by maps under Rule 12. No public Gujranwala final Form-IV/map sheets were located in this pass.
- No geometry acquired, no paid copies, external contact, account creation, undocumented endpoint probing, main merge, Godot runtime test or Android test. Continue only through free public/open-licensed sources; keep full-city extraction blocked until the geographic extent is accepted.


### Historical ADM3 tehsil cross-check and upstream data licence hold (1 January 2027)
- Inspected `fatahjamro/pakistan-map-explorer` README, MIT LICENSE and `data/tehsils.geojson` via the normal GitHub file interface. README claims 554 tehsils; actual file parses to 556 features. It names PBS Census 2023, geoBoundaries and HDX as sources. The MIT repository licence does not independently license upstream geospatial data.
- Parsed Gujranwala-related features in memory only: `GUJRANWALA` 799.72 sq km, `GUJRANWALA CITY` 80.93 sq km, `KAMOKE` 691.30 sq km, `NOWSHERA VIRKHAN` 895.26 sq km, and `WAZIRABAD` 1,234.77 sq km. These are ADM3 records with `valid_on=2022-09-09`. Four names broadly cross-check City/Sadar/Kamoke/Nowshera Virkan tehsil structure, but the generic `GUJRANWALA` label is not explicit proof of Sadar. Wazirabad remains assigned to parent Gujranwala (`adm2_name=Gujranwala`, p-code `PK609`), showing a stale hierarchy after Wazirabad's district separation. `GUJRANWALA CITY` is a tehsil polygon, not the PLGA 2025 Town Corporation/city polygon.
- Data quality: actual feature count differs from README; duplicated/inconsistent `pop_density` values and parent metadata require validation. Do not use its population/density fields as official statistics or its geometry as current city extent.
- Licensing: COD-AB is described as WFP SDI/OCHA with 2022 validity and 2024 review, but the CKAN catalogue shows “No License Provided”. geoBoundaries says each boundary's metadata/source terms control; gbOpen can carry CC BY 4.0 or ODbL terms. The repo's MIT licence is not sufficient proof for underlying geometry. No geometry copied into RAVEN CITY; hold this candidate until the exact upstream layer and licence are verified for commercial reuse.
- No current boundary or city geometry acquired; full-city OSM/building extraction remains blocked. No payment, external contact, account creation, main merge, Godot runtime or Android test.


### No separate 14 March Gujranwala order or final Form-IV map surfaced (1 January 2027)
- Ran follow-up exact-identifier searches for the Gujranwala SOR number with 14 March 2026, the corrigendum's exact substitution wording, and official LG&CD/ECP domains. No separate 14 March Gujranwala instrument or public final Form-IV/map sheet was found; results resolve to the 4 March Gazette and March corrigendum or unrelated districts. This is a search limitation, not proof that the documents do not exist.
- Do not infer the missing instrument's wording/effect from the corrigendum heading alone. Keep the Gazette transcription provisional pending authenticated operative order and maps.
- No geometry or licence evidence acquired; no paid access, external contact, main merge, runtime or Android test.


### geoBoundaries PAK ADM3 exact metadata access remains blocked (1 January 2027)
- Confirmed the current geoBoundaries catalogue snapshot is gb90 and that the PAK gbOpen index exposes ADM0–ADM3 folders. gbOpen supports commercial mapping, but source-specific CC BY 4.0/ODbL terms and attribution must be checked per boundary.
- Tried the exact PAK ADM3 current API JSON. Browser access failed. The public GitHub mirror has the ADM3 directory, but its metadata JSON and geometry assets are Git LFS objects; the standard file fetch returned only an LFS pointer, not the 897-byte metadata object itself. Exact Pakistan boundaryLicense, source, reference year and licence details therefore remain unverified.
- Decision: do not ingest or approve the layer based on generic gbOpen terms or the mirror repository's software licence. It is a research-only ADM3 candidate, not a PLGA 2025 city boundary. No geometry copied, payment, full-city extraction or Android test.
- Next: obtain a readable exact metadata record through a normal public source, otherwise continue with PakGeoJSON's normal public download and free official Form-IV/map evidence.


### Separate official 2026 UC notification identified; Form-IV maps still missing (1 January 2027)
- The official LG&CD 2026 Notifications index separately lists `Notification - UCs in Local Governments under PLGA 2025` and `Notification - Demarcations under PLGA 2025`. Track the UC notification as a separate official record; indexed search did not expose its Gujranwala attachment or Form-IV maps.
- Punjab UC Delimitation Rules 2026 require final Form-IV lists with maps; Form-IV records UC number, electoral/revenue-estate extent, census-block codes and population. Do not infer UC geometry from Town Corporation revenue-estate lists or a count-only notification.
- PakGeoJSON's own About page states downloadable GeoJSON is CC BY 4.0 and the project is independent of PBS/Government; it says its data derives from Pakistan Census geography and related public datasets (last updated May 2026). The actual Gujranwala GeoJSON file/download could not be accessed; source lineage, vintage, CRS, geometry validity and 2026 ECP alignment remain unverified. Candidate reference only, not accepted city geometry.
- Recent reporting confirms 2026 delimitation completion and a 4 Dec 2026 LHC judgment involving Gujranwala/Sialkot UC disputes, but neither supplies Form-IV map sheets. No new geometry or official map acquired. Full-city extraction remains blocked; no payment, external contact, login, endpoint probing, main merge, runtime or Android test.
- Next: locate the official UC notification attachment and Gujranwala final Form-IV/map sheets; separately acquire and validate PakGeoJSON via its normal public download UI.


### Open Admin Data national hierarchy candidate — centroid only, not map geometry (1 January 2027)
- Reviewed `open-admin-data/pakistan-administrative-divisions` README-style `docs/llms.txt`, `data/all-flat.csv` and `LICENSE`. It claims 7 provinces, 160 districts and 577 tehsils; last updated 8 September 2026. Data licence is CC BY 4.0 and permits commercial reuse with attribution, licence link and change indication; build code is MIT.
- The flat file provides administrative IDs/names/parent IDs and representative lat/lon points. Gujranwala district appears as `PK609`, parent Punjab `PK6`, centroid 32.188, 74.054, with four child tehsils. These are point locators, not polygons; no UC/Town Corporation/mauza/road/building geometry is provided. Candidate only for a later attributed national place index, not for city extent or connected world boundaries.
- Official LG&CD index still lists separate 2026 UC and demarcation notifications, but no Gujranwala attachment or final Form-IV maps were surfaced. PakGeoJSON states CC BY 4.0 but its actual downloadable file remains inaccessible for provenance/geometry validation.
- No boundary geometry acquired; no game data ingested. Full-city extraction remains blocked. No payment, external contact, login, endpoint probing, main merge, Godot runtime or Android test.
- Next: locate official UC notification attachment/Form-IV maps and inspect PakGeoJSON via its normal public download UI; retain Open Admin Data as centroid-only candidate.


### Gujranwala delimitation judgment research leads (1 January 2027)
- Read accessible full-text transcription of `Khuram Shehzad v. Delimitation Authority/Regional Election Commissioner, Gujranwala Region`, 2026 LHC 9353 (W.P.53147/2026 with connected W.Ps.53150, 54066, 55127). Hearing 26 Nov 2026; signed 2 Dec 2026. Official PDF link surfaced as `https://sys.lhc.gov.pk/appjudgments/2026LHC9353.pdf` but host inaccessible in this pass; verify exact text against official PDF before relying on it.
- Urban Gujranwala: Objection Petitions 11, 12 and 47 involved census-block redistribution among UCs 6–10; common order dated 21 July 2026 dismissed them. No census-block codes listed in accessible text.
- Rural Noshehra Virkan: UC7 (Mari Bhindran) dispute includes named village transfer proposals and a directed adjustment placing Village Cheleke in UC7 instead of UC12. Judgment's population figures: UC1 17,449; UC2 17,913→18,836; UC3 18,178→17,255; UC5 18,492; UC7 18,069→18,827; tehsil total 508,881 over 29 UCs, avg approx 17,548. These are rural context only, not city geometry.
- Judgment reinforces collective statutory delimitation criteria; don't infer boundary from proximity alone. Punjab 2026 Rule 12 requires final Form-IV with maps. LG&CD index still doesn't expose attachment URL; no final map located.
- No geometry acquired/imported; no payment, contact, login, endpoint probing, main merge, runtime or Android test.
- Next: obtain official LHC PDF and final Form-IV/map set; keep Noshehra Virkan rural validation separate from city mapping.


### LHC judgment date verified; urban and rural UC disputes kept separate (1 January 2027)
- Re-opened the full readable transcription of *Khuram Shehzad v. Delimitation Authority/Regional Election Commissioner, Gujranwala Region* (W.P. 53147/2026 with connected W.Ps. 53150, 54066 and 55127), reported as 2026 LHC 9353. It states the hearing/announcement was 26 November 2026 and the judgment was signed 2 December 2026. Correct earlier loose references to a 4 December decision: 4 December is not the judgment date shown in the text.
- The urban Gujranwala petition concerned proposed redistribution of census block codes among UCs 6, 7, 8, 9 and 10; Objection Petitions 11, 12 and 47 were heard 6 July and dismissed by a common order dated 21 July 2026. The accessible judgment text does not disclose the individual census-block codes or supply maps.
- The separate rural matter is W.P. 55127/2026, concerning UC 7 (Mari Bhindran), Tehsil Noshehra Virkan. The Delimitation Authority's consolidated order dated 23 July 2026 partially accepted connected objections and directed Village Cheleke to move from UC 12 to UC 7. The judgment reproduces selected preliminary/final population values and a 29-UC tehsil total; these remain rural validation context only and must not be merged into urban Gujranwala city geometry.
- The legal transcription links the official LHC PDF at https://sys.lhc.gov.pk/appjudgments/2026LHC9353.pdf, but the PDF host returned an access error in this pass. Use the transcription as a research aid and verify against the official signed PDF if/when it becomes accessible. Rule 12 of the Punjab UC Delimitation Rules 2026 still requires final Form-IV lists with maps; this judgment is not a substitute.
- No Form-IV map, census-block geometry, city boundary or new geospatial data was acquired. No game data changed. No payment, external contact, login, undocumented endpoint probing, main merge, Godot runtime or Android test.
- Next: keep pursuing the separate official LG&CD UC notification attachment and Gujranwala final Form-IV/map sheets; retain the urban/rural distinction and do not derive geometry from this judgment.


### Gujranwala housing-society inventory and spatial layer scope (1 January 2027)
- Founder requested Master City, Citi Housing and all other Gujranwala housing societies be represented in the game. Start a dedicated housing-society POI/area inventory; do not wait for final municipal boundary to identify candidates, but do not assume any candidate lies inside the final playable municipal polygon.
- GDA official housing schemes overview currently reports 60 approved private housing schemes and 191 illegal schemes; it lists GDA Model Town at 208 acres. Treat these as GDA's published counts, not as a complete verified on-ground inventory or city-only count: GDA coverage is District Gujranwala and includes Wazirabad-side schemes as well.
- Official GDA approved private scheme pages identify, among others: WAPDA Town/GEHF Town (Mouza Lohianwala, Nurpur Canal Bank Road); Bilal Garden (Mouza Khiali Shah Pur, opposite WAPDA Town/Western Bypass); Green Valley Phase-I (Mouza Jagna, Sialkot Bypass Chowk); Jinnah City (Mouza Jangna, Jinnah Road/Sialkot Bypass); University Town (Qayyampur & Garjakh, near Alipur Chowk/Bypass); Punjab Garden (Vaniawala, Sialkot Road); Sharjah City (Butteranwali, Sialkot Road); Garden Town Phase-II (Aroop, Sialkot Bypass); GEHF Town (Lohianwala, Nurpur Canal Bank Road); Garden Town Phase-III (Lohianwala & Aroop, Sialkot Bypass); Al-Rasheed Garden (Wazirabad Road, Sodhra); Master City (Kotli Mughlan & Muslim Chak, Upper Chenab Canal/link Sialkot Bypass); Johar City (Butteranwali, Sangowali & Kotli Adho, Sialkot Road); Royal Palm City modification/extension (Adho Rai, Attawa, Musa Pur, Mehlowal & Loriki, GT Road); Citi Housing Phase-II (Adho Rai & Attawa, GT Road); Al-Falah City (Kot Khaliq/Mandiala Meer Shikaran Road); Green Valley-IV (Butteranwali, Sialkot Road); Mahfooz Garden (Dhonkal & Viroki, Wazirabad); Harram City (Gondlanwala, Alipur Road). GDA page also lists further entries beyond those visible in this research pass; do not present this partial extraction as the entire 60.
- Official GDA notice dated 30 October 2024 lists Citi Housing Phase-I/Extension-I/Extension-II and illegal extension, Master City and illegal extension, G. Magnolia Park Phase-I, Harram City, Prime City and illegal extension, and Madina City among schemes banned for sale/purchase of plots/files. The approval of a specific layout area must not be read as approval of all later extensions. For RAVEN CITY, this is world-building evidence only, not property/legal advice.
- A GDA-hosted sanction letter dated 16 October 2026 confirms Royal Palm City Phase-II sanctioned LOP area 1,588 kanal 14 marla 218 sq ft in Mouzas Thatha Panjatta, Musa Pur and Mehlowala, Tehsil Sadar, District Gujranwala. Keep this Phase-II footprint as its own mapped approval layer and distinguish it from the earlier Royal Palm modification/extension record.
- Map inventory must separate: approved LOP polygon, built-up/on-ground footprint, unapproved extension, phase/block, gate/access, parks/amenities, and outer society marketing boundary. Source GDA LOP scans are candidate cartographic references; no precise vector geometry has yet been digitized or validated. Do not draw an entire society from a single map pin.
- Spatial status: Master City and Citi Housing have mapped business POIs and mouza/road references, but exact full-scheme polygons and phase extents are not validated. GDA's district-wide scheme list includes schemes in Wazirabad and other outlying areas; keep them in the wider district/regional inventory, not automatically in municipal Gujranwala playable area.
- No new geometry imported, no full-city extraction, no Godot runtime or Android test. Next: extract all GDA approved list pages and illegal list into a structured inventory; inspect linked official LOP scans for Master City/Citi/Royal Palm and other priority societies; then cross-check each against current OSM/imagery only where licence permits. Preserve the unresolved city boundary gate.


### GDA approved housing-scheme register and LOP map attachments reviewed (1 January 2027)
- Retrieved the GDA public approved private housing scheme register and its linked list PDF `Final List of Approved Schemes-60_1.pdf`. The register is explicitly titled for District Gujranwala & Wazirabad, not municipal Gujranwala alone. Its numbered rows include private housing schemes and a separately headed approved land-subdivision section; do not interpret all 60 entries as 60 large housing societies.
- The GDA paginated register exposes LOP attachments alongside many entries. Verified map attachment labels/sizes include WAPDA Town `LOP WAPDA TOWN.pdf.pdf` (40.17 MB), Citi Housing Phase-I group `LOP -Citi (Mod in Phase-I & Ext & Proposed Ext II).jpg` (33.71 MB), Master City `LOP -MASTER CITY.jpg` (17.18 MB), Citi Housing Phase-II `LOP -CITI HOUSING.jpg` (43.14 MB), Garden Town Phase-III (11.65 MB), Royal Palm modification/extension (7 MB), Ajwa City (9.66 MB), Harram City (2.83 MB), Fazaia (17.93 MB), DC Colony extension (12.94 MB), Canal View Phase-II (3.27 MB), and several others. These are official GDA-hosted LOP image/PDF links exposed in the public register. The actual files have not yet been downloaded, georeferenced or topology-checked; no claim that vector boundaries are available.
- Priority GDA record details: WAPDA Town 3,445.6 kanal, Mouza Kohluwala/Western Bypass; Citi Phase-I + Extensions group 5,760.09 kanal across Adho Rai, Rattoki, Kot Baqar & Kot Momin; Master City 2,382.87 kanal per current approved-register row, Mouza Kotli Mughlan & Muslim Chak, Upper Chenab Canal Road/link Sialkot Bypass; Citi Phase-II 1,042.24 kanal, Adho Rai & Attawa; Royal Palm modification/extension 8,474.41 kanal across Adho Rai, Attawa, Musa Pur, Mehlowal & Loriki; Royal Palm Pocket Plan 221.81 kanal; Garden Town Phase-III 2,026.57 kanal; Fazaia modification/extension 786.19 kanal; DC Colony Ext-III Phase-I 2,590 kanal; Canal View Phase-II 1,866.75 kanal; Ajwa City 610.91 kanal; G. Magnolia extension 1,073.41 kanal; Prime City 369.89 kanal; Harram City 160 kanal. Locations and entries vary by scheme and must be kept as separate approved-plan objects.
- Important Master City caution: GDA's 19 Nov 2024 approved-area notice says only 2,383.87 kanal is approved and remaining extensions are not approved; the approved register row lists 2,382.87 kanal (1.00 kanal discrepancy). A separate GDA notice dated 19 Nov 2024 says not to conduct sale/purchase business with Master City; a 14 July 2025 GDA news entry titled Important News Regarding Master City also exists but its image details have not yet been inspected. Preserve discrepancy and notice status; do not silently choose a number or merge extensions.
- GDA 30 Oct 2024 sale/purchase ban list includes Citi Housing Phase-I/Extension-I/Extension-II & illegal extension, G. Magnolia Park Phase-I, Master City & illegal extension, Harram City, Prime City & illegal extension, and Madina City. The register's “approved LOP” field and later sale/purchase ban notices are separate records; do not infer a current legal status beyond what each document says.
- GDA's district register includes Wazirabad and outlying locations (e.g. Taj Garden, Dream Gardens, Mahfooz Garden, S.S. Garden, Al-Karam Residencia, Sodhra schemes). Keep these in district/regional context, not city-core content by default. Also distinguish private housing schemes from land subdivisions (e.g. Madina City, Saddique Town, Maskan Canal View) where the official list explicitly separates them.
- No actual LOP attachment file was downloaded in this pass, no geometry extracted/imported, no municipal boundary acquired, no full-city OSM extraction, no payment/contact/login/endpoint probing, no main merge, Godot runtime or Android test. Next: retrieve official GDA LOP attachments through their normal public links, starting Master City, Citi Phase-I group, Citi Phase-II, WAPDA Town and Royal Palm; determine image orientation/scale/control points and source terms before any georeferencing; compare with licensed OSM/build-up evidence. Maintain city boundary unresolved.


### Gujranwala vlog-realism street production scope and importer correction (1 January 2027)
- Founder requested street-level realism: the player should feel like a vlogger exploring actual Gujranwala, with real road mapping, individual buildings, street life and local atmosphere. Added `docs/GUJRANWALA_STREET_LEVEL_REALISM_PLAN.md` defining geography rules, road/building/streetscape layers, local traffic/audio/camera, navigation, Android chunking and acceptance criteria.
- Research cross-checks: Punjab Transport Department/Urban Unit's Gujranwala pedestrian facilities report documents a road classification map and survey locations including Denga Phattak, Sheranwala Bagh, Sialkoti Darwaza, Alam Chowk, Gondalawala Chowk, Maafiwala Chowk, Munir Chowk, Pindi Bypass and Sheikhupura Morr. Its road classification figure distinguishes trunk, primary, secondary and local street networks. PMU's District Gujranwala Land Use & Zoning Plan (2023–2043) documents MC land use, growth corridors, built-up area, roads, railway, canals and planning boundaries. Use these as validation references, not as georeferenced vectors without control points.
- Additional documented corridor checklist: GT Road, Circular Road, Jinnah Road, Satellite Road, Kashmir Road, Sialkot Road/Bypass, Nowshera Road, Hafizabad Road, Gondalawala Road, Pasrur Road, Eminabad Road and Lahore/Sheikhupura approaches. Do not assume these alone define complete coverage.
- Current Geofabrik Pakistan OSM extract is freely downloadable and published under ODbL 1.0; latest snapshot on the opened index was updated 31 Dec 2026, with PBF ~152 MB. Existing workflow uses this source. Preserve attribution and ODbL obligations; no proprietary imagery copied.
- Fixed a real importer defect in `godot/scripts/gujranwala_geojson_world.gd`: MultiPolygon park/water coordinates were flattened incorrectly, so the outer rings could be skipped. Each polygon is now kept intact and its outer ring triangulated. This fixes the structural bug but does not yet handle polygon holes.
- Still not complete: full-city geometry, accurate measured widths for every road, stitched junctions, sidewalks, road markings, building facade variety, local traffic/pedestrians, audio ambience, vlogger camera mode and streaming. Existing importer remains an early blockout. No Godot runtime or Galaxy A17 test was performed.
- Next: improve the OSM pipeline to retain road width/lanes/surface/oneway/name and building metadata; acquire full city geometry only after accepted boundary; validate key road/junction geometry against planning references; then implement road surfaces/edges, modular Pakistani facades and chunk streaming. Keep detailed other-city production on hold until Gujranwala passes founder device test.


### Parallel city production progress: road inventory and surface-aware road importer (1 January 2027)
- Founder asked to accelerate work and avoid getting blocked by the unresolved municipal boundary. Decision: continue reusable road/building/street-scene systems against the existing clearly labelled prototype tile while legal city extent research continues; do not relabel the small tile as full-city coverage.
- Updated `godot/scripts/gujranwala_geojson_world.gd`: road width now prefers OSM `width`, then `lanes`, then conservative road-class estimate; surface-aware materials distinguish asphalt/chipseal, concrete, paving stones/cobblestone, gravel and earth/unpaved. Generated road meshes retain road class, surface, lanes and oneway metadata. Estimates are explicitly not surveyed widths. GDScript runtime remains unverified.
- Updated `tools/build_gujranwala_osm.py` to export `road_network_inventory.json` with each road feature's source ID, name, highway class, lanes, width, surface, oneway, maxspeed, bridge/tunnel, service/access and geometry type, plus class/surface/name summaries. Missing source tags remain null/unspecified; no attributes are invented. Updated workflow to trigger on importer changes and include the road inventory in artifacts.
- Updated `docs/GUJRANWALA_GEOSPATIAL_PIPELINE.md` with the new inventory and importer status. GitHub Actions run triggered by push commit `169edc53f5d39d1e16b88a76ef33550060141706`, run ID 53118251841, was pending at last check; verify completion before claiming pipeline passed.
- Current tile still covers only [74.17, 32.15, 74.19, 32.17]. No full city geometry, lane-marking network, stitched junctions, sidewalk/curb system, building facade kits, traffic/NPC simulation or streaming was completed. No Android/Godot runtime test was performed.
- Next: check the workflow result; add deterministic QA tests for road inventory output and mapped width parsing; implement junction/sidewalk/road-edge systems; progress a real street slice on existing geometry without waiting for final municipal boundary. Continue legal boundary research in parallel.


### Further street-scene variation added while full boundary remains pending (1 January 2027)
- Extended the same existing GeoJSON importer (no duplicate prototype): building height now reads numeric OSM `height` values including common metre suffixes, otherwise uses tagged `building:levels` with a conservative 2-floor fallback; heights are clamped for blockout safety. Building type categories (commercial, industrial/warehouse, residential, school, hospital/clinic, mosque) receive distinct restrained facade base materials, and generated meshes retain building type/height/levels metadata.
- These are blockout material/height variations, not finished facades, windows, balconies, roofs, signs or verified heights. Untagged buildings still use an estimate and must be marked as such in later production data.
- Road inventory export and surface-aware road importer are committed; the workflow run ID 53118251841 was still in progress at the latest check. Wait for its result before claiming success. The current small prototype tile remains the only configured extent; no full-city coverage is claimed.

## Continuation — GIS regression test repair and CI progress (1 January 2027)

- Checked the completed workflow run 53118251841 and retrieved its job logs. The job did start normally; the failure was not runner bootstrap. The Pakistan manifest check passed and 28 of 29 GIS unit tests passed. The sole failure was a stale assertion in `tests/test_gujranwala_plga_2025.py`: it expected the old status string even though the dataset had correctly been changed to a more cautious provisional status after the 14 March replacement-notification uncertainty was documented.
- Updated that test to assert the durable semantic conditions (status is provisional and explicitly says boundary geometry has not been acquired), rather than pinning an obsolete exact label. Commit: `3d9e6fb6256ad5457cca7094f35ddfc993f2e8d4`.
- Follow-up Actions run 53118876464 reached the test step successfully: Pakistan world manifest validation passed and all GIS unit tests passed. At the time of this ledger update, the workflow was still executing later acquisition/build steps; do not call the complete workflow successful until its final conclusion is success.
- No boundary geometry was invented or changed. The current OSM tile remains [74.17, 32.15, 74.19, 32.17], a small prototype tile only. No full-city extract, Godot runtime test or Galaxy A17 test is claimed.
- Next: verify final workflow outcome; if later official KMZ acquisition blocks the workflow, separate that external acquisition issue from the now-passing unit-test suite. Continue implementing reusable street-scene and road-network systems against explicitly labelled prototype data while municipal-boundary research continues.

## Continuation — evidence-gated sidewalk rendering (1 January 2027)

- Extended the existing `godot/scripts/gujranwala_geojson_world.gd` road importer with a roadside pavement builder. It generates sidewalk strips only when OSM explicitly records `sidewalk`, `sidewalk:left` or `sidewalk:right`; `sidewalk=separate` is left to its separately mapped footway feature to avoid duplication.
- One-sided tags are respected (left-only/right-only); explicit sidewalk width tags are used when plausible, otherwise a 1.5 m visual fallback is applied and marked in mesh metadata as estimated. Generated sidewalk surfaces are distinct from road surfaces and retain source-tag/width metadata.
- This is a first geometry pass, not a surveyed curb/sidewalk system. Missing OSM sidewalk tags do not prove no footpath exists; the importer deliberately avoids inventing a pavement where the source is silent. Corner continuity, curb profiles, ramps, drains, frontage transitions, collision, batching and Android performance remain pending.
- Re-fetched the updated GDScript from GitHub and structurally checked that the builder, one-sided tag logic and estimated-width metadata are present. Commits: `385f63dd2054d5c1fea21c47999a6548948274e2`, `67662a06109328ac3a293b869be86d09b859ff5a`, `d3e23cd33ca3befeaa782a19e2432e06c95ce22a`.
- CI follow-up run `53118876464` passed the Pakistan manifest validation and the complete GIS unit-test step after the stale PLGA status assertion was corrected. The full workflow had not yet completed at this update. No Godot parser/runtime or Galaxy A17 test has been performed.
- Next: verify the final workflow result, then add road-edge/curb and junction continuity logic with explicit OSM evidence and regression fixtures. Keep the current prototype tile clearly labelled; full-city boundary and data acquisition remain separate gates.

## Continuation — OSM road graph and junction candidates (1 January 2027)

- Added `tools/osm_road_graph.py`, an evidence-preserving graph builder that converts OSM road LineString/MultiLineString features into endpoint-connected edges and nodes. It only joins endpoints with matching coordinates rounded to seven decimal places; it does not snap nearby roads or invent interior crossings.
- Degree-three-or-more endpoint nodes are emitted as `junction_candidates`, not treated as verified junction designs. Point features explicitly tagged as traffic signals, stop, give-way, crossing, mini-roundabout or motorway junction are retained as `mapped_controls`.
- Road edges preserve road class, name, lanes, one-way, maxspeed, surface, bridge, tunnel and layer tags. Graph metadata records limitations, OSM attribution/licence, retrieval time and source PBF hash.
- Added four unit tests covering shared-endpoint junction candidates, no snapping of nearby endpoints, mapped traffic-control retention and bridge/layer metadata. The build script now writes `godot/data/generated/road_network_graph.json`; workflow triggers and artifact upload include the graph and tests.
- Commits: `8e9530cbb81b9dbea74fd3255c1fa191baf856bf` (graph builder), `225c08da192d9ef1e80d81114d18f983dc492a94` (tests), `4f40e6c107ba1096907fb226b2fd44aec42d66d7` (pipeline export), `7a6fb38971de2088e888a1d84acfe80d300df0e9` (workflow integration).
- This is topology data for future routing/traffic, not yet a rendered intersection mesh or traffic-control system. OSM ways with unsplit interior crossings are intentionally not connected. No Godot parser/runtime or Android device test is claimed.
- The preceding workflow run `53118876464` had passed GIS tests and completed planning KMZ/candidate extraction at the last observation, but OSM extraction was still in progress. New workflow execution for the graph change must be checked independently.

## CI confirmation update (1 January 2027)

- Workflow run `53118876464` completed successfully. All stages passed: GIS tests, Sentinel-2 catalogue search, official planning KMZ acquisition, polygon candidate extraction, OSM extract build, GeoJSON validation, prototype metric chunk build and artifact upload. KartaView probe was skipped because this was a push-triggered run (it is scheduled/manual only).
- Artifact `raven-city-gujranwala-osm` was uploaded (13,575,348 bytes; expires 31 January 2027). This artifact belongs to the pre-road-graph pipeline commit `3d9e6fb...`; it does not contain the subsequently added `road_network_graph.json`.
- New road-graph pipeline run `53119426076` had passed the GIS unit-test step (including the newly added graph tests) and was continuing through research/acquisition/build stages at the time of this update. A second workflow run for the workflow-artifact integration commit `7a6fb389...` was queued behind it.
- The successful data build still uses the configured prototype extent; it is not a full-city Gujranwala build and does not validate municipal boundaries or housing-society polygons.

## Continuation — junction topology refinement and visual pads (1 January 2027)

- Refined `tools/osm_road_graph.py` from endpoint-only connectivity to segment edges at every exported OSM road vertex. A side road ending on a mapped vertex along a through-road can now form a junction candidate; unsplit geometric crossings remain unconnected.
- Connectivity now includes the explicit OSM `layer` value (default `0` when absent), so coincident vertices with different explicit layers remain separate. Bridge/tunnel tags are retained, but missing layer information can still leave grade separation ambiguous. Junctions remain candidates, not confirmed traffic-control layouts.
- Road graph edges now carry `road_width_m` and `road_width_is_estimated`: plausible explicit OSM width is preferred, then lanes, then a conservative road-class fallback. Tests cover interior-vertex T-junctions, no coordinate snapping, different-layer separation, controls, bridge metadata and width provenance.
- Extended `godot/scripts/gujranwala_geojson_world.gd` to optionally read `road_network_graph.json` and render small neutral asphalt pads at candidate nodes. Pad radius is derived from the widest connected road estimate; pads are metadata-labelled as estimated. These are gap-filling blockout surfaces, not final intersection geometry, lane markings, curbs, pedestrian crossings or signals.
- CI workflow now documents the graph regression coverage in its GIS test step. New commits: `c05053f...`, `998d8dc...`, `469e3d4...`, `8b82652...`, `275bdd1...`, `fa636ac...`, `e577b74...`, `4d6fc93...`, `e4f3e56...`.
- Workflow run `53119426076` completed successfully for commit `4f40e6c...`; it validates the graph builder/pipeline integration before the subsequent same-layer and per-vertex refinement. Workflow run `53119435374` was still in progress at the last observation. A run for an intermediate graph commit was cancelled while queued; the latest workflow-path commit is expected to start a fresh validation.
- No Godot parser/runtime or Galaxy A17 test is claimed. The configured OSM area is still the small prototype tile, not full Gujranwala. Full-city boundary and housing-society geometry remain unverified.

## CI follow-up verification (1 January 2027)

- Confirmed workflow run `53119426076` completed with `success` for commit `4f40e6c...`; every job step passed, including GIS tests, Sentinel-2 search, official planning KMZ acquisition, polygon-candidate extraction, OSM build, GeoJSON validation, prototype chunk generation and artifact upload. Artifact `raven-city-gujranwala-osm` was uploaded (13,575,348 bytes). This run predates the latest per-vertex/same-layer graph refinement, so it does not validate those later changes.
- Workflow run `53119435374` for commit `7a6fb389...` remained in progress at the latest check. The fresh workflow run `53119909333` for workflow-path commit `e4f3e560...` was pending/queued. Do not infer success from earlier pipeline runs.
- Current code head at this ledger update: `c52277e552ac9e9b6997f24b1bc2cfc1dd2ce3ad`. Current branch remains `develop-gujranwala-city`; `main` unchanged.


## Founder scope consolidation and vehicle audit (1 January 2027)

- Latest road-graph refinement workflow `53119909333` completed successfully. GIS unit tests, Pakistan geography manifest validation, Sentinel-2 catalogue lookup, planning KMZ acquisition, polygon-candidate extraction, OSM GeoJSON build, generated-data validation, prototype chunk build and artifact upload all passed. KartaView metadata probe was skipped on push as configured.
- Downloaded and inspected artifact `raven-city-gujranwala-osm` (13,733,087 bytes; artifact ID `18393647190`). Confirmed it contains `generated/road_network_graph.json` (3,155,663 bytes), road inventory, GeoJSON, validation report, prototype chunks and planning-reference material. This is still the small configured prototype extent, not full Gujranwala.
- Audited existing vehicle work: `pakwheels_vehicle_reference_catalog.json` contains 94 curated model discovery records; `pakistan_car_generation_research.json` has 24 initial generation/variant research records; research notes include selected gallery indexes and rights caveats. Existing Fortuner, Hilux Revo/single-cab, Cultus, Mehran and Wagon R police scenes are early blockout prototypes. These are not final production vehicles and do not prove a complete civilian drivable fleet, handling, suspension, traffic AI, damage, ownership or garage system. Preserve and extend this work; do not restart it.
- Existing player/camera/mobile-control prototype, life-simulation catalogue, door-interaction prototype, police station/station-directory data, mass-transit research, Pakistan world manifest and map importer are retained. All relevant runtime behaviours remain unverified until Godot import/runtime and Galaxy A17 testing.
- Added `docs/RAVEN_CITY_GUJRANWALA_MASTER_WORLD_PRODUCTION_ROADMAP.md` as the detailed scope/production source of truth, and linked it from `PROJECT_ROADMAP.md`. It covers the founder's requested streets, infrastructure, housing societies, all POI families, interiors/accessibility, hero home/GPS, vehicle/traffic systems, Urdu voices/NPCs, institutions, GTA VI study, QA and strict task sequencing.
- Initial repository/vehicle audit and roadmap baseline (M00) are complete. **Next active milestone: M01 — Gujranwala source and POI registry.** New ideas must be added to backlog and must not interrupt M01 or any later active task. Do not begin M02 until M01 is complete and reviewed.
- Current working branch: `develop-gujranwala-city`. Protected `main` remains unchanged. No Godot runtime or Galaxy A17 test is claimed.

## M01 — Gujranwala POI registry started (1 January 2027)

- Created the initial source-backed POI registry at `godot/data/gujranwala_poi_registry.json`: 26 unique records, 18 source records, police-directory city/outlying split, the PMA tender's 25 named mass-transit stations (chainage only), and the four founder watchlist items (Jandiala Bridge, Pasrur Road canal bridges/villages, fictional hero-home start point). Registry integrity checked for duplicate IDs and missing source references; a dedicated validator and unit tests were added.
- Added `docs/GUJRANWALA_POI_INVENTORY_2027-01-01.md` and expanded `docs/GUJRANWALA_MAP_SOURCES.md` with official District Administration, Punjab Police, PDMA, Punjab Health, PHIMC, HED, School Education, Punjab University, GMC, Rescue 1122 and PMA sources.
- First geospatial candidates: DHQ/Teaching Hospital from PDMA DDMP 2025 [74.191712, 32.169034] (lon/lat; entrance/site polygon still pending), Salamat Hospital from PHIMC [74.2088333, 32.1634444] (candidate only), and Rathore Institute [74.2052778, 32.1026667] (city-fringe scope unresolved). No candidate is promoted to verified site geometry yet.
- Important unresolved location conflict: Gujranwala Medical College's current institutional contact page says Gondalanwala Village / Ali Pur Chitta Road, while the UHS institution directory says Satellite Town / Pasrur Road. Kept one unresolved record; do not create duplicate campus pins or choose one address without verification.
- Punjab Police's Gujranwala directory is district-wide. Kamoke, Wazirabad, Nowshera Virkan, Eminabad and other outlying stations remain separate from city-core candidates pending coordinates/jurisdiction checks. Rescue 1122's old Gondlanwala Chowk address is historical only; current station location remains unverified.
- The December 2026 PMA tender's 25-station, approximately 31.5 km Eimanabad Morr–Gakkhar corridor is a dedicated electric-bus/BRT system, not a rail metro. The schedule gives chainage but not a georeferenced route polyline or GPS station points; exact route alignment and operational state remain pending.
- Registry CI workflow was updated to run the new tests. Workflow run `53121867707` was pending at the latest check; do not report registry CI as passed until it completes.
- M01 remains active. Next: expand schools, hospitals, government offices, parks/green belts, banks/ATMs, JazzCash/Easypaisa outlets, markets/malls/plazas/hotels, bridges/canal crossings and society gates; geocode each and verify physical entrance/access. Do not start M02 until M01 is complete and reviewed.
- No Godot runtime or Galaxy A17 test is claimed. Branch remains `develop-gujranwala-city`; `main` unchanged.

## M01 POI research expansion — police, Rescue, education, commerce and Pasrur corridor (1 January 2027)

- Expanded the machine-readable POI research registry to 29 sources, 26 canonical source-backed records and 52 discovery-only commercial leads. Added 17 police-station address candidates, 6 historical Rescue station coordinate candidates, 2 government-office address leads, 3 road-corridor records, 4 bridge candidates and 5 Pasrur Road settlement leads.
- Police address candidates are sourced from the Punjab Commission on the Status of Women / Punjab Police address-list PDF. They remain address leads only; current station identity, jurisdiction, building footprint and gate require verification.
- PDMA's older Gujranwala district profile supplies Rescue 1122 coordinate candidates for Gondlanwala Chowk, Pindi Bypass, Sialkot Bypass Chowk/Lahore Road and Chan Da Qila. Kamoke and Wazirabad Rescue stations are retained as outlying district points, not city-core sites. All coordinates are historical and require current-site validation.
- School discovery sources now include PMIU/Open Punjab School Census 2024–25 and the EMIS GIS portal. Only public facility identity/geometry is relevant; do not collect student, parent, teacher or staff personal information.
- Commercial discovery leads include bank/ATM branches, Jazz franchises and money-transfer retailers, malls/plazas/markets, hotels/guest houses and a petrol station. They are explicitly discovery-only because redistribution rights and exact site geometry are not established. Cross-check independently before use in game data.
- PMU planning report identifies Pasrur Road 1 from Upper Chenab Canal to Distributary Jandiala Baghwala and Pasrur Road 2 from that distributary to Cheema Floor Mills, each with a 100-foot planned ROW. This is planning width, not as-built carriageway width. GDA documents the Upper Chenab Canal bank road from the GT Road bridge near Haji Murad Trust Eye Hospital to the bypass near WAPDA Town as a one-way diversion; current alignment/direction still needs verification.
- Jandiala Bridge remains ambiguous. Candidate leads include Farid Town Bridge in Jandiala Bagh Wala, Chicharwali Bridge on Sialkot Bypass Road near the WAPDA grid station, the Pasrur Road/Jandiala Baghwala distributary crossing, and the Wadala Sandhuan bus-stop bridge reported under construction in a 2 Nov 2025 local video. These are not yet treated as one bridge or final map markers.
- POI registry structural validation performed against the latest JSON: all 13 integrity checks passed (unique IDs, source references across all sections, valid Rescue coordinate ranges). Python unit tests were added and CI workflow paths include the registry, validator, tests and POI research docs. However, queued CI runs 53121867707 and 53121980843 were cancelled before jobs started; no fresh successful CI run for the POI registry is confirmed yet. Do not claim CI test success.
- M01 remains active. Continue expanding and geocoding schools, public/private hospitals, government offices, markets, malls/plazas, banks, wallet franchises, fuel stations, parks/green belts, society gates and all named crossings. M02 must not start until M01 is completed and reviewed.
- Current branch head at this ledger entry: c2e4a8d2eaa7d2d0c841fca7e4261cd81591b124. No Godot runtime or Galaxy A17 test is claimed; main unchanged.

## Founder access/interior requirement refinement (1 January 2027)

- Clarified the master roadmap's universal door rule: every interactable door/gate must load its assigned interior or show a clear locked/restricted state; no empty-void entrances, wall clipping or arbitrary invisible barriers. Common homes/shops/low-priority buildings use modular interiors generated/streamed on demand, while private/staff-only/secure areas enforce believable access rules.
- Roadmap refinement commit: db9e4b22a49ae5655578776e249ea2ff9543fa48. M01 POI registry remains the active milestone; no separate gameplay implementation was started.

## Character milestone C01 — original Pakistani hero and heroine blockout (1 January 2027)

- Founder-approved immediate priority: begin creating the game's own Pakistani hero and heroine characters; pause the previous M01 POI expansion sequence without discarding its existing research.
- Added `godot/scripts/pakistani_character_visual.gd`, an original procedural character-visual builder using Godot meshes and materials only. It creates two distinct silhouettes/outfits: a male hero in shalwar kameez with waistcoat and a female heroine in a contemporary Pakistani outfit with dupatta and long hair. Basic facial landmarks, hair, shoes and limb pivot nodes are included.
- Added `godot/scenes/hero_male.tscn` and `godot/scenes/heroine_female.tscn`. The existing player controller now instantiates the male hero scene by default and exposes `character_scene_path` so the heroine scene can be selected in the Inspector without replacing the controller or camera/mobile controls.
- Replaced the old capsule visual in `godot/scripts/player_controller.gd` with the selected character scene. The existing CharacterBody3D capsule remains only as the player collision shape. Added a simple procedural arm/leg swing driven by movement speed.
- Commits in this milestone: `6159cdd51e8c72398405d7614037187823aa8982` (player controller), `b98b52e619448799e7910c0156a171a2f50fa9d8` (visual builder), `5af46c39a819f040b29450bfdcde2895816fd106` (male scene), `8e87dc68c7a2ea87e2be78ebb21f25528bf7cc13` (female scene).
- Zero-payment compliance: all new character geometry is generated from original procedural meshes; no paid models, subscriptions or paid APIs were used.
- Honest quality/status boundary: this is the first in-engine character visual blockout, NOT a photorealistic final character, production skeletal rig, facial-expression system, motion-capture animation set or finished character selector. The mesh-segment swing is a temporary animation pass; proper skinned meshes, detailed materials/textures, hands/fingers, facial rig, cloth/hair simulation, walk/run/idle/turn cycles and polished selection UI remain future work.
- Source-level verification: latest branch tree and each changed/added file were fetched again from GitHub; controller references the male scene, and both character scenes reference the visual builder with their respective profiles. No Godot executable/runtime was available in this workflow, so GDScript parsing, scene import, in-editor appearance, Android touch behaviour and Galaxy A17 performance are NOT verified. Do not claim the character milestone has passed founder inspection.
- Next action: deliver this same project branch to the founder for inspection in Godot Android Editor. Fix any import, scale, appearance, camera, movement or animation issues reported before advancing to the next character milestone. Keep `main` unchanged.

- Follow-up in the same C01 milestone: `godot/scripts/main.gd` now exposes `starting_character_scene` on the main scene Inspector and passes it into the existing player controller. Founder can choose `res://scenes/hero_male.tscn` or `res://scenes/heroine_female.tscn` without editing code. Commit: `fdcef305dfa9d0e3b3aba8396d309d8089f534cb`.


## 2027-01-01 — Founder device-test blocker fix
- Founder reported Godot debug startup failure while opening the current project; screenshot highlighted line 101 in `godot/scripts/police_station_prototype.gd`.
- Corrected ambiguous Variant inference by explicitly typing the window offset: `var x: float = float(side) * 4.0`.
- Fix commit: `ddf92689203afaa1f6372a8bca797483cf66e154`.
- Runtime/device verification is still pending. Founder must sync this branch update and run again; do not mark the milestone passed until the game opens and is inspected on the Galaxy A17.


## 2027-01-01 — Follow-up founder device-test parser fix
- Founder shared a new Godot parser error in `godot/scripts/door_interactable.gd` at line 109: mixed indentation (space characters in a tab-indented GDScript file).
- Converted the indentation in `get_interaction_label()` to tabs to match the rest of the script.
- Fix commit: `a867f6838788f29d9e40c99ba5a5d84060945c09`.
- Runtime/device verification remains pending; additional parser errors may surface after this one is cleared.


## 2027-01-02 — Founder visual inspection feedback / fallback cleanup
- Founder reported that the current Android run presents mainly a road and a standalone door that opens/closes, with a crude box-like appearance; this is not an acceptable playable-world or character milestone result.
- Audited `godot/scripts/main.gd`: the fallback world explicitly spawned a temporary `DoorInteractionTestRig` near the road. Removed its call from the founder-facing fallback world; the standalone door builder remains in source but is no longer spawned by default.
- Cleanup commit: `47b64a2a806d60e7b89f768130eacb2595290858`.
- Honest state: fallback environment remains a primitive prototype and procedural character remains a mesh-segment blockout. This change does not make the world or characters production-ready. Need founder to run updated branch and report whether hero/heroine appears; then prioritize character visibility/scale/camera and replace the blockout appearance before proceeding.


## 2027-01-02 — Male hero movement refinement C01-B (founder feedback)
- Founder confirmed the game launches and the male hero is visible, but described locomotion as robotic, with poor leg articulation and a non-human overall feel. Character work is now the active priority; heroine and wider environment are paused until the male hero passes founder review.
- Reworked the existing procedural male/female limb hierarchy in `godot/scripts/pakistani_character_visual.gd`: separate upper/lower trouser segments with knee pivots, and upper/lower sleeve segments with elbow pivots. Existing limb pivot names are preserved for controller compatibility.
- Replaced the simple opposite arm/leg swing in `godot/scripts/player_controller.gd` with a blended gait pass: alternating stride, knee flex, bent elbows, subtle torso sway/bounce, breathing at idle, and a small head response. Animation blend scales with movement speed and eases into/out of motion.
- Commits: `74b791580852ffc1c19a5508c30c2cc7231f5ed7` (articulated limb hierarchy), `f5dbe6544a751592eea1118ef223b1da376dcd80` (movement blend).
- GTA VI study note: Rockstar's public material/interviews emphasize performance capture, layered physics-aware reactions, believable body weight, responsive traversal and small contextual interactions. These are design principles for RAVEN CITY, not animation or asset copying. Sources reviewed: Rockstar Games' official GTA VI extended-look video and credits, plus developer commentary reported by TechRadar on traversal/interaction detail and Yahoo/TechRadar on motion/physics blending.
- Quality boundary: this remains an original procedural mesh blockout with hand-authored procedural motion, NOT a photorealistic scanned human, skinned production rig, motion-captured animation set or final facial performance. Next character stage must replace the primitive silhouette/materials with a suitable free, commercially usable human asset or a substantially more detailed original model; no paid asset/API allowed. Candidate research found a CC0 Quaternius realistic man/woman GLB set and a CC0 rigged male base mesh listing, but neither has yet been downloaded, inspected or integrated. Do not describe either as integrated.
- Verification: GitHub source changes are pushed, but no Godot runtime/parser or Galaxy A17 verification is available from the development environment. Founder must sync latest branch and inspect walking, stopping, turning and idle before the movement pass is accepted.

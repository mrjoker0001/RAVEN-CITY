# Gujranwala street-level realism production plan

Status: production specification; not a claim that the city is already complete or runtime-tested.
Target experience: a player should be able to drive or walk through Gujranwala and feel as if a local vlogger is filming an ordinary real day in the city.

## Non-negotiable geographic rules
- Preserve real WGS84 source coordinates and real-world distances. Do not compress blocks, invent shortcuts, or tune road length to fit a small level.
- Use the accepted city boundary plus a separately labelled streaming buffer. Until the legal/current city boundary is resolved, the existing 74.17, 32.15, 74.19, 32.17 prototype rectangle remains only a test tile.
- Build a connected road graph from licensed OSM geometry, retaining way IDs, names, highway class, lanes, width, surface, bridge/tunnel, oneway, access and speed tags when present. Never infer missing road attributes as official facts.
- Use government planning maps/reports as cross-checks for road hierarchy, land use, rail, canals and known junctions; these are reference evidence, not automatically georeferenced GIS vectors.
- Buildings: preserve source footprint geometry and tags. Use height/levels only when tagged; otherwise use a documented local procedural estimate class, not a claim of surveyed height. Keep building confidence/source metadata.
- No Google Maps imagery or proprietary map tiles may be copied into game assets. Free OSM data is ODbL 1.0 and requires contributor attribution and database share-alike compliance where applicable.

## Street scene layers
1. **Road geometry:** carriageway widths from explicit width tags first, then lanes/class estimates with confidence labels; separate carriageways, service roads, slip roads, ramps, bridges and underpasses where mapped.
2. **Road surface:** asphalt/concrete/brick/earth appearance driven by surface tags where present; edge wear, patches and drainage details are art dressing, not geospatial truth.
3. **Markings:** dashed/solid centre and lane lines, stop lines, zebra crossings, arrows and junction boxes only where supported by local evidence or clearly designated as game dressing. Do not paint every street with western-style lane markings.
4. **Edges:** footpaths, kerbs, shoulders, drains, greenbelts, walls, shopfront setbacks and parking strips. Respect mapped sidewalks/widths; where absent, use locally grounded visual dressing without claiming surveyed dimensions.
5. **Buildings:** individual footprints, varied heights, roof parapets, water tanks, rooftop solar, balconies, shutters, signs and compound walls. Use local architectural kits for brick/concrete commercial/residential/industrial typologies. Landmark buildings require individual reference and approval.
6. **Street life:** Pakistani traffic mix, motorcycles, rickshaws, Qingqi, cars, vans, buses, trucks, carts, pedestrians, vendors, parked vehicles, street dogs and ambient crowds. Density changes by time, road class and district; avoid random crowd spam.
7. **Street furniture:** poles, overhead cables, utility cabinets, transformers, streetlights, signboards, bus stops, bins, trees, barriers and construction clutter; place only where plausible and performance-budgeted.
8. **Sound and atmosphere:** localized traffic beds, horns, engines, vendors, azaan ambience at a respectful non-directional distance, birds, workshops and weather; day/night and seasonal variation.
9. **Camera feel:** third-person follow camera plus optional handheld/vlogger camera mode with subtle motion, exposure adaptation, realistic field of view and no excessive shake. Keep player fully controllable.
10. **Navigation:** connected road graph for vehicle routing, turn restrictions, one-way streets, road classes, junction topology and route recalculation.

## Evidence-led Gujranwala traversal / validation route
Use these documented urban corridors and survey locations as a staged field-of-view checklist, not as an assumed route order:
- GT Road / Grand Trunk Road and its service roads.
- Circular Road, Jinnah Road, Satellite Road and Kashmir Road.
- Sialkot Road and Sialkot Bypass.
- Nowshera Road, Hafizabad Road, Gondalawala Road, Pasrur Road, Eminabad Road and Lahore/Sheikhupura-side approaches.
- Junction/landmark QA locations in the Urban Unit pedestrian study: Denga Phattak, Sheranwala Bagh, Sialkoti Darwaza, Alam Chowk, Gondalawala Chowk, Maafiwala Chowk, Munir Chowk, Pindi Bypass and Sheikhupura Morr.
- Compare each road segment and junction against official planning references, current OSM geometry, and licensed/available street-level imagery metadata when accessible. A point of interest is not proof of a full road or building layout.

## Streaming and Android constraints
- Split data into metric chunks with stable world coordinates and source IDs. Load nearby chunks, unload distant meshes, and keep player/camera/navigation independent from chunk lifecycle.
- Keep high-detail near camera; use lower-detail distant buildings and simplified collision. Use instancing/material atlases and merge static geometry per chunk.
- Avoid one collision body per decorative object. Keep roads, major building shells and critical barriers collidable; decorative clutter can be non-colliding.
- Profile on the actual Galaxy A17 before increasing draw distance, NPC count, shadows or texture resolution. No performance claim is valid before that device test.

## Current implementation notes
- The current Godot importer is an early blockout only. It uses approximate road widths, one flat road material, simple building extrusions and basic collisions; it is not a photorealistic street scene.
- A MultiPolygon bug in park/water area rendering was corrected on 1 January 2027: each polygon now retains its outer ring instead of flattening rings into coordinate arrays.
- Polygon holes (e.g. inner courtyards/holes in water/park boundaries), road junction stitching, lane markings, sidewalk geometry, chunk streaming, facade detail, traffic and pedestrians remain unfinished.
- The current test tile bounds are [74.17, 32.15, 74.19, 32.17]; do not present this as complete Gujranwala coverage.
- Godot Android Editor runtime, visual output and target-device performance remain unverified.

## Free source references
- OpenStreetMap Pakistan extract (Geofabrik; ODbL 1.0): https://download.geofabrik.de/asia/pakistan/
- Government of Punjab / PMU, District Gujranwala Land Use & Zoning Plan 2023–2043: https://pmu-lgcdd.gop.pk/wp-content/uploads/2025/03/District-Gujranwala-Land-Use-and-Zoning-Plan-Report.pdf
- Urban Unit / Punjab Transport Department, Proposal for Development of Pedestrian Facilities in Gujranwala City (2013): https://urbanunit.gov.pk/Download/publications/Files/8/2021/Proposal%20for%20the%20Development%20of%20Pedestrian%20Facilities%20in%20Gujranwala%20City.pdf
- Urban Unit, Regional Development Plan of Gujranwala: https://urbanunit.gov.pk/Download/publications/Files/13/2021/Regional%20Developmenet%20Plan%20of%20Gujranwala.pdf

## Acceptance checklist for a vlog-realism street slice
- Real route geometry and distances preserved; source metadata retained.
- Continuous connected road graph with believable intersections and turn options.
- Individual mapped buildings occupy their correct plots; no obvious floating/intersecting blocks.
- Road hierarchy, widths, service roads and junctions visually distinct.
- Local street edge details and Pakistani traffic mix make the street feel inhabited.
- At least one complete drive/walk route can be traversed without broken geometry or missing chunks.
- No repeated placeholder building pattern visible from the player camera.
- Runs on the founder's Android device at a stable target frame rate before expanding the active radius.

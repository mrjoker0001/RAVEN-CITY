# RAVEN CITY — Visual Quality Standard

## Creative direction
Target a grounded, premium, believable Pakistani open-world city. No placeholder-looking final assets, no generic cube city, no neon/cyberpunk look, and no fake landmark replicas. The prototype may use temporary primitives only while systems are being validated; they must be replaced before the district is considered production-ready.

## Quality gates for every district
- Correct real-world street layout and connected intersections, validated against geographic data.
- Building footprints and heights grounded in available map data; distinctive landmarks receive custom models and reference checks.
- Pakistani architectural language: local shopfronts, balconies, roof parapets, boundary walls, gates, signage, utility poles, wiring, drains, footpaths and street furniture.
- PBR material intent: asphalt, concrete, brick, plaster, painted metal, glass, vegetation and road markings; texture scale must look believable at street level.
- Natural daylight, baked/static lighting where suitable, carefully controlled realtime shadows, convincing sky and ambient occlusion alternatives compatible with target renderer.
- Real traffic scale, pedestrian scale, parked vehicles and street activity; avoid empty streets.
- Day/night and weather systems are staged after baseline lighting and performance are stable.
- Soundscape and environmental details are part of district acceptance, not an afterthought.

## Mobile-first rendering strategy
The current Android prototype remains on Godot Compatibility until the user's device and editor can test other renderers. Do not switch renderer blindly. Godot's Mobile renderer can offer more advanced features on supported Vulkan devices, while Compatibility has broader support for older hardware. Evaluate both on actual target devices before choosing a production baseline.

Performance is achieved by streaming nearby district chunks, LODs, occlusion, instancing repeated props, texture atlases, collision simplification and distance-based NPC/traffic simulation—not by making the city visually cheap. Keep a high-quality source asset pipeline so desktop/console builds can raise texture, geometry, shadow and crowd settings later.

## Gujranwala build order
1. Geospatial base: clipped OSM roads, junctions, buildings, waterways, rail and green spaces.
2. First vertical slice: central GT Road / Civil Lines / Old Town connection with accurate scale and road topology.
3. Hero street: one fully dressed road segment with sidewalks, drains, shopfronts, Pakistani traffic, street furniture, lighting and pedestrians.
4. Signature locations: Clock Tower, old-city gates, Sheranwala Bagh / Baradari, railway station and selected parks, each reference-checked.
5. District expansion: Model Town, Satellite Town, Peoples Colony, DC Colony and connecting arterial roads.
6. City systems: traffic AI, pedestrian routines, shops/interiors, weather, day/night and ambient audio.
7. Broader Gujranwala region: outer settlements and highway connections, streamed as separate cells.

## Acceptance rule
Do not label a district "realistic" or "complete" because a map outline exists. A district is accepted only after geographic validation, visual review on-device, collision/gameplay checks and a performance pass. No quality downgrade is silently accepted; if the target phone cannot run a feature, use scalable quality tiers while preserving high-quality assets for stronger platforms.

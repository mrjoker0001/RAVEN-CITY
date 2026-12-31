# RAVEN CITY — Gujranwala Street Life, Vehicles & Enterable Interiors

Date: 2026-12-31
Target branch: `develop-gujranwala-city`

## Direction

The Gujranwala slice must feel like a functioning Pakistani city, not a static driving map. Street geometry, frontage, traffic, pedestrians, shop activity, doors, and interiors are part of one coherent world. Local walking tours and drives are observation references; they are not substitutes for survey-grade geometry or permission to reuse creator footage/assets.

## Creator / street observation index

Use these as visual observation leads; verify each location against geographic data and additional independent sources before fixing layout.

- Avenue Walker — Old Town walking tour (2025): https://www.youtube.com/watch?v=Sys5OYGmia8
  - Old-town market rhythm, fish/fruit stalls, sweet shops, vendors, heritage context.
- Through Streets & Tastes — Dal Bazaar 4K (2025): https://www.youtube.com/watch?v=51gIXFL2Plo
  - Narrow bazaar alleys, small shopfronts, street vendors, crowded junction and motorcycles.
- Avenue Walker — Deep Inside Old Town (2026): https://place.tube/video/nonoIv2SFwU
  - Additional old-town lanes and traditional market frontage.
- Avenue Walker — Kacha Fatomand (2026): https://place.tube/video/lULIhZ-mYeI
  - Main chowk, vegetable/fish stalls, dry-fruit and sweet shops.
- Avenue Walker — Fareed Town / Chicher Wala (2026): https://place.tube/video/C_TD2bK0U0k
  - Residential neighbourhood street character.
- Avenue Walker — Upper Chenab Canal / Chicher Wala Road (2026): https://place.tube/video/F4rJdG6lA_o
  - Canal-side road, embankment and surrounding landscape.
- Jahangir Vlogs — Fashion Boulevard / Satellite Town Main Market (2026): https://place.tube/video/4AsXVdTfvfE
  - Modern commercial street, signage, traffic and street furniture.
- Jahangir Vlogs — Palm City / Eminabad Road drive (2026): https://place.tube/channel/UCPAJ8Cf7YvNjl4mUOkPvpLQ
  - Housing-society road character and drive-through observations.
- Jahangir Vlogs — G Magnolia / Chan Da Qila tunnel works (2026): https://www.youtube.com/watch?v=2IOfHrnIysM
  - Construction-site observation only; verify current state independently.
- Avenue Walker — Railroad / Sialkoti Gate / Phatak Gate (2026): https://www.youtube.com/watch?v=GgDFMtaMAhg
  - Railway edge, gates, old market and local culture.

## Street and road fidelity

Build a road hierarchy from verified OSM/official data, then tune it with ground-level observation:
1. National/highway corridors and bypasses.
2. Major arterials and commercial roads.
3. Collector roads and housing-society streets.
4. Residential streets and service lanes.
5. Narrow old-city bazaar lanes, alleys, dead ends, courtyards and pedestrian passages.

Each road segment should carry width/source confidence, surface, lane count where known, directionality, sidewalk/shoulder, parking possibility, median, speed class, road condition, markings, streetlights, drains and roadside clutter. Do not infer precise width or lane count from a single moving-camera video. Preserve OSM attribution and licensing.

Street dressing should be area-specific: overhead utility wires, poles/transformers, drains, kerbs, uneven patch repairs, speed breakers, signboards, Urdu shop signs, awnings, shutters, balconies, boundary walls, gates, parked bikes, vendor carts, bus stops, trees and dust. Avoid copy-paste repetition; use district style sets and seeded variation.

## Traffic and vehicle roster

The initial Gujranwala simulation should support these vehicle families, with regionally plausible models and proportions informed by observation rather than invented market-share percentages:

- Two-wheelers: commuter motorcycles (70/100/125/150cc classes), scooters, bicycles; rider/passenger variation and helmets as observed.
- Three-wheelers: passenger auto-rickshaws, loader rickshaws, Qingqi/chingchi passenger rickshaws.
- Cars: small hatchbacks, compact sedans, family sedans, SUVs/4x4s, pickups and older locally common cars.
- Public transport: local buses, electric buses where route/service is verified, minibuses/coasters, intercity coaches, school vans and staff vans.
- Goods: mini delivery vans, cargo pickups, medium/heavy trucks, dump trucks, tractor-trolleys and other agricultural trailers where regionally appropriate.
- Emergency/service: police vehicles, ambulances, fire/rescue vehicles, municipal sanitation trucks, utility/maintenance vehicles.
- Human-powered / slow traffic: handcarts, pushcarts, animal-drawn carts only where location/time references support them.

Vehicle behaviour: lane following with imperfect local driving, overtaking, wrong-way incidents as rare contextual events (not default traffic), honking, yielding, parking, loading/unloading, passengers boarding, signals, breakdowns, roadworks and time-of-day density. Distinguish traffic AI from parked ambient vehicles. Add traffic only after road graph connectivity and junction topology are validated.

## People and public life

NPC archetypes include pedestrians, families, children (non-interactive ambient portrayal), students, shopkeepers, customers, vendors, delivery riders, mechanics, drivers, guards, traffic wardens, police, sanitation workers, construction workers and commuters. Vary clothing, age range, body shape, animation, walking speed, group size and daily schedules. Do not recreate identifiable private people from vlog footage. Use original or licensed character assets and culturally grounded but respectful behaviour.

NPC routines: home-to-shop, school/college, market errands, bus-stop waiting, tea/food stalls, work shifts, mosque/community visits where appropriate to public setting, evening strolls and return home. Avoid making every NPC a combat/crime prop.

## Enterable buildings: core player promise

Player interaction should make ordinary street doors meaningful. The architecture must support entering accessible homes, shops, offices and public buildings from the actual street-side door, with no arbitrary teleport trigger in the middle of a wall.

- Every building footprint/frontage receives a building identity and one or more door anchors when supported by data or procedural frontage generation.
- Door states: open, closed, locked, occupied, business-hours-only, quest-restricted, public-access, staff-only. Show an interaction prompt and clear reason when access is unavailable.
- On entering, stream/load the appropriate interior scene while preserving player position, facing, building ID, door ID and return point. On exit, return to the exact exterior doorway and orientation.
- Interiors are authored from reusable archetypes, not one identical room copied everywhere. Use room modules and procedural dressing with curated hero interiors for landmark locations.
- Interior collision, navmesh, lighting, occlusion, audio zones, interactables and save-state must be independent from exterior geometry.
- Doors need open/close animation, hinge/pivot, handle, collision and interaction range. Support gates, rolling shutters, shop shutters, glass doors and ordinary house doors.
- Interior interactions: sit, use counter, inspect permitted objects, buy/sell at shops, talk to NPCs, use stairs/elevators where present, switch lights where appropriate, open cupboards/wardrobes, and access business services.
- Homes: front room/baithak, lounge, bedrooms, kitchen, washroom, stairwell/roof/courtyard variants. Private homes can be locked or require invitation/permission; not every private space is automatically accessible.
- Shops: retail counter, shelves, display racks, storage, back room, workshop/service bay and shopkeeper NPC. Different layouts for kiryana, garments, mobile/electronics, pharmacy, barber, mechanic, bakery, food stall/restaurant, hardware, general store and market stalls.
- Other interiors: offices, schools, clinics/hospitals, police stations, banks, malls, workshops, warehouses, bus/rail stations, community venues and selected public facilities.
- Multi-storey buildings need stair access and floor identity. Do not generate inaccessible decorative stairs.
- Exterior-to-interior loading must be fast on mobile. Stream one active interior plus a small cache; unload distant interiors. Keep asset LODs and memory budgets.

## Interior coverage tiers

- Tier A — bespoke, high-detail, story-critical landmarks and signature shops/homes.
- Tier B — distinct authored modular kits for each major building/use category, with variation and usable rooms.
- Tier C — procedural but enterable everyday homes/shops/offices using room grammar and curated prop sets.
- Tier D — rare locked, unsafe, unfinished or non-public structures may remain inaccessible with a visible reason; do not fake an openable door.

The player's expectation is broad access, but quality requires a tested scalable system. Do not claim literally every building is bespoke or accessible before coverage is implemented and QA-verified.

## Technical implementation sequence

1. Complete reliable road/building footprints and map chunk boundaries.
2. Add a street frontage/door-anchor schema and stable building IDs.
3. Build an interior registry keyed by building archetype and building ID.
4. Implement a single tested enter/exit transition and door interaction on one home and one shop.
5. Add reusable interior modules, navigation, collision and save persistence.
6. Add traffic vehicle controllers and pedestrian navigation on validated road/sidewalk graphs.
7. Expand vehicle and NPC variants by district and time-of-day.
8. Profile on Galaxy A17-class hardware; use streaming, LOD, instancing, animation budgets and traffic density tiers.

## Quality gates

- No invented coordinates, road widths, building dimensions, station positions or service status.
- Distinguish observed, mapped, official, inferred and unverified attributes in source metadata.
- Creator footage is for visual study only; do not rip video frames, audio, logos, textures or identifiable people into the game.
- Use original or properly licensed vehicle, building, character, sound and prop assets.
- A door counts as functional only after entering and exiting, collision, save/load, mobile interaction and performance have been tested.
- A vehicle counts as implemented only after drive/ride controls, collision, camera, traffic behaviour, audio and mobile performance are tested.
- The current OSM importer is a first-pass blockout, not final city art. Keep the premium visual quality standard and mobile performance requirements.

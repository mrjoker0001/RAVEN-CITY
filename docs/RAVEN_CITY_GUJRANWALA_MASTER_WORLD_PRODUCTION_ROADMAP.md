# RAVEN CITY — Gujranwala Master World Production Roadmap

**Version:** 1.0  
**Date:** 1 January 2027  
**Working branch:** `develop-gujranwala-city`  
**Product direction:** connected Pakistan world, Gujranwala first detailed playable city  
**Budget rule:** free-only research, datasets, tools and assets; no paid APIs, subscriptions, datasets or asset packs.

This document is the production source of truth for the detailed Gujranwala world scope and task order. It expands the high-level `PROJECT_ROADMAP.md`; it does not replace the canonical `docs/PROGRESS_LEDGER.md`.

## 1. Founder decisions and non-negotiable production rules

1. **One active task at a time.** Once a task starts, complete implementation, tests, review, ledger update and its acceptance gate before switching to another task.
2. **New ideas go into the backlog immediately, not into the active sprint.** A new idea can interrupt only if it is a genuine blocker, security/safety issue, data-loss risk or founder explicitly changes priority.
3. **No repeated work.** Inspect the ledger, repository and current assets before coding. Extend existing files and systems; do not recreate completed work.
4. **Evidence before geography.** Real roads, buildings, boundaries, gates, bridges, public facilities and transit must have source, date, location confidence and geometry status. Never invent a real-world location or present a proposed project as built.
5. **Separate fact from art.** Surveyed/mapped geometry, inferred geometry and authored visual dressing must be labelled separately. Missing OSM tags do not prove an object is absent.
6. **Free-only.** Use legitimate free/open data and tools with commercial-game-compatible terms. Exclude unlicensed or unclear assets until rights are established. No Google Maps/Earth tile copying.
7. **Real scale.** Preserve real distances, road widths where evidenced, geography and plausible vehicle speeds. Do not shrink the city or fake travel times.
8. **Connected Pakistan architecture; Gujranwala production first.** Other cities remain low-detail context until Gujranwala passes the founder's Android device test and blocking issues are resolved or accepted.
9. **Mobile performance without sacrificing the target look.** Use spatial chunks, LODs, instancing, culling, streaming and scalable quality. Do not claim performance until measured on the Galaxy A17.
10. **Done means verified.** A document, catalogue, blockout, passing data CI or code commit is not automatically a finished playable feature. Completion requires the relevant build/runtime/device checks and documented acceptance evidence.

## 2. Player experience acceptance target

The target is a believable Gujranwala exploration experience: the player can walk or drive through connected, locally recognizable streets, find real destinations, reach their entrances, navigate canals and bridges, enter intended buildings, hear local street life and understand where they are and how far the destination is.

There must not be arbitrary invisible barriers, disconnected roads, isolated POI markers with no physical access, or buildings floating far away from their street frontage. Where a site is fenced, gated, private, restricted or physically separated, reproduce that access logic rather than allowing the player to walk through walls. Roads, footpaths, crossings, gates and entrances must connect coherently.

Not every building needs a bespoke cinematic interior. Use a tiered interior policy:
- **Tier A — bespoke:** hero home, major landmarks, selected public institutions, signature businesses and story locations.
- **Tier B — reusable local interiors:** common homes, shops, clinics, banks, restaurants, schools and offices built from modular room kits with distinct layouts/dressing.
- **Tier C — reusable on-demand interiors:** ordinary homes, small shops and low-priority buildings use modular/generated room layouts rather than bespoke modelling. Every door must resolve to a real interior, an explicit locked state or a clearly restricted entrance; never open into an empty void or let the player clip through walls.
- **Restricted:** private homes, staff-only rooms, secure offices and unsafe areas use believable access rules, keys/permission or story-specific entry. The player must not pass through walls, gates, fences or locked doors.

## 3. Geographic foundation and map layers

### 3.1 One connected Pakistan world
Maintain a single coordinate-based world. Gujranwala remains at its real position. National context eventually includes Pakistan's outline, provinces/administrative regions, terrain, rivers, canals, coastline, deserts, mountains, highways, rail corridors and major settlements. During Gujranwala Phase 1, acquire only the minimum national context needed for positioning and future connectivity.

### 3.2 Gujranwala city extent
Reconcile the distinct layers before declaring a final city boundary:
- current/operative local-government and town-corporation boundaries;
- historical MC boundary versions (2013 and 2019);
- established built-up area (EBA);
- planning/urban-growth boundaries;
- cantonment and other special jurisdictions;
- peri-urban settlements and villages;
- game streaming buffer.

The district or tehsil must never be substituted for the municipal city. A marketing boundary must never be treated as an approved housing layout.

### 3.3 Transport and public-realm geometry
Build and validate:
- primary, secondary, tertiary, residential, service and rural/off-road roads;
- divided and undivided carriageways, medians, turn lanes, shoulders, service roads and access ramps;
- footpaths on the correct side where mapped/evidenced, curb edges, ramps, tactile/crossing details where supported;
- green belts, tree rows, parks, planted medians, drainage channels, streetlights, utility poles, cabinets, transformers, overhead cables, signs, signals, barriers and bus stops;
- railway lines, level crossings, stations, canals, distributaries, drains, embankments and towpaths;
- bridges, canal bridges, flyovers, underpasses, tunnels and grade-separated junctions;
- rural tracks, village streets, fields and peri-urban transitions.

A road graph junction candidate is not automatically a surveyed intersection or signal layout. Junction geometry must be checked against source geometry and grade separation before traffic routing is enabled.

### 3.4 Gujranwala corridor and named-place watchlist
Create georeferenced records and verify exact alignments/conditions for GT Road, Sialkot Road, Pasrur Road, Eminabad Road, Nowshera Road, Hafizabad Road, Lahore Road, Sialkot Bypass, Upper Chenab Canal corridors and the routes to nearby villages. Explicit user watchlist:
- Jandiala Bridge;
- Pasrur Road canal bridge(s);
- Pasrur Road villages and rural approach roads;
- the selected hero-home/start neighbourhood and its real access roads.

Do not assume which bridge or village is intended when multiple similarly named features exist. Match each to a source-backed coordinate and physical approach before placing the final map marker.

## 4. Real-world destination and POI inventory

Every feature record should have a stable ID, canonical name, category, aliases/local Urdu name where available, latitude/longitude or geometry, source URL, source date, licence, confidence, operating/status date, access class, entrance/approach, interior tier and verification state.

### 4.1 Public safety and government
- Every verified Gujranwala city police station, police office, police lines, traffic police office, checkpoints/nakas, Safe City camera locations where evidence supports them;
- Rescue 1122 stations, ambulance/fire/rescue facilities, fire brigade, Edhi and other verified emergency-service sites;
- district administration, DC/AC offices, municipal/local-government offices, GDA, PHA, WASA, GWMC, courts, NADRA, post offices and other government/public service offices;
- prisons/custody facilities only as appropriate to the approved game design and verified public-facing geography.

Police station names and circles in the existing catalogue are a district-wide directory. Do not place Wazirabad, Kamoke, Nowshera Virkan or other outlying stations inside the Gujranwala city core without geographic verification.

### 4.2 Health
DHQ/teaching hospital, public and private hospitals, emergency departments, clinics, dispensaries, maternity hospitals, laboratories, pharmacies and blood banks. Record public access, emergency entrance, ambulance access and parking/driveway where visible/evidenced.

### 4.3 Education
Universities, university campuses, colleges, schools, technical/vocational institutes, academies, libraries and hostels. Distinguish campus boundary, gate, individual building and internal roads. Public access and restricted campus areas must be represented correctly.

### 4.4 Housing and residential communities
Inventory all relevant GDA-listed schemes and independently evidenced residential communities, including:
- Master City;
- Citi Housing Phase-I, extensions and Phase-II as distinct records;
- Royal Palm City and Phase-II as distinct records;
- WAPDA/GEHF Town;
- DC Colony and extensions;
- Garden Town phases;
- Fazaia;
- Ajwa City;
- Green Valley phases;
- Bilal Garden, Jinnah City, University Town, Punjab Garden, Sharjah City, Johar City, Canal View, G. Magnolia, Prime City, Harram City and other verified schemes.

This is an initial named watchlist, not a claim that all entries are city-core schemes or that every legal status is current. GDA's inventory is district-wide. Keep each scheme's approved layout polygon, actually developed footprint, phases/blocks, gates, internal roads, parks, mosques, schools, commercial areas, utilities, unapproved extensions and marketing boundary separate. Record dated approval/restriction notices without turning the game into a property/legal advice source.

### 4.5 Retail, commerce and daily services
- Old Main Bazaar, Satellite Town Main Market, Satellite Town Market, Dhullay, Dal Bazaar, Kacha Fatomand and other verified bazaars/markets;
- shopping malls, plazas, commercial centres, wholesale markets, local shops, pan shops, grocery stores, bakeries, restaurants, cafés, hotels, guest houses, workshops, salons and service businesses;
- banks, ATMs, money exchange, JazzCash/Easypaisa agents/franchises, courier offices, mobile shops, fuel stations, EV charging where actually present and verified;
- factories, warehouses, industrial estates, loading yards and transport terminals.

Avoid generating false real brand franchises or placing an unverified branch. Where exact tenant identity is uncertain, use a generic locally plausible shopfront until evidence is obtained.

### 4.6 Recreation, culture and landmarks
Parks, green belts, sports grounds, cinemas, event venues, heritage sites, mosques and other public gathering places. Preserve local architecture and signage style without copying protected logos or creator media.

## 5. Buildings, access and interiors

For each mapped building or complex, retain its footprint/source ID, building type, height/levels and whether those values are mapped or estimated. Add locally appropriate facade systems: brick/concrete finishes, plaster, shutters, balconies, parapets, rooftop tanks, solar panels, water tanks, gates, boundary walls, shop signs, awnings, stairs, drains and service clutter.

Create a coherent street frontage:
- doors and gates must meet footpaths/approach paths;
- entrances must be discoverable and interactable;
- compound walls and society gates must block/guide movement correctly;
- plazas and malls need parking, drop-off, shop floors and selected interiors;
- hospitals need emergency access and reception/ward/service zones;
- schools/colleges need gates, courtyards and selected halls/classrooms;
- banks and digital-wallet franchises need counters, waiting areas and access/security rules;
- hotels/restaurants need lobbies, dining and service areas;
- homes need distinct room plans and a working safehouse/respawn anchor.

The existing door component is a first interaction prototype only; it does not yet load a real interior or return the player to an exterior anchor. This is a required integration milestone. Every interactable door/gate must either load its assigned interior or show a clear locked/restricted state. Common interiors should be generated/streamed on demand so the city can feel broadly enterable without keeping every room loaded in phone memory.

## 6. Hero, home, GPS and navigation

- Select a **fictional in-game hero home/start property** within a verified Gujranwala neighbourhood; do not expose or assume the founder's private home address.
- The opening sequence starts at this home, with a usable interior, front gate, street frontage and nearby local landmarks.
- Add a live player marker on the world map/minimap, heading/compass, current street/locality label and GPS-style destination marker.
- Navigation must use the actual connected road/footpath graph and access gates, not straight-line distance alone.
- Display remaining route distance and estimated travel time based on the selected travel mode and plausible speed. Recalculate after wrong turns/blocked routes.
- Add Urdu and English navigation prompts/voice packs with subtitles and mute/volume controls. Regional Punjabi voice can be staged after the Urdu voice baseline.
- Show route continuity across bridges, underpasses, flyovers, society gates and rural roads. Do not route through walls, water, railway tracks or restricted properties.

## 7. Vehicles and traffic

### 7.1 Existing car work audit
The repository currently contains:
- a 94-record Pakistan-market discovery catalogue;
- a generation-research JSON with 24 initial generation/variant records;
- research documentation and gallery URL indexes for selected models;
- police-vehicle blockout scenes/scripts for Fortuner, Hilux Revo/single-cab and Suzuki Cultus, Mehran and Wagon R variants.

These are reference catalogues and early police-vehicle blockouts, not a finished civilian car fleet. No final production-grade civilian 3D fleet or complete drivable vehicle system is verified. Existing files must be retained and audited before adding more.

### 7.2 Vehicle categories
Prioritize observed Gujranwala frequency:
- motorcycles, scooters, bicycles;
- Qingqi, passenger rickshaws, loader rickshaws and carts;
- Alto, Mehran, Cultus, Wagon R, Swift, Corolla, Yaris, City, Civic, Vitz, Passo and other locally evidenced cars;
- SUVs/4x4s, pickups, vans, school vans, taxis and ride-hailing vehicles;
- buses, electric buses, minibuses, coaches and trucks;
- loaders, tractors, trailers, agricultural vehicles and construction equipment;
- police, Rescue 1122, fire, municipal and utility vehicles.

### 7.3 Drivable system and traffic AI
Each playable vehicle needs correct scale/silhouette, wheels/pivots, suspension, steering, braking, acceleration, reverse, collision, damage, lights/indicators, horn, engine/road audio, camera, entry/exit, seat/door interaction, fuel/maintenance where relevant, ownership/garage and mobile controls. Traffic needs lane/edge following, turns, junction priority, signals, stopping distance, parking, yielding, pedestrian crossings, congestion and emergency response. Spawn density depends on road class, locality and time-of-day. Avoid traffic teleporting, intersecting geometry or crowd spam.

## 8. NPCs, local language, sound and atmosphere

- Local pedestrians, families, shopkeepers, customers, students, workers, drivers, vendors, guards, traffic wardens, police, medical staff and service workers.
- Daily schedules, destinations, social groups, reactions, queueing, shop interactions, crossing behaviour and believable responses to weather/time/events.
- Urdu speech and signage support; Punjabi ambient dialogue as a later regionally reviewed pack. Dialogue must be original or properly licensed, with consent for any recorded voice.
- Local soundscape: motorcycles, rickshaws, horns, engines, vendors, markets, workshops, birds, weather, footsteps, traffic, public announcements and respectful ambient religious audio. No copied creator-video soundtrack.
- Day/night, dawn/dusk, rain, wet roads, fog, heat haze, storms, seasonal lighting and region-appropriate weather. Audio and NPC density adapt to location/time.

## 9. Institutions and gameplay systems

- Police dispatch, patrols, traffic enforcement, witnesses, reports, evidence, wanted/investigation state, arrest, custody and legal consequences.
- Rescue 1122 callouts, ambulances, fire response, hospital triage/transport and road incidents.
- Jobs and daily life: school/college attendance, office work, delivery, driving, shop work, trade, construction, transport and service jobs.
- Money, bank accounts, ATM, cash, digital-wallet interactions, inventory, purchases, property, rent, utilities, vehicle ownership and maintenance.
- Business ownership, employees, stock, pricing, sales, accounts, profit/loss and permissions.
- In-game phone, map, contacts, calls/messages, camera, navigation, settings and social systems.
- Story missions, side activities, reputation, consequences, saves and player progression.
- Multiplayer and persistent online services only after the offline/solo city loop is stable; server-authoritative economy, inventory, ownership, crime and permissions.

## 10. GTA VI study — principles to learn, not copy

Use public Rockstar gameplay material and reputable hands-on reporting as a design study:
- environmental density and the sense that the world continues beyond the player's immediate focus;
- NPC routines, contextual reactions and emergent street encounters;
- believable traffic, road access, vehicle variety and environmental transitions;
- world navigation, discoverable activities and readable destination feedback;
- character/camera feel, animation continuity and cinematic mission pacing;
- layered police search/investigation and the way witnesses, surveillance, player appearance and vehicle identity can affect pursuit;
- interiors and activities that make locations feel like functional places rather than map icons.

Translate those principles into Gujranwala/Pakistan-specific systems. Do not copy GTA maps, code, assets, characters, dialogue, missions, UI artwork or distinctive protected designs. RAVEN CITY must have its own identity, local behaviour, geography and stories. The public GTA VI material is not a complete technical specification; validate features against released gameplay and credible sources rather than rumours.

Research references:
- Rockstar Games GTA VI official page / trailers / Extended Look: https://www.rockstargames.com/VI
- Rockstar Games “Grand Theft Auto VI: An Extended Look” (27 Aug 2026): https://www.youtube.com/watch?v=tJbzMqJGH4k
- IGN hands-on report on the expanded wanted/search system (27 Aug 2026): https://www.youtube.com/watch?v=LCMjZPWoVUw

## 11. Technical production and quality gates

### Data and tools
- OSM/Geofabrik ODbL attribution and share-alike review; record snapshot date and checksum.
- Official GDA, LG&CD, PMU-LGCDD, PHA, district administration, Punjab Police, Rescue 1122, Health/Education and transit sources.
- Public street imagery/videos only for observation, not asset copying; verify geometry independently.
- Free GIS processing, validation, Godot and Blender workflows. Do not use unclear-license models or photos.

### Runtime architecture
- Stream spatial chunks with overlap and stable IDs.
- Keep world coordinates and local metric coordinates consistent; never compute distance directly in latitude/longitude degrees.
- LODs, instancing, occlusion/culling, collision simplification, navigation graph partitioning, NPC/traffic budgets and asynchronous loading.
- Device-profiled rendering, touch controls, safe areas, UI scaling and offline-first single-player support.
- Future PC/PlayStation adapters remain separate from gameplay-domain logic.

### Acceptance gates
1. Source/data QA: provenance, licence, CRS, extent, topology, geometry validity and confidence.
2. Scene QA: no disconnected roads, missing access links, floating buildings, duplicate bridges or false crossings.
3. Interaction QA: doors, gates, entrances, vehicle entry/exit, destination routing and return anchors work.
4. Simulation QA: traffic, NPCs, police/rescue and time/weather behave without obvious loops or clipping.
5. Mobile QA: import, parse, runtime, controls, frame pacing, memory, thermal and loading tests on Galaxy A17.
6. Founder acceptance: user explores the city from the hero home, reaches priority landmarks and named destinations by road, tests walking/driving/entry/navigation, and records blockers.
7. Only after Gujranwala passes the founder test can detailed production begin for another Pakistani city.

## 12. Strict milestone queue

This is the required order. New requests are appended to the backlog and do not change the active milestone unless the founder explicitly approves a priority change.

| ID | Milestone | Exit condition |
|---|---|---|
| M00 | Repository and existing-work audit | Existing code/data/assets inventoried; duplicates avoided; ledger reconciled |
| M01 | Gujranwala source and POI registry | City inventory, source register, confidence/licence/status fields and named-place disambiguation complete |
| M02 | City extent and geographic base | Boundaries kept distinct; approved playable extent; terrain/water/rail/roads acquired and validated |
| M03 | Full road graph and public realm | Connected road hierarchy, bridges, grade separation, footpaths, crossings, green belts and street furniture layers |
| M04 | District chunks and building fabric | Full agreed Gujranwala coverage, building footprints/heights, street frontage, LOD/streaming |
| M05 | Hero home, player, live map and navigation | Start home, live player marker, destination routing, distance/time and Urdu prompts work |
| M06 | Housing societies and gates | Each scheme/phase/layout/developed area/gate/internal roads verified and playable |
| M07 | Public POIs and institutions | Police, Rescue, hospitals, government, education, finance and other services placed with real access |
| M08 | Civilian vehicle fleet | Generation-accurate original models, drivable physics, audio, entry/exit, garage and mobile controls |
| M09 | Traffic and pedestrian simulation | Believable city traffic and street life with safe mobile budgets |
| M10 | Buildings, doors and interiors | Tiered interior system, accessible entrances, functional destinations and return anchors |
| M11 | Audio, Urdu/Punjabi and environment | Voice, soundscape, weather, day/night and localization QA |
| M12 | Jobs, economy, phone and social life | Core life loop and persistent local saves work |
| M13 | Police, crime, Rescue and consequences | Institution systems integrated into the real city with working dispatch/response |
| M14 | Story and multiplayer | Story campaign plus secure online services after the city loop is stable |
| M15 | Founder Android acceptance | Full agreed Gujranwala slice passes real-device exploration and performance QA |
| M16 | Next-city expansion | Begin detailed next-city production only after M15 acceptance |

### Active task control
At the creation of this roadmap, the latest road-graph refinement workflow has passed CI. The initial repository and existing-vehicle audit plus this roadmap baseline are now committed. **M00 is complete; M01 — Gujranwala source and POI registry — is active.** The first source-backed registry seed and validator are in progress. Do not start M02 implementation until M01's source register, feature inventory, disambiguation and data-quality gates are complete and reviewed. Execute one milestone/task at a time.

## 13. Initial evidence register

- District Gujranwala official important places: https://gujranwala.punjab.gov.pk/important-places
- District Gujranwala official helplines (police, fire, Rescue 1122, DHQ, WASA, GWMC, GDA, PHA): https://gujranwala.punjab.gov.pk/helplines
- Punjab Police Gujranwala SDPO/police-station directory: https://www.punjabpolice.gov.pk/GujranwalaDirectory
- Punjab Police city offices: https://www.punjabpolice.gov.pk/CityPOContacts
- Gujranwala DDMP 2025, health-facility annex and risk-site listings: https://pdma.punjab.gov.pk/system/files/Gujranwala%20DDMP%202025.pdf
- Gujranwala mass-transit tender schedule: https://pma.punjab.gov.pk/system/files?file=Tender+Document_37.pdf
- GDA housing-scheme overview: https://gda.punjab.gov.pk/housing_schemes
- GDA approved private housing schemes: https://gda.punjab.gov.pk/approved-private-housing-scheme?page=0
- PHA Gujranwala parks/green-belt references: https://www.phapunjab.com/agencies/gujranwala
- Gujranwala MC / Ladhewala Warraich planning context (2023–2043): https://pmu-lgcdd.gop.pk/wp-content/uploads/2025/03/02-MC-Gujranwala.pdf
- OpenStreetMap contributors / Geofabrik Pakistan extract: https://download.geofabrik.de/asia/pakistan/

This register is a starting point. Each feature must carry its own source record; a general city directory is not proof of exact geometry or current operating status.

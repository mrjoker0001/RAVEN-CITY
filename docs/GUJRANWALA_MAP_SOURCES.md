# Gujranwala City Map — source and production notes

## Goal
Build the first RAVEN CITY city slice from geographically grounded Gujranwala data. The city is a streamed set of playable districts, not one giant scene. The Android build uses Godot 4 Compatibility renderer and must load only nearby district chunks.

## Verified public sources
- OpenStreetMap Pakistan extract: https://download.geofabrik.de/asia/pakistan/
  - Geofabrik publishes PBF and GeoPackage/Shapefile extracts. Do not bundle the whole Pakistan extract into the Android project. Clip it to the Gujranwala city/nearby playable region on a cloud build pipeline.
  - OSM data is © OpenStreetMap contributors and licensed under ODbL 1.0. Include visible attribution in the game and review ODbL obligations for any publicly distributed derived database.
- Gujranwala district administration, Important Places: https://gujranwala.punjab.gov.pk/important-places
  - Reference for Nishan-e-Manzil, Railway Station, Liaquat Park, Sheranwala Bagh, Gulshan Iqbal Park, Jinnah Park, historic haveli and Brandreth/Sialkoti Gate.
- Punjab Horticulture Authority, Gujranwala: https://www.phapunjab.com/agencies/gujranwala
  - Public park and green-belt reference. Lists registered parks and green belts; useful corridors include GT Road, Chan Da Qila–Nighar Chowk, Aziz Cross Flyover–DC Colony, and Sialkot Road.
- The Urban Unit, Gujranwala City Biodiversity Action Plan (2025): https://urbanunit.gov.pk/Download/publications/Files/27/2025/Gujranwala-CBAP-KA20082025.pdf
  - Reference map for city boundary, green belts, parks and road context.
- Gujranwala Water & Sanitation / solid-waste master-plan map: https://gwmc.com.pk/media/downloads/iswm-master-plan-in-gujranwala-volume-01.pdf
  - Reference for surrounding towns, colonies, canals, distributaries, railway lines and road corridors.
- Punjab Gazette / GDA road classification rules: https://gda.punjab.gov.pk/system/files?file=Punjab-Development-Authority-Landuse-%28Classification-Reclassification-%26-Redevelopment%29-Rules-2021.pdf
  - Reference for named roads and selected road right-of-way classifications.
- Gujranwala Development Authority current projects: https://gda.punjab.gov.pk/projects
  - Current public project list includes Katcha Khiali Road (Karwan Chowk–Sheikhupura Road) and Zainab Hospital Road (Sheikhupura Road–Jinnah Road), Qila Didar Singh–Sheikhupura Road at Ghumanwala, both sides of Upper Chenab Canal from GT Road Bridge near Haji Murad Trust Eye Hospital to the bypass near Wapda Town, and Noorpur Distributary from GT Road to Medical College Gondlanwala Road. Treat these as project corridors, not proof that every segment is complete.
- Current media / visual reference watchlist (research only; not licensed game assets):
  - Satellite Town Market and Dhullay Chowk on-ground video: https://www.youtube.com/watch?v=UBJfevBwJiY
  - Gujranwala city tour and mass-transit construction video: https://www.youtube.com/watch?v=mThrXmUoRC8
  - Dawn report on mass transit design (3 May 2026): https://www.dawn.com/news/1997100/cm-approves-gujranwala-mass-transit-design
  - Dawn report on project inspection and electric bus routes (3 October 2026): https://www.dawn.com/news/2034369/cm-reviews-uplift-projects-in-gujranwala
  - 24News report on initial electric-bus routes (2 October 2026): https://www.24newshd.tv/02-Oct-2026/maryam-nawaz-inaugurates-electric-bus-routes-gujranwala
  - These dated reports/videos are reference snapshots. Re-check latest field footage before modelling a changing construction site or labelling a project operational.

## Real-world visual capture checklist
For every target district, collect multiple views: street-level forward view, both shopfront sides, road width and median, junction geometry, overhead utility cables/poles, sidewalks/drains, building heights/facades, trees, signboards, traffic mix, buses/rickshaws/motorcycles, and night lighting. Record capture date and approximate location. Prefer user-owned footage, openly licensed footage, or written permission for any asset reuse. Public videos/photos may guide original modelling but are not automatically reusable textures.

## Data pipeline
1. Obtain a current OSM extract from Geofabrik.
2. Clip to a deliberately bounded Gujranwala play area; keep surrounding context for roads and streaming boundaries.
3. Export only required layers to compact GeoJSON or a custom binary format: roads, intersections, buildings, water, rail, parks/land-use and POIs.
4. Normalize coordinates to a local metric coordinate system around the city origin. Store source IDs/tags and OSM attribution metadata.
5. Simplify distant geometry, preserve road junction topology, and split data into district chunks.
6. Import chunks into Godot as generated mesh/scene resources. Keep road surfaces, sidewalks, markings, collision, buildings and decoration as separate layers.
7. Validate road connectivity, scale, landmark placement and Android memory/performance before expanding coverage.

## Art and accuracy rules
- OSM geometry gives geographic shape and labels, not photorealistic 3D building appearance. Use it as the placement/footprint layer, then build original Pakistani architectural kits and landmark-specific models.
- Verify signature landmarks from official/public references and field photographs where available. Do not invent exact coordinates or claim a building is a one-to-one replica without reference.
- Never use scraped Google Maps/Earth tiles or unlicensed commercial assets.
- Distinguish verified real-world locations from fictional gameplay interiors and composite buildings.

## First playable area
Prioritize a connected slice around GT Road / Civil Lines / Old Town, then connect Model Town and Satellite Town. Add Gulshan-e-Iqbal Park, railway station, Clock Tower and the old-city gates as recognizable anchors. Extend toward Peoples Colony, DC Colony, Rahwali, Chan Da Qila and Eminabad in later chunks.

 
## Expanded research watchlist (31 December 2026)

### Official / planning / geographic references
- Punjab Local Government & Community Development PMU, Gujranwala land-use and zoning plan portal: https://pmu-lgcdd.gop.pk/gujranwala/
  - Use district land-use classification maps and urban-block maps to cross-check residential, commercial, industrial and settlement patterns. Confirm map coverage/date before treating any boundary as current.
- The Urban Unit, Gujranwala Regional Development Plan project page: https://www.urbanunit.gov.pk/projects/Index/1
  - Covers regional connectivity, agriculture, industry, water/sewerage, solid waste, environment and socio-economic planning.
- The Urban Unit, Gujranwala Regional Development Plan (2021): https://urbanunit.gov.pk/Download/publications/Files/13/2021/Regional%20Developmenet%20Plan%20of%20Gujranwala.pdf
  - Useful maps include regional road hierarchy, railways, land-use/industry distribution and settlements. Planning context only, not a substitute for current street geometry.
- The Urban Unit, Gujranwala City Biodiversity Action Plan (2025): https://urbanunit.gov.pk/Download/publications/Files/27/2025/Gujranwala-CBAP-KA20082025.pdf
  - Useful for municipal boundary context, road labels, canal plantation corridors, green belts, parks and water bodies.
- GWMC, Integrated Solid Waste Management Master Plan: https://gwmc.com.pk/media/downloads/iswm-master-plan-in-gujranwala-volume-01.pdf
  - Useful for city/peri-urban context, settlements, roads, railway, canals and distributaries. Treat its map date and scale as historical planning evidence.
- Geofabrik Pakistan OpenStreetMap extract: https://download.geofabrik.de/asia/pakistan/
  - Record the actual extract timestamp used for every build; do not assume today's data is present in an older artifact.
- OpenStreetMap copyright and attribution: https://www.openstreetmap.org/copyright
  - Preserve attribution and assess ODbL obligations for distributed derived databases.

### Street-level / creator research references
These are observational references for layout, street furniture, shopfronts, vehicles and atmosphere. They are NOT reusable game textures/assets unless the rights holder grants permission.
- Jahangir Vlogs — Peoples Colony → GT Road → Satellite Town Market rainy bike ride: https://www.youtube.com/watch?v=50-DeCti_ZQ
- Jahangir Vlogs — Palm City via Eminabad Road drive and related route videos: https://place.tube/channel/UCPAJ8Cf7YvNjl4mUOkPvpLQ
- Roaming Around City — Wapda Town to Khiali city drive (handle shown as @RoamingAroundCity): https://natokhd.com/video/wapda-town-to-khiali-gujranwala-live-city-drive-%D9%88%D8%A7%D9%BE%DA%88%D8%A7-%D9%B9%D8%A7%D8%A4%D9%86-%D8%B3%DB%92-%DA%A9%DA%BE%DB%8C%D8%A7%D9%84%DB%8C-%D8%AA%DA%A9/Z99hs0Vbb8I
- Avenue Walker — Kacha Fatomand, main chowk, vegetable/fish/dry-fruit markets and sweet shops (28 Nov 2026): https://place.tube/video/lULIhZ-mYeI
- Avenue Walker — Sialkoti Gate, Phatak Gate, Old Gujranwala, traditional bazaars and bike market (recorded 10 June 2026): https://www.youtube.com/watch?v=GgDFMtaMAhg
- Avenue Walker — Tehsil Road bike-repair market and old streets (recorded 26 Sep 2026): https://www.youtube.com/watch?v=A3hceV64rN4
- Avenue Walker — Fareed Town and Chicher Wala neighbourhood walk (12 Dec 2026): https://place.tube/video/C_TD2bK0U0k
- Avenue Walker — Deep Inside Gujranwala Old Town (5 Dec 2026): https://place.tube/video/nonoIv2SFwU
- Explore pk — Gujranwala aerial/drone tour and named modern landmarks: https://www.youtube.com/watch?v=HNt7QHD-QII
- MR.WALKER — Faisal Road 4K walking tour: https://flybyfeed.com/video/aSHdTnu0Q4
- Existing local reference — Satellite Town Market / Dhullay Chowk: https://www.youtube.com/watch?v=UBJfevBwJiY
- Existing local reference — Gujranwala city tour / mass-transit construction: https://www.youtube.com/watch?v=mThrXmUoRC8

### Research interpretation rules
1. A vlog is a time-stamped sample of one route and camera path, not a complete or authoritative city map. Cross-check locations against OSM and official planning sources.
2. Record creator, exact URL, recording date (if stated), route/places, camera type, weather/time and observed details. If recording date is unknown, mark it unknown; do not substitute upload date.
3. Use drone footage for broad block/landmark relationships; walking footage for facade/shopfront/signage/sidewalk details; driving footage for road widths, medians, junctions and traffic flow.
4. Never infer exact dimensions, hidden street connections, building interiors or current construction status from a single video. Mark uncertain items for verification.
5. Do not model private homes as identifiable replicas. Use aggregated facade patterns or permissioned references; avoid retaining identifiable bystanders, vehicle plates or private details.
6. Recreate assets from observations; do not rip video frames, music, logos, textures or creator footage into the game without permission/licensing.

## Data confidence and change control
Every mapped feature or asset should carry provenance metadata in the source dataset or companion manifest:
- `source_id`, `source_name`, `source_url`, `source_license`
- `observed_or_updated_at` (date/time where known)
- `confidence`: verified / corroborated / provisional / fictional
- `geometry_status`: source geometry / manually corrected / artist-authored
- `notes` and `review_required`

Confidence meanings:
- **Verified:** supported by current authoritative data or multiple independent, consistent references.
- **Corroborated:** supported by two or more credible sources, but not directly field-verified.
- **Provisional:** plausible evidence exists, but location/shape/date needs checking.
- **Fictional:** intentionally invented for gameplay; never present it as a real-world feature.

Keep source datasets separate from artist-authored assets. Never overwrite source geometry silently. Store edits as explicit corrections with reason/date. Keep a dated source manifest for every generated city build so it can be reproduced.

## Production focus and acceptance gates
1. **Geographic truth first:** obtain a current OSM extract, expand beyond the tiny prototype rectangle only after confirming a sensible Gujranwala urban boundary, and include surrounding context for road/canal/rail links.
2. **Map validation:** verify coordinate reference, scale, north orientation, road connectivity, railway/canal alignment, building-footprint placement and named POIs against planning maps and independent references.
3. **Playable central slice:** prioritize a connected GT Road / Civil Lines / Old Town area. Do not call the city map complete while only a 0.02° x 0.02° prototype tile is imported.
4. **Visual dressing:** use original Pakistani building kits and locally grounded street props after base geometry is correct. OSM footprints do not provide photorealistic facades.
5. **Mobile performance:** split into district chunks; use LODs, instancing/batching, simplified collision and distance-based NPC/traffic simulation. Measure on the target Android device before raising density.
6. **Quality reporting:** every milestone reports geographic coverage, source dates, feature counts, known gaps, import/build status, device-test status and next blocker. Never report an untested build as working.

## Current known blocker (31 December 2026)
GitHub Actions OSM builder run #3, attempt 2, completed with failure in about seven seconds and exposed no job steps in the returned job record. This does not prove the Python/GIS script itself failed. The generated GeoJSON artifact remains unconfirmed. Investigate runner/workflow failure and obtain a successful artifact before claiming the map has been imported or validated.


## Official boundary and structure-plan datasets (verified 31 December 2026)
- PMU-LGCDD Gujranwala planning portal: https://pmu-lgcdd.gop.pk/gujranwala/
  - The page exposes a downloadable district Google Earth KMZ named `District Gujranwala.kmz`: https://pmu-lgcdd.gop.pk/Land_Use_Plan/LUP_KML/District_Gujranwala.kmz
  - It also links Municipal Corporation Gujranwala and other local-government land-use/urban-block maps. Treat the KMZ as a district planning reference; inspect its internal layers and coordinate reference before using any feature as the municipal game-world boundary.
- PMU-LGCDD, Site Development Zone Structure Plan of MC Gujranwala & MC Ladhewala Warraich (2023–2043): https://pmu-lgcdd.gop.pk/wp-content/uploads/2025/03/02-MC-Gujranwala.pdf
  - Map includes MC boundary variants (2013 and 2019), urban growth boundary, existing built-up area, road hierarchy, railway, water bodies, parks, settlements, land-use categories and proposed structure-plan roads. The document indicates MC Gujranwala plan notification dated 29 April 2024.
  - Important: proposed structure-plan roads and zones are planning proposals, not proof of constructed roads. Keep proposed and existing networks in separate layers.
- PMU-LGCDD, District Gujranwala Land Use & Zoning Plan report: https://pmu-lgcdd.gop.pk/wp-content/uploads/2025/03/District-Gujranwala-Land-Use-and-Zoning-Plan-Report.pdf
  - Includes the MC Gujranwala land-use classification map and district-level zoning/transport context. The MC map legend identifies MC boundary versions 2013 and 2019, EBA boundary, PUSP boundary and tehsil/district boundaries.
- PMU-LGCDD Planning Support System: https://pmu-lgcdd.gop.pk/portal/
  - Web GIS layer catalogue includes urban-block and land-use categories, primary/secondary/local roads and bridges/flyovers. Use as a cross-checking/visual inspection source; do not assume all displayed layers can be bulk-exported or reused.
- Punjab Urban Land Systems Enhancement (PULSE) map: https://lis.pulse.gop.pk/
  - Indicative property-line visualisation only. Its own disclaimer says it is not for legal boundary use; never treat parcel lines as authoritative game geometry.

### Boundary selection policy
The game world needs a playable geographic coverage boundary, not a legal cadastral boundary. Keep these concepts separate:
1. District Gujranwala boundary — broad regional context only.
2. Municipal Corporation Gujranwala boundary — official local-government reference, with dated 2013/2019 variants in planning maps.
3. Established Built-up Area (EBA) — built-up footprint, distinct from administrative boundary.
4. Urban Growth Boundary / Site Development Zone — planning horizon/proposals, not necessarily current construction.
5. RAVEN CITY playable streaming boundary — a game-production choice that may include road/canal approaches beyond the municipal boundary.

Do not select one of these as the game's definitive extent until the KMZ and structure-plan map layers have been inspected and reconciled with current OSM geometry. Preserve source boundary versions as separate layers and label their dates. Do not silently merge MC 2013, MC 2019, EBA, PUSP or proposed growth boundaries.

### New geographic data acquisition task
- Download the official district KMZ in the cloud build environment and retain the original file plus a checksum and retrieval timestamp.
- Inspect all KML folders/layers, names, descriptions, feature counts and coordinate bounds before conversion.
- Convert only suitable geometry layers to GeoJSON using a documented tool/version (e.g. GDAL/OGR); preserve original KML attributes and source-layer names.
- Compare the MC boundary variants and EBA against the OSM built-up footprint. Flag disagreements for review rather than auto-correcting.
- Keep the official planning geometry as a reference overlay; use OSM/current field references for detailed roads/buildings. Planning maps are not a replacement for street-level OSM geometry.


## Planning Support System layer catalogue (verified 31 December 2026)
Official PMU-LGCDD Planning Support System: https://pmu-lgcdd.gop.pk/portal/
The public web-GIS page exposes a useful layer catalogue for cross-checking the Gujranwala base map. Visible categories include:
- **Land use / urban fabric:** residential, approved housing schemes, existing settlements, katchi abadis, rural settlements/villages, commercial, disposal sites, educational institutions and private educational institutions.
- **Proposed transport:** bypass/ring road, farm-to-market road, road widening and structure-plan road.
- **Boundaries / other features:** Established Built-Up Area (EBA), MC 2019, mauza, khasra, state land and union council boundaries.
- **Transportation:** railway line, road network, motorway, primary, secondary, local and no-type roads, plus bridges/flyovers.
- **Planning tools:** zoning analysis, Google POI, coordinate and KML inputs.
Use this catalogue to create a layer-by-layer comparison checklist. The page's presence of a layer does not by itself establish that the layer is downloadable, current, or licensed for redistribution. Do not automate extraction or bundle its data without confirming access and reuse terms.

### How these layers map to RAVEN CITY
- Use EBA and MC 2019 as separate reference overlays; compare them with MC 2013 from the published structure plan where available.
- Use the road network and railway as existing-transport candidates, then validate against OSM and current local observations.
- Keep bypass/ring-road, road-widening and structure-plan-road proposals in a separate planned_transport layer, never in the drivable road graph until verified constructed.
- Use existing settlements, housing schemes and land-use classes to guide district zoning and building-density estimates; do not use land-use colour polygons as building footprints.
- Use bridge/flyover layers as landmark candidates and check their current existence/status before modelling.

## Latest workflow status (31 December 2026)
- Run #5 (52959942747) and run #6 (52960265490) both failed within approximately 7–8 seconds. Their job records exposed steps=null, and the log download endpoint returned 404. This points to a failure before useful step-level diagnostics are available; it does not establish that the GIS scripts failed.
- The current branch head is commit fa2773a6d3178f198523b08ca651d712c057b009. The KMZ inspector now records KML document/folder hierarchy, geometry types, coordinate counts and geographic bounds in its manifest.
- No successful KMZ manifest, GeoJSON, or Actions artifact has yet been confirmed. Do not report a generated map as ready until a run completes and the artifact is inspected.


## Founder-approved world-map scope and boundary research (31 December 2026)

### Pakistan world and first detailed city
- RAVEN CITY is one connected Pakistan world map. Gujranwala is the first high-detail playable city inside its real position in Pakistan; it is not a detached miniature map.
- The Pakistan-wide geographic layer will preserve the country's real outline, provinces/administrative regions, major terrain, rivers, coastline, deserts, mountain systems, highways and major settlements. Areas not yet developed to street level remain lower-detail geographic context, not fabricated detailed cities.
- Gujranwala's detailed playable extent is a city-scale production boundary. Do not accidentally use the full 2,433 sq km district as if it were the municipal city. District and tehsil geography remain wider surrounding context and may be streamed at lower detail until separately developed.
- Initial detailed-city boundary candidate: the current/most recent Municipal Corporation Gujranwala boundary from the official PMU-LGCDD structure-plan materials, cross-checked against the 2013 MC boundary, Established Built-up Area (EBA), Urban Growth Boundary/PUSP and the 2015 JICA/GWMC city and peri-urban outlines. Do not finalize the candidate until the source geometries have been inspected and reconciled. Preserve each dated boundary as its own layer.
- The playable streaming extent may include a measured surrounding buffer for approach roads, canal/rail connections and transition to peri-urban/rural context. This buffer is a game coverage decision, not a claim about the municipal boundary.

### Additional authoritative map evidence
- JICA / Government of Punjab / City District Government Gujranwala, *Integrated Solid Waste Management Master Plan in Gujranwala*, Draft Final Report, Volume 1 (September 2015): https://gwmc.com.pk/media/downloads/iswm-master-plan-in-gujranwala-volume-01.pdf
  - The opening location map explicitly distinguishes the red peri-urban boundary, green city boundary and black dashed district boundary. It depicts surrounding colonies/settlements, GT Road/N-5, Pindi Bypass, named arterial roads, Upper Chenab Canal, Lohianwala Distributary and the north-south railway corridor. It is a valuable historical spatial-reference map, not a current cadastral boundary or street-level geometry source.
- The Urban Unit, *Gujranwala City Biodiversity Action Plan* (2025): https://urbanunit.gov.pk/Download/publications/Files/27/2025/Gujranwala-CBAP-KA20082025.pdf
  - Contains a city-boundary/MC-boundary context map, park buffers and population-density mapping, plus city green-space and water-body inventories. Use it to guide land-use density and green-space cross-checks; its map is not a substitute for building footprints or road centerlines.
- PMU-LGCDD Gujranwala planning portal: https://pmu-lgcdd.gop.pk/gujranwala/
  - Publicly lists the District Gujranwala KMZ and the MC Gujranwala structure-plan map/report. The district KMZ is not itself the municipal boundary. The 2023–2043 MC Gujranwala & MC Ladhewala Warraich structure-plan materials distinguish dated MC boundary variants, existing built-up area, urban-growth/planning boundary, transport hierarchy, water/rail and proposed roads. Proposed roads must stay out of the existing drivable network until construction is independently verified.
- Punjab LG&CD district page: https://lgcd.punjab.gov.pk/district-gujranwala
  - Identifies Metropolitan Corporation Gujranwala and separate local governments including Kamoke, Wazirabad, Nowshera Virkan and Qila Dedar Singh. This reinforces the need to distinguish the central municipal city from the wider district and its other settlements.
- District Gujranwala administration profile: https://gujranwala.punjab.gov.pk/district_profile
  - Reports a district area of 2,433 sq km and 577 villages/revenue estates in its published profile. This is district context, not the area of the municipal city.

### Boundary and density implementation decisions
1. Keep separate GIS layers for national/provincial/district/tehsil/local-government boundaries, MC boundary versions, EBA, urban-growth/peri-urban references and the game's streaming boundary.
2. Use the MC boundary candidate for high-detail city coverage only after reconciliation. Keep adjacent built-up settlements and approach corridors in a separate peri-urban streaming ring.
3. Derive building/road density from mapped footprints, land-use and corroborated observation; do not uniformly fill empty land or extrapolate dense urban fabric into agricultural/outskirts areas.
4. Keep existing roads, railway, canals and water bodies separate from proposed structure-plan roads and future development areas.
5. Preserve WGS84 source geometry and provenance; transform to a local metric coordinate system only for game-mesh construction and distance calculations.
6. Satellite imagery is a reference for validation and land-cover interpretation only unless its licence explicitly permits redistribution. The shipped map must use appropriately licensed vectors and original game art.

### Builder update
- `tools/build_gujranwala_osm.py` now supports a reviewed Osmosis `.poly` boundary via `GUJRANWALA_OSM_POLYGON`, while preserving the original tiny bbox as an explicitly labelled fallback prototype.
- The builder records extent name, method, boundary source/confidence and the actual polygon envelope in source metadata. It refuses a missing/empty polygon and validates bbox ordering.
- No full-city polygon is configured yet. The existing core tile remains a prototype until official planning geometries have been acquired, inspected and reconciled. Do not claim full-city map coverage from this code change.


## Official Planning Support System boundary-export lead (31 December 2026)
- Public PMU-LGCDD Planning Support System: https://pmu-lgcdd.gop.pk/portal/ . Its visible layer catalogue explicitly includes **MC 2019 Boundaries**, **Established Built-Up Area (EBA) Boundaries**, mauza, khasra and union-council boundaries, plus railway, road hierarchy, bridges/flyovers and a **KML** input/export tool area.
- This is a stronger vector-acquisition lead than tracing the SDZ PDF: the portal may expose the MC 2019 polygon or allow a KML export after selecting District Gujranwala and the relevant local government. The public page alone does not prove that the MC 2019 layer can be downloaded in bulk, that export is enabled for anonymous users, or that the resulting data may be redistributed.
- Acquisition procedure for the next GIS session: use the portal's jurisdiction selectors for Gujranwala / Metropolitan Corporation Gujranwala; inspect MC 2019 and EBA separately; determine whether its KML tool exports selected layer geometry (not merely user-drawn coordinates); save the original export unchanged; record retrieval time, visible layer name, selected jurisdiction, portal terms and SHA-256; inspect geometry bounds and compare against the notified 2023–2043 SDZ map and the Punjab LG&CD existing/proposed corporation map.
- Do not use the EBA polygon as a substitute for MC 2019, or the proposed Metropolitan Corporation extent as the existing Municipal Corporation extent. Keep each as a separate evidence layer. If portal export is unavailable or terms are unclear, request the MC 2019 GIS/KML/Shapefile directly from PMU-LGCDD / MC Gujranwala rather than scraping private endpoints.
- PMU portal page: https://pmu-lgcdd.gop.pk/portal/ . Official local-government listing identifies Metropolitan Corporation Gujranwala separately from other district councils/municipal committees: https://lgcd.punjab.gov.pk/district-gujranwala .


### PSS portal interaction finding — do not mistake KML analysis input for a layer export (31 December 2026)
- The live PSS page's public text confirms the MC 2019 and EBA layers are listed in the map catalogue. It also shows separate Coordinate, Area and KML analysis tools, plus a workflow that asks the user to draw/mark locations before proceeding with analysis. This does **not** establish that the KML tool exports the selected MC 2019 boundary layer; it may instead accept or create a user-drawn analysis boundary.
- Therefore, do not automate a KML download based only on the visible KML tool label, and do not treat a user-drawn polygon as official MC geometry. The layer may still be viewable in the map, but public page text does not reveal a documented bulk-download/export URL, layer service endpoint, or redistribution permission.
- Current verified finding: MC 2019 and EBA are distinct listed layers. Current unverified finding: any vector export capability, source dataset URL/service, geometry vintage metadata and reuse terms. Next lawful route is a documented portal export if the UI explicitly exports the selected source layer, or a direct request to PMU-LGCDD / MC Gujranwala for the MC 2019 GIS/KML/Shapefile and its metadata/licence.
- Portal references: https://pmu-lgcdd.gop.pk/portal/ ; Gujranwala plan portal lists the district KMZ and separate MC/local-government planning resources: https://pmu-lgcdd.gop.pk/gujranwala/ .

## Additional boundary evidence and safe fallback (31 December 2026)

### Newly verified official planning index
- The PMU-LGCDD Gujranwala planning page lists the district KMZ separately from Municipal Corporation Gujranwala planning resources: https://pmu-lgcdd.gop.pk/gujranwala/ .
- The official PMU-LGCDD public upload index lists `02-MC-Gujranwala.pdf` (41 MB, dated 27 March 2025) alongside separate district, MC Kamoke, MC Qila Dedar Singh and urban-settlement plans: https://pmu-lgcdd.gop.pk/wp-content/uploads/2025/03/ .
- The MC Gujranwala SDZ PDF is described as the 2023–2043 Site Development Zone Structure Plan. Its map legend explicitly separates MC Boundary 2013 from MC Boundary 2019, and also depicts proposed planning zones and transport. This is a strong official cartographic cross-check, but the PDF itself is not yet an acquired GIS vector layer. Do not digitize a boundary from a screenshot and call it official GIS geometry.
- The PDF URL could not be retrieved by the current web/file download environment during this session. Its 41 MB listing is verified; local PDF inspection, page extraction, vector-layer inspection and georeferencing have NOT been performed.

### Independent OSM administrative-context lead
- Geocode Earth’s OSM-derived place record identifies OSM relation 16108369 as **Gujranwala City Tehsil**, tagged administrative boundary, admin_level 7 / subdistrict, and cites an ECP Gujranwala MC image as its source: https://spatial.demo.geocode.earth/explore/place/osm/relation%3A16108369 .
- This is a useful independent lead for the City Tehsil administrative context, but it is **not verified as the Municipal Corporation Gujranwala 2019 boundary**. Keep it in a separate city_tehsil_reference layer if geometry is later obtained. Do not use it as the MC boundary or final game-playable boundary.
- OSM's Gujranwala city node (place=city) is only a point, not a municipal polygon: https://spatial.demo.geocode.earth/explore/place/osm/node%3A60907763 .

### Urban extent cross-check
- The Urban Unit's 2025 Gujranwala City Biodiversity Action Plan describes the city as having an approximate geographical area of 300 km² and publishes a municipal-boundary location map: https://urbanunit.gov.pk/Download/publications/Files/27/2025/Gujranwala-CBAP-KA20082025.pdf .
- Treat the approximate 300 km² figure as broad city-context evidence only. It does not replace a dated MC boundary polygon, and the map's scale/print geometry must be inspected before any georeferencing.
- A separate GHSL-based urban-centre analysis reports 56 km² of built-up area in 2020; this is a different definition (continuous dense built-up footprint), not a competing municipal area: https://sprawlmap.org/trends/pakistan/punjab/gujranwala/geographic-context.html .

### Boundary acquisition decision
1. Preferred: obtain the actual MC 2019 boundary GIS/KML/Shapefile plus metadata and reuse terms from PMU-LGCDD or Metropolitan Corporation Gujranwala.
2. Secondary: use an explicitly documented PSS export only if the exported object is demonstrably the selected MC 2019 source layer, not a user-drawn analysis polygon, and terms permit use.
3. Cross-check: inspect the official 2025 MC SDZ PDF and Urban Unit 2025 map; if the PDFs can be obtained, inspect their embedded vector/raster structure and georeference only as a provisional cartographic reference with control points and documented error.
4. Independent context: obtain OSM relation 16108369 only as City Tehsil reference, not as MC 2019.
5. Game boundary: after the municipal evidence is reconciled, define a separate playable streaming buffer that includes necessary road/canal/rail approaches without changing real-world scale.

No official MC 2019 vector, candidate polygon, audited .poly, full-city OSM extract or Godot Android test has been produced by this evidence update.

### Official data-request contacts (verified 31 December 2026)
- **Metropolitan Corporation Gujranwala:** the Punjab LG&CD Gujranwala Division directory lists phone **055-9230096** and email **mcg.gujranwala@gmail.com**: https://lgcd.punjab.gov.pk/Gujranwala_Division . This is the most direct municipal contact for requesting the MC 2019 boundary GIS/KML/Shapefile and its metadata/reuse conditions.
- **PMU-LGCDD / Punjab Spatial Planning Authority:** official contact page lists **(042)-99202313-14**, Shaheen Complex, Egerton Road, Office 605, Lahore, and an email link at https://pmu-lgcdd.gop.pk/contact-us/ . Ask for the GIS/data custodian for the Gujranwala MC 2019 layer in the PSS and the downloadable planning datasets.
- **LG&CD Department Public Information Officer:** official contact page lists **042-99214320** and **lgcd.dept@gmail.com**: https://lgcd.punjab.gov.pk/contact_us . Use this as an information-request route if the municipal/PMU route does not respond; request the data or a written explanation of access procedure and any fee/licence.
- These contacts have been recorded for a future request only. No email or phone call has been sent by RAVEN CITY in this session.


## Urban Unit HMIS — additional Gujranwala infrastructure layers (31 December 2026)

The public HMIS metadata now confirms several useful dated layers:
- Built-up 2023-24: satellite-derived urban and rural settlement extents across the province.
- Urban Expansion: Gujranwala included for 1995, 2005, 2015, 2022 and 2023; described as contiguous built-up extents derived from multi-date high-resolution satellite imagery and manually refined.
- Water supply lines: Gujranwala included in the 2016-24 layer.
- Sewerage lines: Gujranwala included in the 2016-24 layer.
- Railway track (2014-16) and railway station (2015-16) layers are listed in the metadata. Treat these as historical references requiring current-status cross-check, not guaranteed current infrastructure.
- Public metadata references: https://ict.urbanunit.gov.pk/web_hmis_v3/MetaData.php and https://ict.urbanunit.gov.pk/web_hmis_v3/metadata.php
- Important limitation: the metadata proves the layer descriptions and listed coverage, not that vector downloads or commercial reuse are publicly available. The GIS viewer's KML panel is an upload/input tool, not verified source-layer export. Do not scrape undocumented/private endpoints or use the indicator Download column as proof of GIS geometry download.
- Source research register: docs/GUJRANWALA_IMAGERY_RESEARCH_2026-12-31.md


### Urban Unit HMIS MC boundary layer — PLGA 2019 (additional evidence, 31 December 2026)
- Public HMIS v2 spatial metadata explicitly lists **MC boundary — PLGA 2019** and defines it as city administrative limits under the Local Government Department's Local Government Act 2019: https://ict.urbanunit.gov.pk/web_hmis_v2/public/metadata .
- HMIS v3 user manual documents the GIS viewer's formal administrative-boundary overlays, including MC (PLGA 2019), plus DHA/Cantonment/WADA special jurisdictions: https://ict.urbanunit.gov.pk/web_hmis_v3/Assets/manuals/user_manual_hmis.pdf (sections 11.2–11.3).
- This is a stronger source lead for the correct boundary class than built-up extents or City Tehsil geometry. However, metadata/manual documentation does not prove that Gujranwala's polygon is downloadable, identify the actual feature geometry/CRS/accuracy, or grant redistribution rights. The viewer's KML tool is documented as upload of user geometry, not export of the official MC layer.
- Next: test the documented HMIS viewer's normal UI for selecting Gujranwala and any explicit official-layer download/export control. If none exists, request the Gujranwala MC PLGA 2019 feature, CRS, vintage, accuracy and written commercial-game reuse terms from The Urban Unit/PMU. Do not reverse-engineer private endpoints or draw a substitute boundary and label it official.


## PLGA 2025 / 2026 demarcation supersession check (31 December 2026)

- New legal review found that Punjab has enacted the **Punjab Local Government Act 2025** (Punjab Gazette, 20 October 2025). Section 6 requires Government to demarcate local areas by Gazette order; section 7 provides the current local-government classification framework. This means the earlier MC PLGA 2019 layer is important historical/reference evidence but must not automatically be treated as the current legal boundary for a game shipping after the 2025 Act.
- LG&CD's current website lists a dedicated **Demarcation Notifications Under PLGA 2025** page, and the page's district index explicitly includes **Gujranwala**. The department's Rules page lists the Punjab Demarcation, Classification and Naming of Local Areas Rules 2025 dated 26 December 2025. The exact Gujranwala 2025 notification file, authenticated map/geometry, and effective date/transition status were not retrieved in this pass.
- The older 5 November 2019 Gujranwala demarcation order is publicly indexed as Gujranwala_8.pdf. It records Metropolitan Corporation Gujranwala as local area number 09100, with 2017-census population 2,477,375, and identifies constituent revenue estates/census blocks. This is valuable for historical cross-check and administrative provenance, but it is not proof that those limits remain the current 2026 boundary after PLGA 2025.
- The official 2025 MC Gujranwala & MC Ladhewala Warraich structure-plan PDF still depicts MC Boundary 2019 as a separate mapped layer, alongside MC 2013, EBA and planning boundaries. It is a planning/cartographic reference, not proof that the 2019 boundary remains the operative post-PLGA-2025 jurisdiction.
- **Acquisition gate revised:** before selecting the playable administrative boundary, retrieve and reconcile (1) Gujranwala's PLGA 2025 demarcation notification and authenticated map, (2) any applicable 2025/2026 amendment/corrigendum or transition order, (3) the prior PLGA 2019 demarcation order/map, and (4) current municipal/tehsil/cantonment special-jurisdiction limits. Ask LG&CD/Deputy Commissioner/MC for the native GIS feature and written commercial redistribution terms if no vector is published.
- Do not label any 2019 polygon as current without checking the 2025 Gazette/notification. Do not infer a current polygon from a scanned map or use a hand-drawn KML as official geometry. Keep legal boundary, historical boundary, built-up extent, and game streaming buffer as separate layers.

Official references:
- Punjab Local Government Act 2025 (Gazette, 20 Oct 2025): https://lgcd.punjab.gov.pk/system/files/PLGA_2025.pdf
- LG&CD Demarcation Notifications Under PLGA 2025 (district index includes Gujranwala): https://lgcd.punjab.gov.pk/node/889
- LG&CD Rules (includes Demarcation, Classification and Naming of Local Areas Rules 2025, dated 26 Dec 2025): https://lgcd.punjab.gov.pk/Rules
- Older Gujranwala PLGA 2019 demarcation order: https://lgcd.punjab.gov.pk/system/files/Gujranwala_8.pdf
- Gujranwala 2019 succeeding-local-government chart: https://lgcd.punjab.gov.pk/system/files/Gujranwala_10.pdf
- 2025 MC structure plan (cartographic cross-check only): https://pmu-lgcdd.gop.pk/wp-content/uploads/2025/03/02-MC-Gujranwala.pdf


### KartaView prototype probe result — run #34 (31 December 2026)
- Workflow run #34 (ID 53017432588) completed successfully. The metadata-only KartaView probe queried four sample points within the existing tiny prototype bbox [74.17,32.15,74.19,32.17], with no request errors.
- Result: **0 photo features and 0 unique sequences** returned for those four sample points. This is only a small sample smoke test; it does not prove that KartaView has no coverage elsewhere in Gujranwala or even elsewhere in the prototype bbox.
- The artifact contains an empty metadata GeoJSON and a coverage report with the request parameters, timestamp, zero counts and limitations. No photo files or image URLs were downloaded.
- Artifact ID 18350803710; size 13,568,886 bytes; SHA-256 64ba4d7e5434a64ef02e8a8e54ef3713c578d507802a846f89373350d54c30be; expires 30 January 2027.
- Run URL: https://github.com/mrjoker0001/RAVEN-CITY/actions/runs/53017432588


## Current PLGA 2025 Gujranwala demarcation — Gazette and corrigendum (31 December 2026)

### Legal source discovered
- LG&CD's official **Demarcation Notifications Under PLGA 2025** index lists Gujranwala: https://lgcd.punjab.gov.pk/node/889 .
- The Gujranwala order is **SOR(LG)5-1/2026(Gujranwala)** dated **2 March 2026**, published as **Punjab Gazette Notification 35 of 2026** on **4 March 2026**, under sections 6(1) and 8 of the Punjab Local Government Act 2025.
- A Gazette-formatted copy with the Punjab Gazette masthead, notification number and full order text was retrieved from this mirror: https://therealtimeofficial.com/wp-content/uploads/2026/07/Demarcation-Notification-under-PLGA-2025-GUJRAWALA_Revised.pdf . This is a mirror, not an official LG&CD-hosted PDF. The official index confirms Gujranwala is listed, but its direct linked file could not be independently resolved in this pass. Obtain an authenticated official copy before legal reliance.
- A corrigendum dated **25 March 2026**, published in the Punjab Gazette on **30 March 2026**, corrects selected revenue-estate populations and the totals for Khiali Town, Aroop Town and Peoples Town. The mirrored PDF includes the corrigendum on its final pages. The machine-readable transcription uses corrected values, not the original March 4 figures.
- Machine-readable research transcription: `godot/data/gujranwala_plga_2025_demarcation.json`. Tests: `tests/test_gujranwala_plga_2025.py`. The dataset is a Gazette text transcription only; it contains no coordinates, CRS or boundary polygons.

### Three Town Corporations for Gujranwala city
The Gazette identifies three distinct urban local areas:
- **Town Corporation Khiali Town** — 19 revenue estates, 42 Union Councils, corrected Gazette population total 1,039,575.
- **Town Corporation Aroop Town** — 25 revenue estates, 38 Union Councils, corrected Gazette population total 945,186.
- **Town Corporation Peoples Town** — 22 revenue estates, 35 Union Councils, corrected Gazette population total 918,911.
- Combined Gazette totals: 66 revenue-estate entries, 115 Union Councils and 2,903,672 population. Do not assign a population reference year unless confirmed from the authenticated notification/data source.
- The same District Gujranwala order separately names Municipal Corporation Kamoke, Municipal Committees Qila Dedar Singh, Nowshera Virkan, Tatlay Aali, Sadhoki, Nokhar and Wahndo, plus Tehsil Councils Nowshera Virkan, Gujranwala Sadar and Kamoke. These are district-level local-government units, not all part of Gujranwala's continuous urban city footprint.

### Important mapping interpretation
- The current legal framework is not one single "Metropolitan Corporation Gujranwala" polygon by default. The three Town Corporation revenue-estate groupings are separate local areas under the PLGA 2025 order.
- For RAVEN CITY, keep each Town Corporation as a separate legal administrative layer. A combined playable city/urban agglomeration may be derived only after the actual estate and Town Corporation geometries are obtained and checked for contiguity, gaps, enclaves and special jurisdictions.
- Do not assume the three local areas are one contiguous polygon, and do not use their population sum as a city-area or boundary substitute.
- Cantonment / special jurisdictions, historical MC 2019 boundary, established built-up area, 2015 JICA city/peri-urban outlines and game streaming buffer must remain separate layers.
- The 2015 JICA/GWMC location map remains useful historic context for GT Road/N-5, railway, Upper Chenab Canal, Lohianwala Distributary and surrounding settlements, but is not a current legal boundary: https://gwmc.com.pk/media/downloads/iswm-master-plan-in-gujranwala-volume-01.pdf .

### Geometry acquisition status
- The Gazette lists complete revenue estates and populations but does not supply a polygon, map geometry, CRS, coordinate accuracy or GIS download link.
- The official LG&CD division-wise demarcation maps index is available at https://lgcd.punjab.gov.pk/node/605 . A Gujranwala-specific 2025 map/vector has not yet been acquired or verified from that page.
- Next: request the authenticated 2026 Gazette notification and official revenue-estate/Town Corporation boundaries (SHP/GeoPackage/GeoJSON/KML), including source cadastral identifiers, CRS, accuracy, version and commercial redistribution terms. Request 2019 MC geometry separately as historical comparison.
- Until geometry is obtained, keep the current OSM bbox prototype unchanged; do not expand to the 3-Town-Corporation footprint based only on estate names.



### Additional official revenue-estate and mouza map references (31 December 2026)
- LG&CD's official **Tehsil Council Sadar Gujranwala** PDF map is issued by the Deputy Commissioner / Demarcation Officer Gujranwala. It depicts tehsil and district boundaries, individual mouza boundaries, roads, Cantonment Board, and proposed/existing municipal jurisdictions. Its printed scale is 1 inch = 2 km. It is a valuable historical/administrative cross-check, but its map legend includes older Metropolitan Corporation / Municipal Committee / Town Committee categories; it is not verified as the PLGA 2025 three-Town-Corporation map. Source: https://lgcd.punjab.gov.pk/system/files/Tehsil%20Council%20Sadar%20Gujranwala.pdf .
- The same official map names many mouzas that can help reconcile Gazette spellings and local geography (including Arup, Nandipur, Lohian Wala, Abdal, Sango Wali, Chak Jagna, Jandiala Baghwala, Rattoki, Ado Rai, Chian Wali, Eminabad and Thatha Panj Hattan). Names alone do not define geometry.
- LG&CD's official Division Wise Demarcation Maps index is https://lgcd.punjab.gov.pk/node/605 . It lists a Gujranwala Division entry; a current PLGA 2025 Gujranwala three-Town-Corporation map has not yet been acquired from the index.
- Punjab Urban Land Systems Enhancement (PULSE) public GIS portal: https://lis.pulse.gop.pk/ . It is based on Mussavie maps and exposes a public map interface, but its own disclaimer states the displayed property lines are indicative only and must not be used as legal boundaries. The visible portal requires login for complete parcel details and does not establish a public downloadable MC/Town Corporation boundary layer. Use only as a visual/research lead, never as legal boundary evidence.
- Pakistan Bureau of Statistics explains that mauza/urban-area maps were procured from Boards of Revenue / Local Government, census-block boundaries were digitized for Census 2023, and its GIS inventory includes administrative and census boundary layers. This is a strong route to ask PBS/Revenue for the relevant mauza geometry, but does not mean the shapefiles are openly downloadable or commercially reusable: https://www.pbs.gov.pk/gis/ .
- Punjab Disaster Management Authority's Gujranwala District Disaster Management Plan 2025 includes district/tehsil/mouza, QH/PC and Cantonment context plus rivers/nullahs and hazard references. Use it for broad hydrology and risk-context QA only; it is district-scale and not the Town Corporation legal polygon: https://pdma.punjab.gov.pk/system/files/Gujranwala%20DDMP%202025.pdf .
- Do not georeference these maps and label the output as current official PLGA 2025 geometry. They may support a separately documented provisional reference layer after scale/control-point QA, but the actual 2026 revenue-estate/Town Corporation vector remains the acquisition target.


### Corrigendum sequence clarification (31 December 2026)
- The final mirrored Gazette PDF's 30 March 2026 page is headed: **“TO BE SUBSTITUTED BEARING NOTIFICATION OF EVEN NUMBER DATED 14.03.2026”**. It then records a 25 March 2026 corrigendum to Gazette Notification 35 of 2026. This indicates that the 25 March text is a substituted version associated with an earlier corrigendum dated 14 March 2026.
- The 14 March version was not located in this research pass. The JSON transcription uses the later 25 March substituted text, but the legal sequence should be confirmed by obtaining both versions from LG&CD. The updated data file records this unresolved sequence explicitly.


### Official Punjab Planning Support System GIS layers (31 December 2026)
- Located the Punjab Local Government & Community Development Department PMU's public Planning Support System portal: https://pmu-lgcdd.gop.pk/portal/ .
- Its published layer catalogue explicitly lists **Established Built-Up Area (EBA) Boundaries, MC 2019 Boundaries, Mauza Boundary, Khasra Boundary, State Land, Union Council Boundary**, plus railway line, road network classes (primary/secondary/local), motorway and bridges/flyovers. It also exposes land-use classes including public buildings, parks/open spaces, canals, rivers, nullahs, railway stations, transport terminals and water bodies.
- This is a stronger official GIS acquisition/visual-QA lead than a static PDF because the portal exposes named administrative, built-up and transport layers. However, the page inspection did not reveal a documented public FeatureServer/WFS endpoint, direct downloadable boundary file, data dictionary or reuse licence. Do not reverse-engineer undocumented services or claim that any layer has been downloaded.
- The portal's MC layer is explicitly **MC 2019**, not the current three Town Corporations notified under PLGA 2025. It can be requested/used as a historical comparison layer only. EBA and mauza layers are distinct and must not be substituted for legal Town Corporation polygons.
- Updated official data request should ask PMU-LGCDD for the Gujranwala area export of MC 2019, EBA, mauza, UC and transport layers, plus layer vintage, CRS, accuracy, metadata and written permission for commercial redistribution in a game. Current PLGA 2025 Town Corporation and revenue-estate geometries remain separately required.
- The public portal is interactive and may need a department account for data export. No login, export, scraping or external contact was performed in this research pass.


### PMU Gujranwala 2023–2043 land-use and zoning report — detailed review (31 December 2026)
- Official report: https://pmu-lgcdd.gop.pk/wp-content/uploads/2025/03/District-Gujranwala-Land-Use-and-Zoning-Plan-Report.pdf
- Official Gujranwala landing page: https://pmu-lgcdd.gop.pk/gujranwala/ . It separately lists the district plan, MC Gujranwala structure-plan map, urban-settlement plans and the district KMZ.
- The report identifies itself as the District Gujranwala Land Use & Zoning Plan (2023–2043), approved/notified under the Punjab Local Governments Land Use Plan Rules 2020. Its MC Gujranwala land-use classification map is Consultant 2023 material.
- Critical boundary caveat: the report explicitly states that the MC Gujranwala boundary notified in 2013 was used for its calculations. Its EBA includes land both inside and outside that MC boundary. Therefore neither the report's MC outline nor its EBA is a current PLGA 2025 Town Corporation polygon.
- Useful map content: the MC classification map depicts the dense urban core, surrounding rural settlements/agricultural land, roads, railway, canals, nullahs and administrative boundaries. The report separately includes MC land-cover comparison maps for June 1992 and June 2022, growth/accessibility analysis, and the 2023–2043 proposed structure-plan road map.
- The report says the land-use base map was prepared by heads-up digitisation of open-source satellite imagery and GIS analytics; data collection includes administrative boundaries, notified areas/government lands, housing schemes, water bodies/high-transmission lines, listed roads and EBA. It describes QField field survey and 1–2% stratified-random verification sampling. Treat these as the consultant's stated method, not proof that every feature is survey-grade or suitable for game redistribution.
- Planning proposals (future road widening, structure roads, bypass/ring roads, zones) must remain separate from existing drivable roads and built assets. Existing road geometry should be cross-checked with current OSM/field evidence.
- The report's published urban-block table groups “MC Gujranwala (including Ladhewala Warraich)” for one summary. Preserve this as the report's planning aggregation only; do not merge distinct administrative/legal units in RAVEN CITY.
- The official landing page links a separate 41 MB MC Gujranwala PDF: https://pmu-lgcdd.gop.pk/wp-content/uploads/2025/03/02-MC-Gujranwala.pdf . It is a planning-map source, not yet validated as an open vector dataset or reusable game asset.
- No PDF map was georeferenced or converted into game geometry in this research pass. No vector export, GIS endpoint or reuse permission was established. Add these documents to the official data request with a request for native source geodatabase/vector layers, map control/CRS/accuracy, layer dates and written commercial game-use rights.


### PBS map-product price schedule and PMU district KMZ discovery (31 December 2026)
- PBS official GIS page explains that mauza/urban-area maps are sourced from Boards of Revenue/Local Government and updated with Revenue/Local Government staff; it also documents Census 2023 rural/urban block digitisation and administrative/census layers. https://www.pbs.gov.pk/gis/
- PBS public Data Dissemination schedule lists private soft-copy rates: Mouza/Deh Map A3 PKR 900; Tehsil/Taluka map showing Revenue Estates (Arch E) PKR 4,500; Urban Area Master Map (A1/Arch E) PKR 3,600. These are map-product prices, not confirmed prices for GIS vector datasets or commercial-use licences. Confirm current rates, Gujranwala coverage, digital format, CRS and reuse rights before any purchase. https://www.pbs.gov.pk/data-dissemination/
- PMU-LGCDD's official Gujranwala page exposes a direct public download link for `District_Gujranwala.kmz`: https://pmu-lgcdd.gop.pk/Land_Use_Plan/LUP_KML/District_Gujranwala.kmz . The download could not be fetched in this execution environment, so its contents, date, coordinate reference, feature classes and legal status remain uninspected. It is a district planning KMZ lead, not presumed current city/Town Corporation geometry. Landing page: https://pmu-lgcdd.gop.pk/gujranwala/
- The same official landing page separately lists a District Land Use Plan PDF and urban settlement / MC structure-plan PDFs, including MC Gujranwala. The linked District Land Use Plan PDF was password-gated in the online PDF viewer during this inspection; no extraction was performed.
- Acquisition priority: first request free/open native vector exports and metadata from PMU-LGCDD / LG&CD; PBS rate-card maps are a possible low-cost fallback for boundary cross-check only. Do not spend user funds or buy raster map sheets without explicit approval, and do not treat map-product prices as a licence to redistribute derived data in a commercial game.


### Free Pakistan administrative GeoJSON lead — PakGeoJSON (1 January 2027)
- Located PakGeoJSON, an independent open-data project that offers downloadable GeoJSON for Pakistan at country, province, division, district, tehsil and Union Council levels. Its About page states that downloadable GeoJSON is licensed CC BY 4.0 and that the data are derived from Pakistan Census geography and related public datasets; it is not a Government of Pakistan/PBS portal. Sources: https://pakgeojson.online/ ; https://pakgeojson.online/about ; https://pakgeojson.online/union-councils .
- The public map reports 5,884 Union Councils nationally and provides regional filters/download links. A Gujranwala-specific UC geometry file has not yet been downloaded, inspected, hashed or compared with the Gazette's three PLGA 2025 Town Corporation lists. Do not claim that the UC polygons represent the 2025 Khiali, Aroop or Peoples Town boundaries.
- Potential use: free, CC BY 4.0 licensed provisional geometry for cross-checking settlement/jurisdiction patterns and identifying candidate urban UC polygons. Before use, inspect its source lineage, vintage, CRS, topology, Gujranwala feature count and names; reconcile each candidate with official PLGA 2025 revenue-estate/UC lists. Preserve it as a third-party reference layer with attribution, not legal authority.
- The PBS Data Dissemination page also distinguishes standard non-confidential maps published for general download (free) from specifically classified assets including block maps/shapefiles/geo-coordinates and customized map products. Therefore the free PBS portal/reports can support research, but no assumption is made that PBS will provide its underlying boundary shapefiles free. Source: https://www.pbs.gov.pk/data-dissemination/ .
- No payment, account registration, external contact or purchase was made. Zero-budget policy remains in force.


### PakGeoJSON Gujranwala-specific pages identified (1 January 2027)
- Search indexing identifies a Gujranwala City Tehsil page: https://pakgeojson.online/tehsils/gujranwala-city-tehsil and a separate Gujranwala District page: https://pakgeojson.online/districts/gujranwala-district . The provider says its downloadable GeoJSON includes administrative levels down to Union Councils and is licensed CC BY 4.0; it is independent and not affiliated with PBS/Government.
- This confirms the provider has distinct city-tehsil and district records/pages, useful for keeping municipal/city, tehsil and district concepts separate. It does not prove the Gujranwala City Tehsil polygon equals the 2025 Khiali/Aroop/Peoples Town union or the desired playable city footprint.
- The map page's UC download route is not accessible to the current web retrieval tool, and the exact data asset URL, Gujranwala feature records, polygon coordinates, CRS and source vintage remain uninspected. No GeoJSON file has been downloaded or hashed. Keep this as a candidate acquisition lead only.
- Next validation when the file is retrievable: inspect feature properties and geometry; filter Punjab → Gujranwala Division → Gujranwala District → City Tehsil; list all contained UC names/IDs; compare them with the Gazette's three Town Corporation UC lists and check the district's other tehsils separately. Preserve provider attribution and do not label this geometry as current PLGA 2025 legal boundary without official corroboration.
- The older OCHA UC archive remains excluded from commercial use pending licence clarification (CKAN record explicitly says “No License Provided”): https://ckan.rimes.int/dataset/adminbdy-shapefile .


### Additional free geodata candidate review — pak-geodata and OCHA tehsil polygons (1 January 2027)
- Reviewed the public `sohaibbinmohsin/pak-geodata` repository and its Gujranwala city-area file: https://github.com/sohaibbinmohsin/pak-geodata/blob/main/data/areas/punjab/gujranwala.json .
- The Gujranwala file contains named area/place records with point coordinates (latitude/longitude), aliases and categories; it does **not** contain polygon rings or administrative boundaries. It is useful only as a candidate place-name/centroid cross-check layer, not as the city extent or a street/building map. Repository README lists 156 Gujranwala areas; the raw file's geometry schema is point-only.
- Its `LICENSE-DATA` distinguishes ODbL 1.0 for OpenStreetMap-derived geographic data and CC BY 4.0 for NGA/GeoNames and UN OCHA-derived toponymic records. The project describes the app/map as a Produced Work and requires attribution; any future use must retain per-record upstream source distinctions and comply with the applicable data licence. Source: https://github.com/sohaibbinmohsin/pak-geodata/blob/main/LICENSE-DATA and https://github.com/sohaibbinmohsin/pak-geodata/blob/main/ATTRIBUTION.md .
- Separately identified the Pakistan COD-AB dataset: OCHA/WFP administrative levels ADM0–ADM3, with 577 tehsil polygons; source geometry was created 2 September 2022 and reviewed 27 September 2024. A public GeoJSON ZIP is catalogued by UWM Libraries/HDX. Source: https://geodiscovery.uwm.edu/catalog/hdx-a64d1ff2-7158-48c7-887d-6af69ce21906 .
- A 2026 R package `pkmapr` embeds country/province/district/tehsil MULTIPOLYGON GeoPackages derived from OCHA/HDX and exposes Gujranwala district filtering. Its package code is GPL-3; that package-code licence is **not** itself a data licence. Source: https://abdullahumer1101.github.io/pkmapr/ and https://abdullahumer1101.github.io/pkmapr/reference/get_tehsils.html .
- Licence status needs reconciliation before commercial ingestion: the RIMES CKAN record for the Pakistan COD-AB archive explicitly says “No License Provided”, while a separate secondary licence register reports CC BY-IGO for COD-AB. Do not treat the older OCHA UC archive and the 2022 COD-AB dataset as the same dataset, but do not ship either until the exact resource's terms are verified. Sources: https://ckan.rimes.int/en_GB/dataset/pakistan-subnational-administrative-boundaries and https://atlas.theknowledgefactory.org/sources .
- The COD-AB geometry has not yet been downloaded or inspected in this project. Even if acquired, a 2022–2024 tehsil polygon is a historical tehsil-level candidate only; it is not the 2026 PLGA three-Town-Corporation union, not the legal city footprint, and not automatically the full playable urban extent.
- Zero-budget acquisition remains mandatory. No paid access, purchase, account creation or external contact was made.


### geoBoundaries Pakistan ADM3 alternative — licensing and vintage caveat (1 January 2027)
- Identified geoBoundaries gbOpen Pakistan ADM3 as another free candidate for tehsil-level multipolygons. The published Pakistan layer is described as 554 features and approximately 2017 vintage; it is not the same as the 2022 OCHA COD-AB 577-tehsil dataset. Sources: https://www.geoboundaries.org/ and https://orionterrametrics.com/data/pakistan/boundaries/pakistan-administrative-boundaries-adm3-6yqm .
- geoBoundaries states gbOpen boundary licences vary by source and can include ODbL, CC BY or CC BY-SA; individual boundary metadata must be checked for the exact `licenseDetail`, `licenseSource`, source and reference year. Do not assume blanket CC BY 4.0 or commercial compatibility without checking the PAK ADM3 record. Source: https://www.geoboundaries.org/ and https://cran.r-project.org/web/packages/geobounds/refman/geobounds.html .
- A third-party example points to a direct PAK ADM3 GeoJSON URL, but no file has been downloaded or validated here. The geometry is an older tehsil-level candidate only, not current PLGA 2025 Town Corporation geometry. Do not ingest until exact metadata/licence, feature identity, CRS, topology and source vintage are verified.


### geoBoundaries gb80 status and Pakistan ADM3 provenance (1 January 2027)
- Rechecked the live geoBoundaries API documentation: the current API snapshot was gb80 when checked (30 December 2026), with 719 metadata records. The published change list specifically identifies Pakistan ADM2 as updated; it does not identify PAK ADM3 among the gb70→gb80 geometry/metadata updates. Source: https://www.geoboundaries.org/api .
- geoBoundaries documents the current endpoint pattern as /api/current/gbOpen/PAK/ADM3/ and requires checking per-layer boundaryYearRepresented, boundarySource, boundaryLicense, licenseDetail, licenseSource, and download URL. The direct API response was not retrievable in this environment. Its GitHub release repository contains LFS pointers for the PAK ADM3 GeoJSON and metadata (GeoJSON object size 9,172,490 bytes; SHA-256 pointer OID cc18531b0b955d11bfe5875f6cf680a57c86bfde7d96be1ebba716906a529388), but the actual object could not be downloaded/inspected here.
- A third-party catalogue identifies the PAK ADM3 geometry as 554 units representing 2017 and reports ODbL 1.0, with source attributed to Pathways Data Pvt Ltd / PBS Census geography. Treat these as secondary provenance/licence claims until confirmed against the geoBoundaries metadata JSON and source record. Source: https://orionterrametrics.com/data/pakistan/boundaries/pakistan-administrative-boundaries-adm3-6yqm .
- A separate geoQuery mirror also reports 554 ADM3 features and explicitly says licence is not recorded; it therefore does not independently establish ODbL. Source: https://docs.geoquery.org/about/data/boundaries/gb-pak/ .
- The old 2017, 554-unit ADM3 candidate is not current legal municipal geometry and predates PLGA 2025 demarcation. Do not use it to derive the three Town Corporation boundaries. Do not ingest until primary per-boundary licence and attribution evidence are obtained and geometry is inspected.
- geoBoundaries gbOpen terms permit source-specific CC BY 4.0-compatible or ODbL layers, with attribution; ODbL carries database share-alike obligations. Source: https://www.geoboundaries.org/api and https://www.geoboundaries.org/ .

### COD-AB licence evidence cross-check (1 January 2027)
- UWM's HDX catalogue record confirms public GeoJSON resource links and COD-AB v01 dates: geometry created 2 September 2022, valid for humanitarian use from 9 September 2022, reviewed 27 September 2024; 577 ADM3 tehsils. Source: https://geodiscovery.uwm.edu/catalog/hdx-a64d1ff2-7158-48c7-887d-6af69ce21906 .
- HDX's own data-licence guidance says CC BY-IGO permits sharing/adaptation for any purpose including commercial use, subject to attribution, licence link and change indication. Source: https://centre.humdata.org/ufaqs/data-licenses/ .
- A secondary source-specific licence register identifies Pakistan COD-AB v01 as CC BY-IGO and commercial-use permitted, while the RIMES mirror still labels the same dataset No License Provided. Sources: https://atlas.theknowledgefactory.org/sources and https://ckan.rimes.int/en_GB/dataset/pakistan-subnational-administrative-boundaries .
- Therefore CC BY-IGO is a plausible HDX licence route, but the conflicting RIMES metadata means the exact Pakistan resource's own HDX metadata/licence field and included terms must be checked before incorporation. Do not treat a generic HDX licence policy or third-party registry alone as definitive resource-level permission.
- Direct GeoJSON download attempt from the UWM-linked HDX resource failed in this environment; no COD-AB file/hash/CRS/topology inspection was completed. Keep as an acquisition candidate only.


### Pakistan COD-AB direct GeoJSON acquisition route and automated audit (1 January 2027)
- Found a direct public GeoJSON ZIP download on EduSpatia's Pakistan administrative-boundaries data page: https://eduspatia.com/media/datalibrary/PAK_admin_boundaries/download/PAK_ADM3_tehsils_geojson.zip . The page identifies the dataset as WFP/OCHA COD-AB v01, valid from 9 September 2022 and reviewed 27 September 2024; it lists 577 ADM3 tehsils, WGS 84 / EPSG:4326, and CC BY-IGO. It provides a source credit: World Food Programme (WFP) and OCHA, Pakistan - Subnational Administrative Boundaries (COD-AB), version v01, valid from 9 September 2022, HDX dataset cod-ab-pak. Sources: https://eduspatia.com/knowledge-centre/data-library/administrative-boundaries/pakistan/ and https://data.humdata.org/dataset/cod-ab-pak .
- This is a public third-party mirror/download route for the WFP/OCHA source, not a current PLGA municipal boundary and not a legal description of the city. The source date means later-created tehsils or boundary changes may not be present.
- Initial local container download failed, but a GitHub Actions runner later acquired and audited the same public ZIP successfully; see the audit result below.
- Added `tools/audit_pakistan_codab.py` to validate ZIP CRC, inspect GeoJSON FeatureCollections, count geometry types, record bounds/invalid geometries/property keys, and extract features whose parent district is Gujranwala. It fails closed if no GeoJSON layer or no Gujranwala parent-district match is found. The script explicitly labels output as historical tehsil reference only.
- Added `.github/workflows/audit-pakistan-codab.yml`, triggered by changes to the acquisition workflow/script, manual dispatch or monthly schedule. It downloads the free archive, records SHA-256, installs Shapely, runs the audit and uploads the original archive plus report/subset as a 30-day GitHub Actions artifact; no source data is committed automatically.
- Source attribution/conditions: credit WFP and OCHA, link the CC BY-IGO licence, state any changes (e.g. district-only extraction), and do not imply endorsement. Keep original source archive unchanged in the artifact.
- Next gate: inspect successful workflow artifact and confirm the Gujranwala tehsil names, P-codes, polygon validity, bounds and CRS. Compare as historical tehsil context only against Gazette's three 2026 Town Corporations. Still require current revenue-estate/Town Corporation geometry before defining the city playable extent.


### COD-AB tehsil archive acquired and audited successfully (1 January 2027)
- GitHub Actions run: https://github.com/mrjoker0001/RAVEN-CITY/actions/runs/53024172268 — completed success. Source ZIP downloaded from EduSpatia and audited; artifact ID 18353843631. A labelled district-only extract and metadata were committed to this branch.
- Original ZIP: 3,902,350 bytes; SHA-256 `ecbea7cdd6a4775c3f22d6948446c3120c58cd16c03347b403abe691c88263fc`. ZIP CRC test passed.
- Source layer `PAK_ADM3_tehsils.geojson`: 577 features; 568 Polygon + 9 MultiPolygon; zero empty geometries and zero invalid geometries under Shapely validity checks. WGS84 GeoJSON bounds: [60.8785974, 23.6946831, 77.8339671, 37.0894239]. Properties include ADM0–ADM3 names/P-codes, source area, centres and validity metadata.
- Gujranwala parent-district selection returned four ADM3 features:
  - Gujranwala — PK60901; source/geodesic area 862.88730752 / 862.887308 km²; bounds [73.9519402, 31.9751593, 74.4225752, 32.3297634].
  - Kamoke — PK60902; 675.7256635 / 675.725647 km²; bounds [74.0841687, 31.8206082, 74.5588012, 32.1700821].
  - Nowshera Virkan — PK60903; 876.24412359 / 876.244150 km²; bounds [73.7937725, 31.8209199, 74.1765383, 32.1806365].
  - Wazirabad — PK60904; 1204.97576009 / 1204.975755 km²; bounds [73.6764192, 32.1386083, 74.2341640, 32.5562575].
- All four selected geometries passed Shapely validity checks; geodesic areas computed with WGS84 ellipsoid agree with source area_sqkm to rounding precision.
- Committed files:
  - `godot/data/reference/historical/gujranwala_codab_tehsil_context.geojson` — four historical tehsil polygons only.
  - `godot/data/reference/historical/gujranwala_codab_tehsil_context_metadata.json` — source hash, source vintage, licence, geometry QA, four P-codes, areas and bounds.
  - `godot/data/reference/historical/README.md` — WFP/OCHA attribution and strict use limitations.
- This layer is historical COD-AB v01 (valid from 2022-09-09; reviewed 2024-09-27), not current PLGA 2025 Khiali/Aroop/Peoples Town Corporation geometry, not a legal city boundary and not the full playable city footprint. Keep it as low-detail historical administrative context only.
- Workflow utility/script and workflow now include geodesic area/bounds reporting and automatic commit of the labelled extract to the working branch. The workflow's source ZIP and report remain in a 30-day artifact.
- Next: compare the historical Gujranwala tehsil polygon and P-codes with the 2026 Gazette's 115 UC / 66 revenue-estate records only as a cross-check. Continue seeking authenticated current Town Corporation/revenue-estate vectors. Do not use this layer to expand full-city OSM extraction.


### COD-AB reference regression gate added (1 January 2027)
- Added `tests/test_gujranwala_codab_reference.py` to assert the four expected Gujranwala-district P-codes/names, parent hierarchy, source vintage/licence labels, non-empty valid Polygon geometries, and agreement between source areas and WGS84 geodesic areas.
- Added the test and reference data paths to `.github/workflows/build-gujranwala-osm.yml` so the normal GIS test suite runs whenever the historical context data or test changes.
- Workflow run 53024383586 reached the `Test GIS utilities` step and it completed successfully; the rest of the existing OSM prototype workflow was still running at the time of this update. This is not a full-city map validation or Android/Godot runtime test.


### Official PMU-LGCDD district KMZ acquired and inspected (1 January 2027)
- The existing OSM prototype workflow run 53024383586 completed successfully: https://github.com/mrjoker0001/RAVEN-CITY/actions/runs/53024383586 . All build steps passed except the KartaView metadata probe, which was skipped. The artifact is ID 18354301797, 13,570,839 bytes, SHA-256 `e6f551d5f39b0ba397d93bbcda0e0035b883617ac6d2740a42da4bad98c42ddf`; downloaded archive hash matched GitHub's artifact digest.
- The workflow successfully retrieved the PMU-LGCDD-linked KMZ from https://pmu-lgcdd.gop.pk/Land_Use_Plan/LUP_KML/District_Gujranwala.kmz . KMZ size 14,680,684 bytes; SHA-256 `7705430b6cf6a4bd473efd5e5c57b85b873a306b51920589e2e565211f32a0bd`.
- Structural inspection found one KML document containing a single `GroundOverlay`, zero Placemarks and zero vector polygon candidates. The overlay references a 8,998 × 5,998 pixel JPEG planning sheet. Its KML LatLonBox is north 32.44743191357937, south 31.70636684868564, east 74.86342694016736, west 73.75730275453627 (WGS84 bounds).
- The sheet title is “Site Development Zone (SDZ) Structure Plan of District Council Gujranwala (2023–2043)”. Its legend depicts District Boundary, Tehsil Boundary, MC Boundary (2013), MC Boundary (2019), military/cantonment/DHA and other notified areas, existing land use and proposed zones/roads. This is a district-council planning overlay, not the current PLGA 2025 Khiali/Aroop/Peoples Town Corporation union and not the playable city boundary.
- The image can serve as historical planning/visual cross-check only. It is not a vector GIS source; do not digitize legal boundaries from this image or treat the KML image bounds as city extent. Redistribution/reuse permission for the planning sheet remains unverified; do not ship it as a game asset until terms are established.
- The same run rebuilt the existing OSM prototype: 961 features, 5,526 coordinate pairs, 34 non-empty 1 km UTM43N chunks. Configured selection remains bbox [74.17, 32.15, 74.19, 32.17]; geometry extends beyond due complete-way retention. Validation passed structurally, but this is still a tiny prototype tile, not full-city coverage or geographic completeness.
- KartaView metadata probe was skipped. No Sentinel-2 raster imagery was downloaded; catalogue entries remain footprint/inventory metadata only.
- No current PLGA 2025 vector boundary was acquired. Full-city OSM extraction remains blocked pending a trustworthy, licensed playable extent. No payment, external contact, main merge, Godot runtime test or Android device test occurred.


### PakGeoJSON Gujranwala City Tehsil candidate reviewed (1 January 2027)
- PakGeoJSON has a dedicated Gujranwala City Tehsil administrative page: https://pakgeojson.online/tehsils/gujranwala-city-tehsil . Its About page (last updated May 2026) describes an independent open-data project, not affiliated with Government/PBS, with boundary/census data derived from Pakistan Census geography and related public datasets. It states downloadable GeoJSON is CC BY 4.0 and requests PakGeoJSON attribution: https://pakgeojson.online/about .
- The page/catalogue reports national coverage of 4 provinces, 38 divisions, 157 districts, 650 tehsils and 5,884 UCs. This is a useful candidate for historical/census administrative cross-check and possible geometry acquisition, but its page did not expose a retrievable direct GeoJSON asset URL in this research session. The page itself was not accessible to the web opener; no geometry was downloaded or inspected.
- Treat the Gujranwala City Tehsil polygon, if later acquired, as the project's independent census/admin reference only. It is not demonstrated to equal the three Town Corporation areas notified under PLGA 2025 in March 2026. Do not use it as the current legal city boundary or as the full playable urban footprint without an explicit crosswalk and source-vintage validation.
- PakGeoJSON cautions that its census/boundary figures are for reference and directs users to verify critical figures with PBS. No game data has been ingested from this source yet.
- A separate official LG&CD 2015 notification lists historic urban UCs of the then Municipal Corporation Gujranwala and rural UCs of District Council Gujranwala: https://lgcd.punjab.gov.pk/system/files/UCDCGujranwala.pdf . This is a names/list notification dated 16 February 2017, not a boundary geometry file, and is based on the 2015/earlier delimitation framework. It is useful only as a historic name cross-check; it predates the PLGA 2025 three-Town-Corporation demarcation and must not be treated as current UC geometry.
- Licence decision: PakGeoJSON's stated CC BY 4.0 is promising for commercial use with attribution, but the exact Gujranwala geometry's vintage, feature properties, geometry validity and correspondence to current local-government units still need direct file inspection before incorporation.


### PBS 2023 GIS layers and PLGA 2025/2026 authenticated-map route (1 January 2027)
- Rechecked the official PBS Geography/GIS page: https://www.pbs.gov.pk/gis/ . PBS states that it has digitized administrative/census layers including National, Provincial, Divisional, District, Tehsil, QH/STC, PC/TC, Mauza, Urban Area and Blocks; it also states that police-jurisdiction, Union Council and ward/Neighbourhood Council layers have been digitized on demand for public departments. PBS says Mauza/urban-area maps were procured from Boards of Revenue/Local Government and census blocks were digitized for Census 2023.
- Important limitation: the PBS page is a description of GIS capability and layer holdings, not a free public vector download catalogue. The PBS Data Dissemination page lists priced map products (including Mouza, Tehsil/revenue-estate and Urban Area Master Maps). Because the project has a strict zero-payment rule, do not order these products. Sources: https://www.pbs.gov.pk/gis/ and https://www.pbs.gov.pk/data-dissemination/ .
- Official Punjab Gazette, Punjab Local Government (Delimitation of Union Councils) Rules 2026, Notification No. SOR(LG)8-8/2025, dated 11 February 2026: https://lgcd.punjab.gov.pk/system/files/UC_Rules_2026_compressed.pdf . Rules 6(2)-(3) require the Deputy Commissioner to coordinate and provide local-area details, census block codes and copies of authenticated local-government maps showing clear boundaries to the Delimitation Committee. Rule 8 requires preliminary UC delimitation with a map; Rule 12 provides for final UC lists with maps; Rule 13 says copies may be obtained from the District Election Commissioner against a per-page fee. The legal text therefore identifies DC/delimitation records as the authoritative map route, but any fee-based copy is excluded under zero-payment policy.
- The official LG&CD notifications index lists 2026 entries for both “Notification - UCs in Local Governments under PLGA 2025” and “Notification - Demarcations under PLGA 2025”: https://lgcd.punjab.gov.pk/notifications . The division-wise demarcation maps index also lists Gujranwala Division: https://lgcd.punjab.gov.pk/division-wise-demarcation-maps . Search indexing confirms the Gujranwala Gazette order is No. SOR(LG)5-1/2026(Gujranwala), dated 2 March 2026, but the accessible results in this pass did not expose a downloadable Gujranwala vector or authenticated map file.
- An indexed copy of the March 2026 Gujranwala order surfaced on Scribd, but it is not an official source and reports population totals that differ from the corrected figures already transcribed in the project's Gazette notes. Do not use that mirror to overwrite the existing corrected Gazette transcription or population records. It is a lead to locate the official PDF only.
- PakGeoJSON's own About page confirms the project is independent (not affiliated with Government/PBS), its administrative/census data derive from Pakistan Census geography and related public datasets, and downloadable GeoJSON is stated to be CC BY 4.0 with attribution: https://pakgeojson.online/about . Search indexing exposes its Gujranwala City Tehsil page and national counts, but no direct downloadable asset URL or feature metadata was retrievable. The candidate remains unacquired and unvalidated; do not import or equate it to current PLGA 2025 Town Corporations.
- No new geometry, boundary coordinates or city extent were acquired in this research pass. Do not expand the tiny OSM prototype bbox. Next free route: keep tracing publicly indexed official 2026 map attachments and open PBS census geography downloads; separately attempt a direct file retrieval for PakGeoJSON without undocumented endpoint probing. No payments, account creation, external contact or scraping of undocumented services.


### Overture Maps free cloud dataset candidate and bounded prototype audit (1 January 2027)
- Identified Overture Maps Foundation's official open GeoParquet distribution. Data is hosted on public Amazon S3 and Azure Blob Storage, partitioned by theme/type, with monthly release catalog via STAC. The official Python CLI can stream only a requested WGS84 bounding box to GeoJSON/GeoParquet; no API key or paid account is required. Sources: https://github.com/OvertureMaps/data and https://docs.overturemaps.org/getting-data/cloud-sources/ and https://docs.overturemaps.org/getting-data/overturemaps-py/ .
- Useful types: `building` for footprints; `segment` and `connector` for transport graph. Official docs describe segments as traversable path center-lines and connectors as junction points. Sources: https://docs.overturemaps.org/guides/buildings/ and https://docs.overturemaps.org/guides/transportation/ .
- Licensing: Overture buildings theme is ODbL because it includes OSM and compatible additional sources; transportation is ODbL because it includes OSM, enhanced by TomTom and other sources. Preserve `© OpenStreetMap contributors, Overture Maps Foundation` attribution and assess ODbL share-alike obligations before distributing any derivative database. This is compatible with commercial use only when those obligations are met. Sources: https://docs.overturemaps.org/guides/buildings/ , https://docs.overturemaps.org/guides/transportation/ and https://docs.overturemaps.org/attribution/ .
- Quality caveat: Overture says many global building footprints use ML-derived sources with lower precision, especially in the Global South. Therefore Gujranwala footprints must be checked against OSM, planning references and street/aerial observations; do not assume every footprint is survey-accurate. Source: https://docs.overturemaps.org/guides/buildings/ .
- Added `tools/acquire_gujranwala_overture_prototype.py` and `.github/workflows/audit-gujranwala-overture.yml`. The workflow downloads only the existing 0.02° central-city prototype bbox (74.17,32.15,74.19,32.17), for building/segment/connector, then reports feature counts, geometry types, invalid/empty geometries, WGS84 bounds, file sizes and SHA-256. It uploads a 30-day artifact and does not commit data automatically. This is a source-comparison experiment only, not full-city extraction or boundary selection.
- Workflow run: https://github.com/mrjoker0001/RAVEN-CITY/actions/runs/53026210264 . Record final status and artifact details after completion; do not claim data acquisition succeeded until the run and artifact are inspected.
- Separately reviewed official Punjab PBS Spatial Insights (https://psi.pbos.gov.pk/), which describes Census 2023 data mapped from administrative geography down to blocks. It is a visualization gateway; no direct free vector download was established. PBS GIS confirms digitized Mauza, Urban Area and Census Block layers, but PBS's dissemination policy classifies block maps/shapefiles/geo-coordinates and lists charges for map products. Do not assume those layers are openly downloadable; no paid acquisition.
- Official LG&CD's PLGA 2025 demarcation index lists Gujranwala and the division-wise map index lists Gujranwala Division, but indexed content still does not expose a current downloadable vector boundary. The official 2022 Gujranwala demarcation PDF includes a DC letter stating authenticated urban/rural maps were enclosed; it is historical 2022 evidence only, not current PLGA 2025 geometry. Sources: https://lgcd.punjab.gov.pk/node/889 , https://lgcd.punjab.gov.pk/division-wise-demarcation-maps , https://lgcd.punjab.gov.pk/system/files/MCOR_Gujranwala.pdf .
- No full-city boundary acquired. Keep the existing tiny prototype bbox unchanged; Overture sample cannot be treated as a playable-city boundary. No payment, external contact, main merge, Godot runtime test or Android test.


### Overture prototype acquisition completed and inspected (1 January 2027)
- First bounded Overture workflow run completed successfully: https://github.com/mrjoker0001/RAVEN-CITY/actions/runs/53026210264 . Artifact ID 18354317710; 1,140,846 bytes compressed; SHA-256 `1924987ece923f85ed5d1319888e414cd2f004c0a664c6a0f9723d5b65b946a2`. Original ZIP contained three GeoJSON layers and a QA report (9,434,969 bytes uncompressed; use per-file sizes below).
- Exact bbox queried: [74.17,32.15,74.19,32.17] WGS84, the same existing prototype rectangle only. Overture returned:
  - Buildings: 13,508 Polygon features; 0 empty; 0 invalid; 7,390,183 bytes; SHA-256 `8b4773a894c8aee425cf93bbe567482da9330003a4061d86376f792b3cd8ec7c`.
  - Transportation segments: 1,985 LineStrings; 0 empty; 0 invalid; 1,477,427 bytes; SHA-256 `ed6e0b0f2e36b4a410bb1ad18c0221afa5c55ab1df403f8c1377d0a45eb559c4`.
  - Connectors: 1,447 Points; 0 empty; 0 invalid; 564,282 bytes; SHA-256 `810e526d07ccd7716f4e9f1d41af83e45eb5d6539b32c78fa7fa0e0500ab8af0`.
- Source provenance inspection of all 13,508 building features: 12,683 source records from Google Open Buildings, 803 from Microsoft ML Buildings and 22 from OpenStreetMap; all source licence labels in the extract are ODbL-1.0. Google Open Buildings confidence values (12,683 records) ranged 0.65–0.9575, median 0.7245, mean 0.7322; 4,264 below 0.70 and 8,419 at/above 0.70. These are provider confidence scores, not verified positional accuracy.
- 126 building centroids fell outside the requested bbox although their geometries were returned by the bbox-intersection query. Segment geometries had aggregate bounds [74.1122041,31.632191,74.2885938,32.4415884], far beyond the requested bbox. This confirms selected features are not necessarily clipped to the rectangle; the city pipeline must explicitly clip/split features to the accepted playable polygon before chunking. Do not load whole returned lines as if they were confined to the tile.
- The matching OSM prototype artifact was downloaded and inspected. It contains 961 total features: 830 LineStrings, 91 Points and 40 MultiPolygons; 796 carry `highway` tags and 43 carry `building` tags. Overture therefore supplies a much denser candidate building-footprint layer in this small test, but this is not a like-for-like accuracy comparison: most Overture footprints are ML-derived, and Overture itself warns that ML building precision is lower in the Global South. Keep OSM as a local community reference and manually/visually validate Overture footprints before using them for final buildings.
- Overture's own report status was `structural_checks_passed_not_field_verified`; no field verification, imagery overlay or Android/Godot import test was performed. Data remains in a temporary 30-day Actions artifact, not committed into the game. The first artifact is available at https://github.com/mrjoker0001/RAVEN-CITY/actions/runs/53026210264/artifacts/18354317710 .
- Follow-up code improvement: enhanced the audit script to record per-source dataset/licence counts and source confidence statistics. A second run was triggered by the audit enhancement; record its final result only after inspecting the completed run/artifact.


### Overture administrative division-area boundary candidate added to audit (1 January 2027)
- Overture's `divisions` theme includes `division` point records and `division_area` Polygon/MultiPolygon records for recognized official or unofficial places, including locality/city/neighborhood. The theme is conflated from OSM and geoBoundaries and is ODbL. Lower-level coverage (locality/neighborhood) is explicitly described as spotty. Sources: https://docs.overturemaps.org/guides/divisions/ and https://docs.overturemaps.org/schema/reference/divisions/division_area/ .
- This is a potentially useful independent candidate for a Gujranwala locality/place polygon, but it is not a PLGA 2025 Town Corporation legal boundary and cannot be assumed to match the municipal/game footprint. If a feature is returned, inspect name, subtype, hierarchy, source metadata, geometry validity and extent before any use.
- Expanded `tools/acquire_gujranwala_overture_prototype.py` to request `division` and `division_area` alongside buildings/transportation, and to retain candidate name/subtype/admin-level/parent/source metadata in the report. The same tiny central-city bbox is retained; this is a boundary-candidate discovery probe, not a city-wide search.
- Follow-up workflow run 53026520159 was in progress when this note was written; a further run with the enhanced division metadata audit (53026532037) was queued. Inspect the latest run and artifact before recording any Overture boundary candidate as found or absent.


### Overture division-area probe debugging note (1 January 2027)
- The first expanded run (53026520159) and the metadata-enhanced run (53026532037) failed in the report stage because `named_division_candidates` was not initialized in the audit function. The initial three-layer Overture acquisition run (53026210264) remains successful and its inspected results above are unaffected.
- Fixed the missing list initialization in `tools/acquire_gujranwala_overture_prototype.py` in commit `3e129a02c4ab7e25a6a4b98d6de25d8e75e9d9b3`. Await a fresh run of the corrected script before using the division-area output. The failed expanded runs do not establish whether a Gujranwala locality polygon exists in Overture.


### Overture Gujranwala tehsil polygons and ECP source-map lead (1 January 2027)
- The corrected Overture divisions workflow (run 53026628064) succeeded. Artifact ID 18354667661; 9,427,827 bytes compressed; SHA-256 `7de8baa26feac359bff686f3ff4d05046c5d72e3dbfccf9313a35fa22a988c57`. It contains five Overture feature types for the same tiny prototype bbox, including a 25 MB `division_area` GeoJSON. Structural checks passed; this is not a legal boundary result.
- Filtering the returned `division_area` features to `country=PK` exposed the following OSM-sourced tehsil/locality polygons:
  - Gujranwala City Tehsil — OSM relation 16108369, source record `r16108369@7`, source update 2026-07-11; 147.000 km² geodesic area; bounds [74.1266029,32.0298111,74.2812075,32.2445605]; valid Polygon with 240 exterior coordinates.
  - Gujranwala Saddar Tehsil — OSM relation 16108370, source record `r16108370@21`, source update 2026-08-29; 750.523 km²; bounds [73.9586347,31.9732575,74.4304654,32.3264047]; valid Polygon with 993 exterior coordinates.
  - Nowshera Virkan Tehsil — OSM relation 16108325@3, source update 2024-07-23; 877.324 km²; bounds [73.7963557,31.82161,74.179799,32.175863]; valid Polygon.
  - Kamoke Tehsil — OSM relation 16108371@12, source update 2026-08-30; 691.130 km²; bounds [74.089441,31.817606,74.5768378,32.1745198]; valid Polygon.
- Wazirabad Tehsil was not returned because the prototype bbox does not intersect its geometry. Therefore the current candidate set is incomplete for the district; a separate region-wide admin-only query is now being built. The four polygons above are OSM/Overture administrative tehsil candidates, not PLGA 2025 Town Corporation boundaries, not a verified city footprint and not a playable extent.
- Important provenance lead: the public Geocode Earth record for OSM relation 16108369 identifies it as `admin_level=7`, `boundary=administrative`, `place=subdistrict`, English name Gujranwala City Tehsil, and explicitly lists its source as the Election Commission of Pakistan image `https://ecp.gov.pk/storage/files/3/Gujranwala%20MC.jpg` (source record surfaced at https://spatial.demo.geocode.earth/explore/place/osm/relation%3A16108369). The Overture source record also points to this OSM relation.
- The official ECP-hosted image is labelled “GUJRANWALA M.C 164” and carries the Pakistan Bureau of Statistics emblem. It depicts a red outer boundary, Charge_B subdivisions, main roads, streets, railway, canal and nala; handwritten NA-80 to NA-84 constituency notes are visible. It does not show a clear publication date, coordinate reference system, legal notification reference or reuse licence. Treat it as a visual/historical reference only; do not bundle or trace it into game assets until rights and vintage are established. Source: https://ecp.gov.pk/storage/files/3/Gujranwala%20MC.jpg .
- This ECP source-map connection strengthens the provenance trail for the OSM Gujranwala City Tehsil candidate, but does not prove that the polygon is the current PLGA 2025 Khiali/Aroop/Peoples Town Corporation union. It must be cross-checked against the 2026 Gazette and authenticated maps; keep the source geometry and current legal geometry separate.
- Added `tools/acquire_gujranwala_overture_admin_candidates.py` and `.github/workflows/audit-gujranwala-overture-admin.yml` to query a padded regional research envelope [73.60,31.70,74.65,32.65] for Overture division/area candidates, filter Pakistan features, calculate WGS84 geodesic areas, and upload a 30-day research artifact. This bbox is only an acquisition envelope, not a legal/playable boundary. Await the workflow artifact before recording complete district tehsil coverage.


### Regional Overture administrative candidate acquisition completed (1 January 2027)
- Workflow run 53026873804 completed successfully: https://github.com/mrjoker0001/RAVEN-CITY/actions/runs/53026873804 . Artifact ID 18354542976; compressed size 2,389,509 bytes; ZIP SHA-256 `d1cc0d83c16b708b24837fee778aec3389e4f82de67655f9ff4ad1db85fafb05`.
- Research envelope [73.60,31.70,74.65,32.65] returned 3,161 division point features and 248 division_area polygon features; Pakistan subset contains 3,129 point records and 211 area records. All Pakistan geometries passed validity checks. This envelope is a research selection rectangle only, not a district or city boundary.
- The Pakistan division_area subset includes four tehsil/locality polygons corresponding to Gujranwala District's currently listed tehsil structure:
  - Gujranwala City Tehsil: 147.097 km², bounds [74.1266029,32.0298111,74.2812075,32.2445605], OSM relation 16108369@7, source update 2026-07-11.
  - Gujranwala Saddar Tehsil: 751.011 km², bounds [73.9586347,31.9732575,74.4304654,32.3264047], relation 16108370@21, update 2026-08-29.
  - Nowshera Virkan Tehsil: 877.822 km², bounds [73.7963557,31.82161,74.179799,32.175863], relation 16108325@3, update 2024-07-23.
  - Kamoke Tehsil: 691.615 km², bounds [74.089441,31.817606,74.5768378,32.1745198], relation 16108371@12, update 2026-08-30.
- The official District Gujranwala geography page independently lists City Gujranwala, Sadar Gujranwala, Kamoke Town and Nowshera Virkan Town as the four tehsils, with Cantonment separately. This corroborates the names/hierarchy but does not authenticate Overture polygon geometry. Source: https://gujranwala.punjab.gov.pk/geography .
- Wazirabad appears as a separate locality polygon (~41.094 km²) in the regional subset, not as a Gujranwala District tehsil polygon. This is consistent with not treating the old 2022 COD-AB Gujranwala-district Wazirabad tehsil as current Gujranwala city/district geography; preserve COD-AB as historical context only.
- The division point layer includes thousands of locality/neighborhood names and the area layer includes many neighborhood polygons. These may support later neighborhood-label and density cross-checks, but OSM community coverage is uneven and source/licence attribution must remain intact.
- The full Pakistan subset and QA report remain in the temporary 30-day artifact; no data is committed to game assets. The candidate polygons are administrative tehsil references, not PLGA 2025 Town Corporation boundaries or the playable city extent. No full-city OSM extraction has started.


### Administrative-vintage reconciliation: Wazirabad district split (1 January 2027)
- The 2022 COD-AB v01 dataset is valid from 9 September 2022; it therefore predates the Punjab notification converting Wazirabad Tehsil into Wazirabad District, effective 14 October 2022. An official FBR notification reproduces the effective date and states the conversion was notified by the Government of Punjab: https://download1.fbr.gov.pk/Docs/202212161512251892RTOGujrnawala.pdf . The Lahore High Court later suspended the caretaker government's attempt to suspend that district-creation notification in February 2023; a later 2024 Gujrat Division notification retained Wazirabad as a district. Sources: https://pakistancaselaw.com/case/198896/ikhlaq-haider-chattha-versus-caretaker-chief-minister-punjab-2025-pld-51 and https://www.dawn.com/news/1880708/notification-confirms-gujrat-as-10th-administrative-division-of-punjab .
- This explains why the 2022 COD-AB parent-district extract includes a Wazirabad tehsil polygon while 2026 Overture Gujranwala-district candidates show City, Saddar, Kamoke and Nowshera Virkan. The official District Gujranwala geography page also lists these four tehsils (and Cantonment separately): https://gujranwala.punjab.gov.pk/geography .
- Caution: LG&CD's current “District Gujranwala” directory page still lists a Tehsil Council Wazirabad under District Gujranwala: https://lgcd.punjab.gov.pk/district-gujranwala . This conflicts with the later district-creation/LHC/division records and likely reflects stale or unrefreshed directory content. Do not use this directory page alone to decide current district boundaries. Preserve the discrepancy for review and require a current authenticated Board of Revenue/DC map before final district-level extent selection.
- Correct interpretation: COD-AB Gujranwala+Wazirabad is a pre-14-Oct-2022 historical snapshot, not current Gujranwala district coverage. Overture's four Gujranwala tehsil candidates align with the current district geography page but remain OSM-derived reference polygons, not authenticated current revenue/PLGA boundaries.


### Overture current tehsil candidate topology and historical area comparison (1 January 2027)
- Inspected the regional Overture Pakistan division_area GeoJSON locally. Gujranwala City Tehsil and Gujranwala Saddar Tehsil polygons are both valid and touch along their shared boundary; Shapely reports zero overlap area. Gujranwala City does not intersect the Kamoke or Nowshera Virkan tehsil candidates. This is a useful topology consistency check, not official boundary authentication.
- Overture geodesic areas from the regional artifact: City 147.097 km² + Saddar 751.011 km² = 898.108 km². The historical COD-AB v01 Gujranwala tehsil polygon was 862.887 km², a difference of about 35.221 km² (4.08%). Overture Kamoke 691.615 km² vs COD-AB 675.726 km² (+2.35%); Overture Nowshera Virkan 877.822 km² vs COD-AB 876.244 km² (+0.18%). These are area-only comparisons across different source vintages and boundary definitions; they do not prove geometric correspondence or legal change.
- The City/Saddar adjacency and four-tehsil naming provide a useful candidate framework for further cross-checks, but keep Overture polygons provisional OSM/ODbL references and COD-AB as a 2022 historical snapshot. Do not replace the missing PLGA 2025 Town Corporation geometry or use these tehsil polygons as the playable city boundary without a separate extent decision.


### PLGA 2025 authenticated-map and final UC map route clarified (1 January 2027)
- Rechecked the official Punjab Gazette scan of the Punjab Local Government (Delimitation of Union Councils) Rules 2026, hosted by LG&CD: https://lgcd.punjab.gov.pk/system/files/UC_Rules_2026_compressed.pdf . Rule 6(3) requires the Deputy Commissioner to provide the Delimitation Committee with local-area notifications, census-block codes and copies of authenticated local-government maps showing clear boundaries. Rule 8 requires preliminary Form-I delimitation with maps and public inspection at notified places. Rule 12 requires final Form-IV delimitation with maps, with a copy sent to the Provincial Election Commissioner for Gazette publication.
- Access caveat under the founder's zero-payment policy: Rule 13 allows copies of preliminary/final delimitation from the District Election Commissioner at Rs 10 per page; Rule 9(3) sets Rs 2,000 per preliminary map copy for an objector. Do not purchase copies. Continue only through freely accessible public inspection/publication or open/licensed datasets.
- The official LG&CD PLGA 2025 demarcation index lists Gujranwala: https://lgcd.punjab.gov.pk/node/889 . Its separate Division Wise Demarcation Maps index lists Gujranwala Division: https://lgcd.punjab.gov.pk/division-wise-demarcation-maps . Search/index evidence confirms the listing, but the direct page did not expose a verifiable current PLGA 2025 Gujranwala map/vector download. Existing LG&CD Gujranwala 2019/2022 demarcation PDFs and MC maps are historical layers only; do not promote them to current Town Corporation geometry.
- ECP schedule evidence in a National Assembly Secretariat reply records the 15 April 2026 Punjab UC delimitation schedule and planned final publication on 10 August 2026: https://na.gov.pk/uploads/documents/questions/6a295ddd88964_388.pdf . The rules say the final Form-IV list is accompanied by maps. A searchable public copy of Gujranwala's final Form-IV maps has not yet been located.
- Lahore High Court judgment reported 4 December 2026 dismissed four petitions concerning UC delimitation in Gujranwala and Sialkot: https://tribune.com.pk/story/2643847/lhc-upholds-union-councils-delimitations . The reported disputes concerned allocation of villages/revenue estates/census blocks among UCs; this is UC-level context and does not independently authenticate the outer boundaries of the three PLGA 2025 Gujranwala Town Corporations.
- The March 2026 Gujranwala demarcation order remains transcribed from a mirrored Gazette copy, with the 25 March substituted corrigendum still requiring authenticated official confirmation. The three Town Corporation estate lists in `godot/data/gujranwala_plga_2025_demarcation.json` contain no coordinates/CRS/geometry. No legal or playable polygon has been inferred.
- Next: locate publicly viewable final Form-IV/map sheets or freely published authenticated local-government maps; crosswalk the final UC/census-block evidence to the 66 listed revenue estates; compare against Overture/OSM estate and tehsil candidates without treating them as official geometry. Keep OSM bbox unchanged until extent is accepted. No payment, account creation, external contact, undocumented endpoint probing, main merge, Godot runtime test or Android device test.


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


### PakGeoJSON open-data candidate and PLGA operative-order sequence review (1 January 2027)
- PakGeoJSON's public site states that it offers downloadable GeoJSON for provinces, divisions, districts, tehsils and Union Councils, and that its downloadable GeoJSON is licensed CC BY 4.0. Its About page says it is an independent project, not affiliated with PBS/Government, and that its administrative boundaries are derived from Pakistan Census geography and related public datasets (last updated May 2026): https://pakgeojson.online/about . The Union Councils page reports 5,884 UCs nationally: https://pakgeojson.online/union-councils .
- A Gujranwala City Tehsil page is indexed: https://pakgeojson.online/tehsils/gujranwala-city-tehsil . However, the website's data download was not accessible for direct inspection in this pass. No GeoJSON file was acquired; source vintage, exact source lineage, Gujranwala feature coverage, UC geometry validity, CRS, and whether it reflects the 2026 PLGA/ECP delimitation remain unverified.
- Treat PakGeoJSON as a promising zero-cost, explicitly licensed candidate/reference layer only. CC BY 4.0 permits reuse subject to attribution, but it does not make the data an official PBS/ECP boundary or prove it represents the 2026 Town Corporation jurisdictions. Before any ingestion, download and inspect the actual feature properties, geometry, CRS, source lineage, dates and Gujranwala coverage; compare against official 2026 Form-IV and Gazette evidence. Keep its vintage-labelled geometry separate from current PLGA 2025 legal boundaries.
- Re-opened the mirrored Gazette PDF https://therealtimeofficial.com/wp-content/uploads/2026/07/Demarcation-Notification-under-PLGA-2025-GUJRAWALA_Revised.pdf . Its 25 March 2026 corrigendum heading explicitly says it is “TO BE SUBSTITUTED BEARING NOTIFICATION OF EVEN NUMBER DATED 14.03.2026”; the 25 March pages correct selected estate populations and Town Corporation totals. The actual 14 March replacement notification was not located in this pass. This strengthens the known sequence caveat: the transcribed 2 March order plus 25 March corrections must remain provisional until the 14 March replacement and authenticated official copy are checked. The Gazette text still supplies no geometry.
- The official 2026 Delimitation Rules Form-IV template records each UC's electoral area/revenue-estate extent, census-block codes and population; Rule 12 requires final Form-IV lists with maps. The final Gujranwala Form-IV/map sheets were not surfaced by this search. No paid copies, external contact, account creation or hidden endpoint probing.
- Result: no new boundary geometry acquired. Keep the PLGA demarcation JSON explicitly provisional; do not expand full-city OSM extraction or promote PakGeoJSON, PULSE, Overture or historical maps to the current legal city boundary.
- Next: locate the missing 14 March 2026 notification and free public Gujranwala final Form-IV/map sheets; acquire PakGeoJSON files through the site's normal public download control and inspect their vintage/provenance/geometry; only then crosswalk estate/UC coverage. Zero-payment constraint and separate legal, historical, built-up and game-streaming extents remain in force.


### Pakistan Map Explorer tehsil GeoJSON inspection and upstream licence hold (1 January 2027)
- Inspected the public repository `https://github.com/fatahjamro/pakistan-map-explorer` through its normal GitHub file interface. Its README claims 554 tehsil features, names PBS 2023 Census, geoBoundaries and HDX as data sources, and says the project is MIT licensed; the repository `LICENSE` is indeed MIT. The data file `data/tehsils.geojson` actually contains 556 features, so the README count and delivered file count differ.
- Parsed the 556-feature GeoJSON in memory without importing it into RAVEN CITY. Eight feature records contain “Gujranwala” in their properties; five are ADM3 candidates associated with Gujranwala district: `GUJRANWALA` (799.72 sq km), `GUJRANWALA CITY` (80.93 sq km), `KAMOKE` (691.30 sq km), `NOWSHERA VIRKHAN` (895.26 sq km), and `WAZIRABAD` (1,234.77 sq km). The first four names broadly cross-check the known City/Sadar/Kamoke/Nowshera Virkan tehsil structure, but `GUJRANWALA` is not explicitly named “Sadar” in the feature. The Wazirabad feature is still tagged with parent `adm2_name=Gujranwala` and parent p-code `PK609`, despite Wazirabad's later district separation; this demonstrates stale/legacy hierarchy in this layer. All five features show `valid_on=2022-09-09`, `shapeType=ADM3`; `GUJRANWALA CITY` is an administrative tehsil polygon, not proof of the PLGA 2025 Town Corporation union or current city boundary.
- Additional data-quality caution: `pop_density` values are duplicated across unrelated features and some parent/feature metadata appears inconsistent. Do not use the feature populations/densities as authoritative. Validate topology, geometry validity, CRS and area calculations separately before any visual use.
- Licence caution: the repository's MIT `LICENSE` covers the repository's software/documentation but does not by itself establish the licence of upstream PBS/geoBoundaries/HDX boundary data. The README names multiple upstream sources without a per-feature source/licence record. The Pakistan COD-AB dataset is described as WFP SDI/OCHA, valid 9 September 2022 and reviewed 27 September 2024; one public CKAN catalogue explicitly displays “No License Provided”. geoBoundaries states that each boundary's own metadata/source terms control and that gbOpen may contain CC BY 4.0 or ODbL terms; the exact upstream licence for this copied file has not been established. Therefore no geometry was copied into RAVEN CITY and this repository remains a research-only cross-check until source-level licensing is proven compatible with commercial distribution.
- References: repository README and MIT LICENSE at https://github.com/fatahjamro/pakistan-map-explorer ; dataset file `data/tehsils.geojson` in the same repository; geoBoundaries API/license guidance https://www.geoboundaries.org/api ; COD-AB catalogue https://ckan.rimes.int/en_GB/dataset/pakistan-subnational-administrative-boundaries .
- Result: a useful historical tehsil candidate was inspected, but no current city boundary, estate geometry, road/building data or legally cleared commercial-use geometry was acquired. Keep the Gujranwala playable extent blocked pending authenticated/free PLGA 2025 or validated openly licensed geometry.


### Follow-up search for the 14 March instrument and 2026 Gujranwala Form-IV maps (1 January 2027)
- Repeated exact-identifier searches for `SOR(LG)5-1/2026(Gujranwala)` with `14.03.2026`, the corrigendum's exact “TO BE SUBSTITUTED…” wording, and official LG&CD/ECP domains. No separate 14 March Gujranwala instrument or public Gujranwala final Form-IV/map sheet surfaced. Search results continue to resolve to the 4 March Gazette and 25/30 March corrigendum, plus unrelated district orders. This is a negative search result only, not proof the instrument/maps do not exist.
- The mirrored Gazette 25 March corrigendum itself is explicit: it is a corrigendum to Notification No. 35 of 2026 published 4 March, while its heading says “TO BE SUBSTITUTED BEARING NOTIFICATION OF EVEN NUMBER DATED 14.03.2026”. Do not infer the missing 14 March instrument's exact text or legal effect from that heading alone. Retain provisional status pending authenticated copies.
- The 2026 tehsil GeoJSON candidate remains research-only: the inspected file's actual feature count is 556, 2022 validity, stale Wazirabad parent coding and unclear per-layer upstream rights. Do not ingest.
- No new geometry, official map, licence evidence or 14 March instrument acquired. No paid access or external contact.


### geoBoundaries current PAK ADM3 access and licence audit (1 January 2027)
- Reviewed the current geoBoundaries API documentation and public catalogue. The current API catalogue reports snapshot gb90, with ADM0–ADM5 metadata coverage; the PAK gbOpen index exposes ADM0, ADM1, ADM2 and ADM3 directories. The catalogue describes gbOpen as suitable for commercial mapping, but each boundary retains its own upstream licence and attribution conditions; supported terms can include CC BY 4.0 or ODbL. geoBoundaries attribution is required.
- Attempted to retrieve the exact current PAK/ADM3 API record at https://www.geoboundaries.org/api/current/gbOpen/PAK/ADM3/ . The browser could not open the JSON endpoint. The corresponding public GitHub mirror directory exists at https://github.com/wmgeolab/geoBoundaries/tree/main/releaseData/gbOpen/PAK/ADM3, but its metadata JSON and geometry assets are Git LFS objects; the normal GitHub file fetch returned only an LFS pointer (metadata object size 897 bytes), not the underlying metadata. Therefore the exact boundaryLicense, boundarySource, boundarySourceURL, boundaryYearRepresented, licenseDetail, licenseSource and download checksum for PAK ADM3 remain unverified.
- The geoBoundaries catalogue/API documentation confirms which metadata fields must be checked; it does not establish the specific Pakistan ADM3 source licence. Do not assume CC BY 4.0, do not ingest the layer, and do not rely on the mirror repository's software licence as a substitute for the boundary's source terms.
- Result: PAK ADM3 is confirmed as an available gbOpen level, but exact source/licence/vintage verification is blocked by inaccessible API JSON and Git LFS-backed mirror files. It remains a research-only candidate, not approved game data and not current PLGA 2025 geometry. No geometry downloaded or copied, no payment, no external contact, no full-city extraction, and no runtime/Android test.
- Next: seek a readable official metadata record or public catalogue detail for the exact PAK ADM3 layer; if unavailable, leave it on hold and continue with PakGeoJSON's normal public download route plus free official Form-IV/map evidence.


### Official 2026 UC notification index and PakGeoJSON licence re-check (1 January 2027)
- Rechecked the official LG&CD 2026 Notifications index https://lgcd.punjab.gov.pk/notifications . It lists two distinct entries: `Notification - UCs in Local Governments under PLGA 2025` and `Notification - Demarcations under PLGA 2025`. Treat the UC notification as a separate official record to locate and inspect; do not assume it is the same instrument as the March local-area demarcation Gazette order. Search-index results did not expose a Gujranwala-specific UC notification attachment or final Form-IV maps in this pass.
- The official Punjab UC Delimitation Rules 2026 specify Form-IV as the final UC delimitation list, including UC number, electoral area/revenue-estate extent, census-block codes and population; Rule 12 requires final lists with maps. The rules therefore reinforce the need to locate the actual Form-IV/map sheets, not infer geometry from a count-only notification or Gazette estate allocation table. Official source: https://lgcd.punjab.gov.pk/system/files/UC_Rules_2026_compressed.pdf .
- PakGeoJSON About page search-index text reconfirms its own claim that downloadable GeoJSON is CC BY 4.0 and that it is an independent project, not PBS/Government. It says boundaries/census attributes derive from Pakistan Census geography and related public datasets, last updated May 2026. Gujranwala City Tehsil and Union Councils pages remain visible in the public search index. However, the actual public download control/file could not be accessed in this pass, so exact source lineage, vintage, geometry validity, CRS, UC feature coverage and match to 2026 ECP final delimitation remain unverified. Keep as a candidate reference layer only; CC BY 4.0 is the provider's stated licence for its downloadable GeoJSON, not proof that the polygons are current official 2026 boundaries.
- Search also reconfirmed the 4 December 2026 Lahore High Court decision on petitions involving UC delimitation in Gujranwala and Sialkot, and the 28 August 2026 report that Punjab delimitation had been completed. These are context that the 2026 process advanced to finalisation/litigation, not substitutes for the actual Gujranwala Form-IV sheets or geometry.
- Result: no new geometry acquired, no licence-cleared city boundary, and no official Form-IV map located. Keep the playable city extent blocked; do not ingest PakGeoJSON until the actual file can be inspected and crosswalked. No payment, contact, login, undocumented endpoint probing, full-city extraction, main merge, Godot runtime or Android test.
- Next: locate the attachment behind the official 2026 `UCs in Local Governments under PLGA 2025` notification, then locate Gujranwala final Form-IV/map sheets; separately obtain PakGeoJSON through its normal public download UI and validate the actual file before any ingestion.


### Open Admin Data Pakistan hierarchy candidate reviewed (1 January 2027)
- Inspected the public `open-admin-data/pakistan-administrative-divisions` repository, its `docs/llms.txt`, `data/all-flat.csv` and `LICENSE`. The project states 7 provinces, 160 districts and 577 tehsils, last updated 8 September 2026. Its repository licence is CC BY 4.0 for data/content, explicitly allowing commercial reuse with attribution, licence link and change indication; build code is MIT.
- The published flat CSV exposes hierarchy IDs, English/Urdu names, parent IDs, child counts, postal codes and representative latitude/longitude coordinates. The Gujranwala district row is `PK609`, Punjab parent `PK6`, coordinates 32.188, 74.054, with four child tehsils indicated. This is a named administrative locator/centroid record, not a polygon boundary. The file's CSV content contains administrative point coordinates only; no road, mauza, UC, Town Corporation or building geometry is supplied.
- Decision: potentially useful later as an attributed national administrative place/centroid index or consistency cross-check, but it cannot define Gujranwala city extent or supply the connected Pakistan polygon base. Do not ingest it as a map boundary. Keep source attribution and change-notice obligations if a later locator index is adopted. Source: https://github.com/open-admin-data/pakistan-administrative-divisions and https://github.com/open-admin-data/pakistan-administrative-divisions/blob/main/LICENSE .
- Rechecked the official LG&CD Notifications index: it still lists the separate 2026 UC-in-local-governments notification and PLGA 2025 demarcation notification, but search indexing and direct page access do not expose the Gujranwala attachment or final Form-IV maps in this pass. No official map/vector geometry acquired.
- PakGeoJSON continues to state CC BY 4.0 for downloadable GeoJSON, but its live page/download controls could not be opened for actual file inspection. Do not treat the licence statement as validation of source lineage, vintage, current UC delimitation or geometry quality.
- Result: one additional zero-cost, commercially reusable administrative centroid candidate identified, but no accepted boundary geometry. Full-city extraction remains blocked. No payment, external contact, login, undocumented endpoint probing, data copied into game, main merge, Godot runtime or Android test.
- Next: keep this dataset as a possible future national locator only; continue trying the normal public PakGeoJSON download UI and locate the official Gujranwala 2026 UC notification attachment/Form-IV maps.


### Lahore High Court final-delimitation judgment adds Gujranwala UC validation leads (1 January 2027)
- Located the full text of `Khuram Shehzad v. Delimitation Authority/Regional Election Commissioner, Gujranwala Region` (W.P. 53147/2026 with connected W.Ps. 53150, 54066 and 55127), reported as 2026 LHC 9353. Hearing 26 Nov 2026; judgment signed 2 Dec 2026. A link to the official LHC PDF is exposed by the legal library (`https://sys.lhc.gov.pk/appjudgments/2026LHC9353.pdf`), but the PDF host could not be opened in this pass; treat the readable third-party reflow as a research transcription and verify against the official PDF before relying on exact text.
- Gujranwala urban dispute: Objection Petitions 11, 12 and 47 concerned redistribution of Census Block Codes among UCs 6, 7, 8, 9 and 10. They were heard 6 July 2026 and dismissed by common order dated 21 July 2026. Judgment gives no specific census-block codes in the accessible text.
- Separate rural dispute: Tehsil Noshehra Virkan, UC 7 (Mari Bhindran). The petitioner sought village transfers: Ghaibi from UC5; Dhir Virkan and Bawary Piary from UC3; Qila Bath from UC1; Pipli Ghoraya from UC2 into UC7. The authority partially accepted connected objections and directed Village Cheleke to be excluded from UC12 and included in UC7. The judgment records population comparisons: UC1 17,449 unchanged; UC2 17,913→18,836; UC3 18,178→17,255; UC5 18,492 unchanged; UC7 18,069→18,827. Tehsil total 508,881 across 29 UCs; average approx. 17,548. These are contextual cross-checks for the rural tehsil, not city UC geometry or census-block mapping.
- The judgment confirms the 2026 Rules' composite criteria (territorial unity, compactness, population, physical features, existing administrative boundaries, communications and public convenience) and that final geometry should not be reconstructed by simply assigning nearby villages by intuition.
- Rule 12 of the official 2026 Rules still expressly requires final Form-IV lists together with maps. The official LG&CD notifications index lists a separate 2026 UC notification but its accessible index text does not expose the attachment URL. No final Form-IV/map sheet was found in this pass.
- No boundary geometry acquired; no data imported. No payment, external contact, login, undocumented endpoint probing, main merge, Godot runtime or Android test.
- Next: seek the official LHC PDF and the final ECP/DEC Form-IV map set; use the judgment's rural village and population details only as validation leads, keeping rural Noshehra Virkan separate from the detailed municipal Gujranwala city footprint.


### LHC judgment date and urban/rural scope cross-check (1 January 2027)
- Rechecked the readable full-text transcription of *Khuram Shehzad v. Delimitation Authority/Regional Election Commissioner, Gujranwala Region*, 2026 LHC 9353 (W.P. 53147/2026 with connected W.Ps. 53150, 54066 and 55127). It records hearing on 26 November 2026 and signature on 2 December 2026. Earlier informal references to 4 December as the decision date should be corrected; the judgment text does not support that date.
- Urban Gujranwala portion: W.P. 53147 and connected W.P. 53150 concerned proposed census-block redistribution among UCs 6–10. Objection Petitions 11, 12 and 47 were heard 6 July 2026 and dismissed by a common 21 July 2026 order. The accessible judgment gives no specific census-block codes or boundary map.
- Rural Noshehra Virkan portion: W.P. 55127 concerns UC 7 (Mari Bhindran), Tehsil Noshehra Virkan. A consolidated 23 July 2026 order partially accepted connected objections and directed Village Cheleke to be excluded from UC 12 and included in UC 7. The reproduced populations and village dispute are rural-only cross-checks, not urban Gujranwala city geometry.
- Official PDF link exposed by the transcription page: https://sys.lhc.gov.pk/appjudgments/2026LHC9353.pdf . Direct access to the official PDF host failed in this pass; the readable third-party transcription is a research source, not a replacement for the official signed copy.
- This judgment adds legal context but does not provide final Form-IV schedules, census-block codes, UC maps, Town Corporation geometry or a playable city boundary. Rule 12 still requires final Form-IV lists with maps. Keep the urban and rural datasets separate.
- No new geometry acquired or imported; no payment, contact, login, undocumented endpoint probing, full-city extraction, main merge, Godot runtime or Android test.


## Gujranwala housing-society inventory — dedicated game layer (1 January 2027)

### Official inventory and coverage caveat
- GDA's official housing schemes overview reports 60 approved private housing schemes and 191 illegal schemes; its GDA Model Town entry is 208 acres. These are district-authority published counts, not a city-only list. GDA scheme pages include locations in Sodhra/Wazirabad and other places beyond municipal Gujranwala.
- Official pages: https://gda.punjab.gov.pk/housing_schemes ; approved pages https://gda.punjab.gov.pk/approved-private-housing-scheme?page=0, ?page=1, ?page=2 ; banned sale/purchase notice https://gda.punjab.gov.pk/node/71 .

### Priority societies and official location descriptions
- **Master City** — official GDA page: approved LOP 2,382.87 kanal; Mouza Kotli Mughlan & Muslim Chak; Upper Chenab Canal Road/link to Sialkot Bypass. GDA's 30 Oct 2024 notice separately lists Master City & Illegal Extension among schemes banned for sale/purchase of plots/files. Approved LOP does not legalize extensions.
- **Citi Housing Phase-I / Extensions** — GDA approval entry identifies Mouzas Adho Rai, Rattoki, Kot Baqar and Kot Momin along Upper Chenab Canal Bank Road, LOP 5,760.09 kanal; GDA 30 Oct 2024 notice lists Phase-I, Extension-I and Extension-II plus illegal extension among banned schemes. **Citi Housing Phase-II** is a separate entry: Mouza Adho Rai & Attawa, GT Road, LOP 1,042.24 kanal; preserve its separate polygon and phase status.
- **Royal Palm City** — GDA modification/extension record: 8,474.41 kanal across Adho Rai, Attawa, Musa Pur, Mehlowal and Loriki, GT Road. Separate GDA sanction letter dated 16 Oct 2026 approves **Royal Palm City Phase-II** for 1,588 kanal, 14 marla, 218 sq ft across Thatha Panjatta, Musa Pur and Mehlowala. Keep Phase-II distinct from the prior modification/extension record.
- Other named GDA-listed examples and mouza/road references: Bilal Garden (Khiali Shah Pur, opposite WAPDA Town/Western Bypass); Green Valley Phase-I (Jagna, Sialkot Bypass Chowk); Jinnah City (Jangna, Jinnah Road near Sialkot Bypass); University Town (Qayyampur & Garjakh near Alipur Chowk/Bypass); Punjab Garden (Vaniawala, Sialkot Road); Sharjah City (Butteranwali, Sialkot Road); Garden Town Phase-II (Aroop, Sialkot Bypass); GEHF Town (Lohianwala, Nurpur Canal Bank Road); Garden Town Phase-III (Lohianwala & Aroop, Sialkot Bypass); Al-Rasheed Garden (Wazirabad Road, Sodhra); Johar City (Butteranwali, Sangowali & Kotli Adho, Sialkot Road); Al-Falah City (Kot Khaliq/Mandiala Meer Shikaran Road); Green Valley-IV (Butteranwali, Sialkot Road); Mahfooz Garden (Dhonkal & Viroki, Wazirabad); Harram City (Gondlanwala, Alipur Road).
- The official approved list is paginated and this note is a partial first-pass extraction, not a complete enumeration of all 60. The official illegal list and approved-list status may change; recheck before production placement.

### Game representation requirements
Each scheme must be represented with separate, sourced features: approved layout-plan polygon; built-up footprint actually visible/on ground; phases/blocks; entrances and access roads; internal road hierarchy; parks/open spaces; mosques/schools/hospitals/commercial areas; utilities/landmarks; and any unapproved extension clearly separated. A map pin or marketing outline is not a substitute for street/building geometry.

### Legal and geographic status
- GDA's 30 October 2024 notice names Citi Housing Phase-I/Extension-I/Extension-II and illegal extension, G. Magnolia Park Phase-I, Master City and illegal extension, Harram City, Prime City and illegal extension, and Madina City among schemes banned for sale/purchase of plots/files. This is included solely as a source-status annotation for accurate world-building, not investment advice.
- Housing inventory is district-wide. Schemes at Sodhra/Wazirabad or other outlying locations must remain in district/regional context unless evidence places them within the eventual playable municipal boundary.
- No full scheme polygon has been acquired/validated in this pass; no imagery tracing or OSM geometry import was done. The municipal playable boundary remains unresolved. Keep approved LOP, developed footprint, unapproved extension and streaming buffer as distinct layers.

### Sources
- GDA housing scheme overview and counts: https://gda.punjab.gov.pk/housing_schemes
- GDA approved private scheme register pages: https://gda.punjab.gov.pk/approved-private-housing-scheme?page=0 ; ?page=1 ; ?page=2
- GDA 30 Oct 2024 banned schemes notice: https://gda.punjab.gov.pk/node/71
- GDA Royal Palm City Phase-II sanction letter (16 Oct 2026): https://gda.punjab.gov.pk/system/files/Sanction%20Letter.pdf


## GDA approved housing register and layout-plan attachments (1 January 2027)
- GDA's public approved private housing register and `Final List of Approved Schemes-60_1.pdf` are titled for **District Gujranwala & Wazirabad**, not municipal Gujranwala alone. The 60-entry list includes a separately headed approved land-subdivision section; do not equate all 60 with full-scale housing societies.
- The live register exposes actual downloadable GDA-hosted layout-plan (LOP) attachments. Publicly indexed file labels/sizes include: WAPDA Town `LOP WAPDA TOWN.pdf.pdf` (40.17 MB); Citi Housing Phase-I group `LOP -Citi (Mod in Phase-I & Ext & Proposed Ext II).jpg` (33.71 MB); Master City `LOP -MASTER CITY.jpg` (17.18 MB); Citi Housing Phase-II `LOP -CITI HOUSING.jpg` (43.14 MB); Garden Town Phase-III (11.65 MB); Royal Palm modification/extension (7 MB); Ajwa City (9.66 MB); Harram City (2.83 MB); Fazaia (17.93 MB); DC Colony extension (12.94 MB); Canal View Phase-II (3.27 MB), plus other attachments. These are raster image/PDF references, not GIS vectors. Files still need normal-link retrieval, georeferencing feasibility review, licence/terms check, and independent spatial validation.
- Priority entries: WAPDA Town 3,445.6 kanal (Kohluwala/Western Bypass); Citi Phase-I/Extensions group 5,760.09 kanal (Adho Rai, Rattoki, Kot Baqar, Kot Momin); Master City 2,382.87 kanal in register (Kotli Mughlan & Muslim Chak, Upper Chenab Canal Road/link Sialkot Bypass); Citi Phase-II 1,042.24 kanal (Adho Rai & Attawa); Royal Palm modification/extension 8,474.41 kanal (Adho Rai, Attawa, Musa Pur, Mehlowal, Loriki); Royal Palm Pocket Plan 221.81 kanal; Garden Town Phase-III 2,026.57 kanal; Fazaia modification/extension 786.19 kanal; DC Colony Ext-III Phase-I 2,590 kanal; Canal View Phase-II 1,866.75 kanal; Ajwa City 610.91 kanal; G. Magnolia extension 1,073.41 kanal; Prime City 369.89 kanal; Harram City 160 kanal.
- Master City conflict requiring explicit QA: GDA approved-area notice dated 19 Nov 2024 states 2,383.87 kanal approved and remaining extensions not approved; GDA register says 2,382.87 kanal. Preserve the 1.00 kanal discrepancy pending source-document review. GDA separately published a 19 Nov 2024 warning against sale/purchase business with Master City and a 14 July 2025 “Important News Regarding Master City” notice (banner/image not yet inspected).
- GDA 30 Oct 2024 notice lists Citi Housing Phase-I/Extension-I/Extension-II & illegal extension, G. Magnolia Park Phase-I, Master City & illegal extension, Harram City, Prime City & illegal extension, and Madina City among schemes banned for sale/purchase of plots/files. This does not erase the existence of an approved layout-plan record; represent plan approval, subsequent restrictions, and illegal extensions as distinct dated status facts.
- District-wide register includes outlying Wazirabad/Sodhra schemes such as Taj Garden, Dream Gardens, Mahfooz Garden, S.S. Garden and Al-Karam Residencia. Do not put them into city-core playable geometry by default. The register's approved land-subdivision section is distinct from full private housing schemes.
- No LOP file bytes acquired or georeferenced in this pass; no boundary polygon extracted. Next retrieval priorities: Master City, Citi Phase-I group, Citi Phase-II, WAPDA Town, Royal Palm. Use only the public GDA attachment links and document retrieval date, scale, orientation, source and reuse status before tracing/georeferencing.

### GDA references
- Approved private housing register: https://gda.punjab.gov.pk/approved-private-housing-scheme
- Register pages 1–3: https://gda.punjab.gov.pk/approved-private-housing-scheme?page=1 ; `?page=2` ; `?page=3`
- District approved list: https://gda.punjab.gov.pk/system/files/Approved.pdf
- Final list (60 entries): https://gda.punjab.gov.pk/system/files?file=Final+List+of+Approved+Schemes-60_1.pdf
- Master City approved-area warning (19 Nov 2024): https://gda.punjab.gov.pk/node/84
- Master City sale/purchase warning (19 Nov 2024): https://gda.punjab.gov.pk/node/85
- Master City later news (14 Jul 2025): https://gda.punjab.gov.pk/node/144
- General sale/purchase ban list (30 Oct 2024): https://gda.punjab.gov.pk/node/71


## Street-level realism references (1 January 2027)
- **Urban Unit / Punjab Transport Department**, *Proposal for the Development of Pedestrian Facilities in Gujranwala City* (2013): includes a road classification map, road/intersction inventory and pedestrian survey locations: Denga Phattak, Sheranwala Bagh, Sialkoti Darwaza, Alam Chowk, Gondalawala Chowk, Maafiwala Chowk, Munir Chowk, Pindi Bypass and Sheikhupura Morr. Road-class map distinguishes trunk, primary, secondary and local streets. URL: https://urbanunit.gov.pk/Download/publications/Files/8/2021/Proposal%20for%20the%20Development%20of%20Pedestrian%20Facilities%20in%20Gujranwala%20City.pdf
- **PMU LG&CD**, *District Gujranwala Land Use & Zoning Plan 2023–2043*: official planning reference for municipal land-use classification, built-up growth, corridors, railway, canals and planning extents. URL: https://pmu-lgcdd.gop.pk/wp-content/uploads/2025/03/District-Gujranwala-Land-Use-and-Zoning-Plan-Report.pdf
- **Urban Unit**, *Regional Development Plan of Gujranwala*: scale-wise industry and land-use map depicts road network and railway plus major corridors including GT Road, Sialkot Road, Pasrur Road, Eminabad Road, Nowshera Road, Hafizabad Road and Lahore Road. URL: https://urbanunit.gov.pk/Download/publications/Files/13/2021/Regional%20Developmenet%20Plan%20of%20Gujranwala.pdf
- **Geofabrik Pakistan OSM extract**: freely downloadable current PBF and GIS extracts, ODbL 1.0. Snapshot index on 1 Jan 2027 showed 31 Dec 2026 data. URL: https://download.geofabrik.de/asia/pakistan/
- These sources are for cross-checking road hierarchy and known nodes; report maps are not GIS vectors and must not be treated as accurately georeferenced geometry without control points. OSM completeness varies; retain source IDs, timestamps and uncertainty.


## POI inventory source expansion (1 January 2027)

- District Administration official Important Places: https://gujranwala.punjab.gov.pk/important-places — Nishan-e-Manzil, Railway Station, Liaquat Park, Sheranwala Bagh, Sialkoti Darwaza and Eminabad heritage mosque. Name/context evidence; exact GIS footprints pending.
- District Administration helplines: https://gujranwala.punjab.gov.pk/helplines — Police 15, Fire 16, Rescue 1122, DHQ, WASA, GWMC, GDA and PHA contacts; not station coordinates.
- Punjab Police CPO Gujranwala station/circle directory: https://www.punjabpolice.gov.pk/GujranwalaDirectory — district-wide station list; separate city candidates from Kamoke, Wazirabad, Nowshera Virkan and other outlying records.
- PDMA Gujranwala DDMP 2025 health annex: https://pdma.punjab.gov.pk/system/files/Gujranwala%20DDMP%202025.pdf — DHQ/Teaching Hospital coordinate candidate 32.169034 N, 74.191712 E. Verify site entrance and polygon.
- Punjab Health Department / Gujranwala Teaching Hospital tender reference: https://health.punjab.gov.pk/uploads/tenders/301121website_0001.pdf — identifies DHQ/Teaching Hospital opposite NBP Main Branch.
- PHIMC Gujranwala Division hospitals: https://phimc.punjab.gov.pk/grwdiv — addresses and coordinates for empanelled hospitals; filter out Wazirabad, Gakhar, Nowshera Virkan and other district-wide facilities from city core.
- HED Punjab public degree colleges: https://hed.punjab.gov.pk/DC_Gujranwala; autonomous colleges: https://hed.punjab.gov.pk/auto_Gujranwala; private degree colleges: https://hed.punjab.gov.pk/degreec_Gujranwala; private intermediate colleges: https://hed.punjab.gov.pk/pvt_intermed_Gujranwala. Names and some addresses available; current operation and exact gates require verification.
- PU Gujranwala Campus: https://pugc.edu.pk/about — 81-kanal campus near Ali Pur Chowk / Rawalpindi Bypass; exact polygon and gate pending.
- Punjab School Education Department School Information System: https://schools.punjab.gov.pk/ — official school locator/census discovery route; school-level dataset export and reuse terms pending.
- Punjab Emergency Service official portal: https://www.rescue.gov.pk/ — confirms Rescue 1122 functions and helpline; current Gujranwala station geospatial list still pending. Older address references are retained as historical leads only.
- Initial source-backed POI inventory and JSON registry are recorded in docs/GUJRANWALA_POI_INVENTORY_2027-01-01.md and godot/data/gujranwala_poi_registry.json. Most footprints and entrances are deliberately marked pending.

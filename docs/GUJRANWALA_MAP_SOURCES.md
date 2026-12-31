# Gujranwala City Map — source and production notes

## Goal
Build the first RAVEN CITY city slice from geographically grounded Gujranwala data. The city is a streamed set of playable districts, not one giant scene. The Android build uses Godot 4 Compatibility renderer and must load only nearby district chunks.

## Verified public sources
- OpenStreetMap Pakistan extract: https://download.geofabrik.de/asia/pakistan/
  - Geofabrik publishes PBF and GeoPackage/Shapefile extracts; the current Pakistan PBF is about 152 MB. Do not bundle the whole Pakistan extract into the Android project. Clip it to the Gujranwala city/nearby playable region on a GIS workstation or cloud build pipeline.
  - OSM data is © OpenStreetMap contributors and licensed under ODbL 1.0. Include visible attribution in the game and review ODbL obligations for any publicly distributed derived database.
- Gujranwala district administration, Important Places: https://gujranwala.punjab.gov.pk/important-places
  - Reference for Nishan-e-Manzil, Railway Station, Liaquat Park, Sheranwala Bagh, Gulshan Iqbal Park, Jinnah Park, historic haveli and Brandreth/Sialkoti Gate.
- Punjab Horticulture Authority, Gujranwala: https://www.phapunjab.com/agencies/gujranwala
  - Public park and green-belt reference. Lists 24 registered parks and 17 green belts; records long corridors on GT Road, Chan Da Qila–Nighar Chowk, Aziz Cross Flyover–DC Colony, and Sialkot Road.
- The Urban Unit, Gujranwala City Biodiversity Action Plan (2025): https://urbanunit.gov.pk/Download/publications/Files/27/2025/Gujranwala-CBAP-KA20082025.pdf
  - Reference map for city boundary, green belts, parks and road context.
- Gujranwala Water & Sanitation / solid-waste master-plan map: https://gwmc.com.pk/media/downloads/iswm-master-plan-in-gujranwala-volume-01.pdf
  - Reference for surrounding towns, colonies, canals, distributaries, railway lines and road corridors.
- Punjab Gazette / GDA road classification rules: https://gda.punjab.gov.pk/system/files?file=Punjab-Development-Authority-Landuse-%28Classification-Reclassification-%26-Redevelopment%29-Rules-2021.pdf
  - Reference for named roads and selected road right-of-way classifications.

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

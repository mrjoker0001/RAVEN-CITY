# Pakistan World Geography — Source Matrix and Streaming Plan

Updated: 31 December 2026  
Working branch: `develop-gujranwala-city`

## Purpose

RAVEN CITY uses one connected Pakistan geographic world. Gujranwala is the first city to receive street/building-level detail, but it must remain in its real national position and connected to the wider road, terrain, water and settlement context.

This document is a source and implementation plan, not a claim that Pakistan geometry has already been downloaded or imported. The companion manifest is `godot/data/pakistan_world_geography_manifest.json`.

## Source matrix

| Layer / need | Candidate source | Intended use | Important limit / status |
|---|---|---|---|
| National, provincial, district and tehsil reference | [PBS Geography/GIS](https://www.pbs.gov.pk/gis/) | Administrative hierarchy and census/urban-area cross-check | PBS explains that administrative units can change and that urban local-government units differ from rural units. Obtain actual datasets and record their individual reuse terms before shipping. |
| Administrative polygons | [OCHA COD-AB Pakistan / HDX](https://data.humdata.org/dataset/cod-ab-pak) | Candidate ADM0–ADM3 reference geometry | The catalogue describes a 2022 source dataset reviewed in 2024. A third-party RIMES mirror reports no licence provided; verify authoritative HDX terms and current boundary currency before redistribution. Do not treat it as definitive current legal geometry. |
| National vector base | [Geofabrik Pakistan OSM extract](https://download.geofabrik.de/asia/pakistan/) | Roads, buildings, land use, waterways, railways, amenities and other mapped features | ODbL 1.0. Preserve attribution, snapshot date and checksum; assess share-alike/database obligations for the shipped map. OSM coverage and completeness vary by location. |
| Regional river network | [HydroRIVERS / HydroSHEDS](https://www.hydrosheds.org/products/hydrorivers) | Generalized major river context | HydroRIVERS is not a complete canal, distributary, drain or urban-water inventory; it has a stated catchment/flow inclusion threshold. Follow HydroSHEDS licence terms. |
| Elevation / terrain | Copernicus DEM and FABDEM candidates | National landform and local terrain | Dataset selection remains pending. Compare resolution, vertical datum, voids, artefacts and redistribution terms before committing to one source. |
| Gujranwala municipal/planning context | [PMU-LGCDD Gujranwala portal](https://pmu-lgcdd.gop.pk/gujranwala/) and [2023–2043 MC Gujranwala & MC Ladhewala Warraich SDZ plan](https://pmu-lgcdd.gop.pk/wp-content/uploads/2025/03/02-MC-Gujranwala.pdf) | Reconcile MC 2013/2019 boundary linework, EBA, PUSP, urban-growth boundary, land use and existing/proposed transport | The PDF is a planning reference, not vector geometry. It explicitly distinguishes MC 2013 and MC 2019, EBA, PUSP and Urban Growth Boundary; MC Ladhewala Warraich is separately mapped. Do not treat the PDF map as an extracted GIS polygon. Proposed roads/zones remain proposed. |

### Evidence already reviewed for Gujranwala

- The 2015 JICA / Government of Punjab / GWMC *Integrated Solid Waste Management Master Plan in Gujranwala*, Volume 1, distinguishes city, peri-urban and district outlines and depicts the Upper Chenab Canal, Lohianwala Distributary, railway corridor and major road approaches. It is a dated spatial reference, not a current legal municipal boundary: https://gwmc.com.pk/media/downloads/iswm-master-plan-in-gujranwala-volume-01.pdf
- The 2025 Urban Unit *Gujranwala City Biodiversity Action Plan* contains city-boundary context, park/green-space inventories and population-density mapping. It supports land-use cross-checking, not detailed street/building geometry: https://urbanunit.gov.pk/Download/publications/Files/27/2025/Gujranwala-CBAP-KA20082025.pdf
- Punjab LG&CD identifies Metropolitan Corporation Gujranwala separately from other local governments in the district: https://lgcd.punjab.gov.pk/district-gujranwala
- The PMU-LGCDD 2023–2043 SDZ plan is a valuable new planning reference. Its legend separately identifies MC Boundary (2013), MC Boundary (2019), Established Builtup Area, PUSP Boundary, Urban Growth Boundary, existing road hierarchy, existing settlements, proposed structure-plan roads and proposed zones. It also maps MC Ladhewala Warraich as a separate local government. The MC Gujranwala plan is stated as notified on 29 April 2024. These distinctions materially improve the boundary reconciliation plan, but the PDF has not been vectorized and does not itself provide verified GIS coordinates: https://pmu-lgcdd.gop.pk/wp-content/uploads/2025/03/02-MC-Gujranwala.pdf
- PBS's data-dissemination policy distinguishes open Tier 1/2 products from specifically classified geospatial assets such as block maps, shapefiles and coordinates; some map products require approval/MOU or may carry fees. Therefore, do not assume every PBS GIS layer is free/open for redistribution. Confirm the exact asset's access tier and reuse terms before acquisition or shipping: https://www.pbs.gov.pk/data-dissemination/

## Geography and boundary rules

1. Keep the Pakistan outline, province/territory boundaries, district/tehsil boundaries, local-government boundaries, built-up areas and RAVEN CITY streaming extents as separate layers.
2. Keep source dates and boundary versions. A 2022 administrative dataset, a 2019 municipal boundary and a 2025 planning map must not be silently merged.
3. The Gujranwala detailed-city extent must be reconciled from the latest suitable MC boundary evidence, MC 2013/2019 references, Established Built-up Area (EBA), planning/growth boundaries and dated city/peri-urban context. The full 2,433 km² district is not the municipal city.
4. A peri-urban streaming ring is a game coverage choice around the verified city extent, not a municipal boundary.
5. Preserve existing roads separately from proposed roads. Do not place proposed bypasses, ring roads or road widenings into the drivable network until construction is independently verified.
6. Do not invent rivers, mountain shapes, roads, settlement density, building footprints, city extents or police deployments. Unverified content stays explicitly provisional or absent.
7. Satellite imagery is a validation/reference source only unless its terms explicitly permit redistribution. Do not copy Google Maps/Earth tiles into the game.

## Connected-world streaming model

The national world should be stored as georeferenced source layers and streamed hierarchically:

- **National context:** country/province outlines, major landforms, large rivers, coastline, deserts, mountain systems, major highways and rail corridors.
- **Regional context:** district/tehsil boundaries, secondary roads, settlements, terrain and regional waterways.
- **City detail:** Gujranwala's verified road hierarchy, rail/canal corridors, building footprints, land use, landmarks and public facilities.
- **Street detail:** neighbourhood chunks containing original building/facade assets, sidewalks, traffic, NPCs, businesses, interiors and police/service systems.

Use a quadtree or equivalent hierarchical spatial index for tile selection. Tile IDs are storage/streaming keys only; they do not alter the underlying geography. Keep source coordinates in WGS84, transform to an appropriate metric CRS for mesh creation and distance calculations, and maintain overlap at chunk edges so roads, canals and other long features remain continuous.

Real road lengths, intersections and vehicle speeds must remain plausible. Do not compress the city or alter speeds/travel time to simulate scale. Mobile performance is handled by streaming, LODs, instancing, collision simplification and distance-based simulation—not by changing geographic scale.

## Current implementation status

- **Existing:** Gujranwala OSM extraction pipeline, GeoJSON validator/importer, prototype central-city tile, and polygon-clipping support through `GUJRANWALA_OSM_POLYGON`.
- **Existing but not runtime-verified:** player/camera and mobile controls, geographic importer, city catalogues and the police/vehicle foundations recorded in the canonical ledger.
- **Added in this session:** national source/layer manifest and this source/streaming plan.
- **Not yet acquired/imported:** authoritative Pakistan boundary geometry, selected DEM, national river/landform layers, full Gujranwala municipal polygon and full-city OSM extract.
- **Not yet proven:** successful GitHub Actions GIS build, complete GeoJSON, Godot map import, live player position on the connected national map, visual accuracy or Android performance.

## Acceptance gates

Before a geographic layer is marked complete, record source URL, retrieval timestamp, checksum, licence, CRS, resolution/scale, feature counts and confidence. Validate topology, extent, coordinate order, metric distances and alignment against independent references. Re-fetch the committed data and run structural validation. Runtime and target-device performance are separate gates and must not be implied by a successful data build.


## Boundary-source refinement — 31 December 2026

The PMU-LGCDD 2023–2043 Site Development Zone Structure Plan PDF has now been directly reviewed. It provides a crucial legend distinction between MC Gujranwala Boundary (2013), MC Gujranwala Boundary (2019), Established Builtup Area, PUSP Boundary and Urban Growth Boundary. It separately maps MC Ladhewala Warraich and records MC Gujranwala plan notification dated 29 April 2024. Existing settlement/road classes and proposed structure-plan roads/zones are separately symbolized. The document is a planning-map reference only; no vector polygon has been extracted or georeferenced, so it cannot yet drive the OSM clip.

PBS's current data-dissemination policy page was also reviewed. It describes open-government reuse for Tier 1/2 products with attribution, while specifically classifying block maps/shapefiles/geo-coordinates and requiring attention to asset tier, approval/MOU and possible map-product charges. PBS GIS remains an authoritative reference, but individual boundary files must not be assumed freely downloadable or redistributable without checking their exact terms.

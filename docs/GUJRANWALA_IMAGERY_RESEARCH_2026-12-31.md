# Gujranwala imagery and remote-sensing research — 31 December 2026

## Purpose
This note expands the existing Gujranwala GIS pipeline with independent imagery and observation sources. It is a research/source register, not a claim that a complete city map or licensed image package has been downloaded. Keep it linked to the canonical `docs/PROGRESS_LEDGER.md` and `docs/GUJRANWALA_MAP_SOURCES.md`.

## 1. Satellite and urban-change sources

### Copernicus Sentinel-2
- Official data legal notice: https://cds.climate.copernicus.eu/licences/ec-sentinel
- Browser: https://dataspace.copernicus.eu/browser
- Sentinel data is made available under a free/open EU legal framework that permits reproduction, distribution, communication to the public, adaptation and combination, subject to lawful use and limited exceptions.
- Sentinel-2's 10 m visible/NIR bands are suitable for broad land-cover, water/green-space, industrial expansion, peri-urban edge and temporal-change interpretation. They are **not** detailed enough to trace individual narrow streets, small buildings, shopfronts, road markings or building footprints reliably.
- Production use: use date-stamped cloud-filtered scenes as broad reference/QA layers. Preserve product ID, sensing date, processing baseline, cloud percentage, bands, CRS, pixel size, source URL and processing steps. Do not turn a 10 m raster into falsely precise street geometry.
- Pakistan's separate mapping/Survey of Pakistan compliance requirements must be reviewed before publishing a map of Pakistan or any part of it; an open satellite-data licence does not by itself settle local map-publication clearance.

### The Urban Unit — HMIS spatial layers and urban expansion
- Public HMIS metadata: https://ict.urbanunit.gov.pk/web_hmis_v3/MetaData.php
- Public GIS viewer: https://ict.urbanunit.gov.pk/web_hmis_v3/gis.php
- The public metadata confirms a 2023-24 satellite-derived built-up layer (urban and rural settlements); multi-date urban-expansion layers for Gujranwala for 1995, 2005, 2015, 2022 and 2023; water-supply networks covering Gujranwala (2016-24); sewerage layers covering Gujranwala (2016-24); and railway track/station layers (2014-16 / 2015-16). These vintages differ and must be displayed as historical/dated infrastructure, not assumed current.
- Urban expansion is described as contiguous built-up extent extracted from multi-date high-resolution satellite images and manually refined. It is an urban-growth evidence layer, **not** the MC 2019 legal boundary, street centerlines or individual building footprints.
- The GIS viewer lists Satellite, Streets, Highways, Open Street and Open Topo basemaps. Its Spatial Explorer KML widget explicitly asks the user to upload a WGS84 KML input; do not mistake that tool for an export of the viewer's official layers.
- The HMIS indicator page has a Download column for tabular indicators, but that does not prove that GIS layer geometry is available for bulk download. No public vector download URL, WMS/WMTS/FeatureServer endpoint, direct Gujranwala layer file or commercial redistribution permission has been verified in this research pass.
- Next acquisition route: inspect only documented viewer download controls and public metadata; request the specific Gujranwala built-up, urban-expansion, water-supply and sewerage datasets, CRS, vintage, accuracy, metadata and commercial-game reuse terms from The Urban Unit if no documented GIS download is offered.


### Copernicus Data Space — Sentinel-2 STAC catalogue
- Official STAC documentation: https://documentation.dataspace.copernicus.eu/APIs/STAC.html
- New STAC API endpoint: https://stac.opensearch.dataspace.copernicus.eu/v1/
- New endpoint announcement (16 October 2026): https://dataspace.copernicus.eu/news/2026-10-16-new-sfeos-stac-catalogue-endpoint
- Sentinel-2 L2A collection is catalogued from 2015-06-27 onward. The new STAC endpoint was announced in October 2026; the previous endpoint is scheduled to be replaced on 12 January 2027. The new endpoint documents 60 unauthenticated requests per minute (per IP).
- Copernicus Browser is listed as public/open/free and supports viewing, analysis and downloads at different levels; its current user documentation says a free account is required to use the Browser: https://dataspace.copernicus.eu/ecosystem/services/copernicus-browser and https://documentation.dataspace.copernicus.eu/Applications/Browser.html
- Added `tools/search_gujranwala_sentinel2.py` and `tests/test_gujranwala_sentinel2_search.py`. The tool submits a single STAC Item Search for Sentinel-2 L2A by bbox/date/cloud threshold and saves scene inventory plus footprint GeoJSON. It stores metadata only; no raster assets are downloaded.
- Workflow integration searches a broad Gujranwala regional research envelope (74.0,31.95,74.4,32.35) for 2025-01-01 through 2026-12-31 with cloud cover below 20%, limit 100. This envelope is explicitly **not** an official city/MC/playable boundary. The optional catalogue search is configured to continue if the external API is temporarily unavailable; any returned inventory is included in the workflow artifact.
- No live STAC query has yet been confirmed by the current environment. A catalogue result is not itself a downloaded satellite raster, and Sentinel-2's 10 m bands are not a source for exact building footprints or narrow street geometry.

### OpenAerialMap
- Platform/browser entry: https://openaerialmap.org/
- OpenAerialMap is a discovery and sharing platform for openly contributed aerial imagery.
- Gujranwala-specific coverage, capture dates, spatial resolution and per-image licences have **not** been confirmed. Treat it as a search lead only; never claim coverage until a real image footprint and its metadata/licence have been inspected.


### OpenStreetMap extract fallback — BBBike
- Public Pakistan extract page: https://data.bbbike.org/osm/region/asia/pakistan/
- The page lists a Pakistan PBF extract, weekly updates, and a last update of 27 December 2026 at the time checked; it also links to the Pakistan GeoJSON region polygon. The PBF direct URL is https://data.bbbike.org/osm/pbf/region/asia/pakistan.osm.pbf.
- The extract is OSM-derived and remains subject to ODbL attribution/share-alike obligations. Verify the provider's current page date and licence before every snapshot; do not treat the region polygon as the Gujranwala MC/playable boundary.
- Added `tools/osm_extract_download.py` to try Geofabrik first and BBBike second, clean partial downloads, reject undersized files and record the provider/source URL. Added `tests/test_osm_extract_download.py` for fallback, partial-file cleanup and provider identification.
- Updated the existing `tools/build_gujranwala_osm.py` in place to use the ordered source list, with optional `GUJRANWALA_OSM_PBF_URLS` override, and record the selected provider in source metadata. The default extent remains the tiny central prototype bbox unless a reviewed polygon is supplied.
- This is a fallback route, not proof that the GitHub runner can reach BBBike or that the 166 MB PBF has been acquired. The next CI run must verify actual download and extract execution.

## 2. Street-level imagery candidates

### KartaView
- Platform: https://kartaview.org/
- Photo API documentation: https://kartaview.org/doc/photos
- Sequence documentation: https://kartaview.org/doc/sequences
- FAQ / API access and rate limits: https://kartaview.org/doc/faq
- Public photo lookup accepts WGS84 latitude/longitude and zoom level and returns photo/sequence metadata including capture date, heading, sequence ID and photo location. KartaView documentation says public endpoints generally do not require authentication; its FAQ documents a 100 requests/hour unauthenticated limit (higher limits require a token).
- KartaView states contributed imagery is made available under CC BY-SA 4.0. Verify current platform terms and per-item attribution before any reuse.
- Actual Gujranwala sequence coverage, recency and density have **not** been verified. A direct API request from the current research environment was inaccessible, so no zero-coverage or positive-coverage conclusion is justified.
- Added `tools/probe_gujranwala_kartaview.py`: an explicit-bbox, conservative rate-limited metadata probe. It samples a bounded grid (default max 8 requests, 36.5 seconds between requests), deduplicates photo metadata into GeoJSON points, and writes a provenance/report JSON. It deliberately does not download photo files or copy image URLs into the output.
- Added `tests/test_gujranwala_kartaview_probe.py` for bbox validation, request-budget sampling, coordinate validation and metadata-only output. Tests are committed but not yet executed in a functioning CI runner.
- Do not run against a speculative district-wide bbox. First supply a reviewed city/playable-area extent, then probe a small set of samples and expand only within the documented API request budget.

### Mapillary
- Platform: https://www.mapillary.com/
- Official introduction: https://help.mapillary.com/hc/en-us/articles/115001770269-An-Introduction-to-Mapillary
- Official CC-BY-SA explanation: https://help.mapillary.com/hc/en-us/articles/115001770409-CC-BY-SA-license-for-open-data
- Mapillary documents crowdsourced, geotagged street-level imagery and derived map-feature data; images are shared under CC-BY-SA, with attribution requirements. It offers API/GIS workflows and face/plate blurring.
- The OpenStreetMap Gujranwala locality page links to Mapillary as a possible local imagery source: https://wiki.openstreetmap.org/wiki/Gujranwala
- Actual Gujranwala image/sequence coverage, recency and density were **not** verified in this pass. Check coverage at city scale before relying on it. Keep image metadata (image ID, contributor, capture date, GPS/heading, licence and attribution) if any images are used.
- Derived feature metadata may have separate reuse conditions; do not assume that all Mapillary website tiles, logos, videos or interface graphics are included in the image licence.

## 3. Aerial/drone observation sources

### Explore PK — 2025 Gujranwala 4K drone tours
- 11 May 2025 tour: https://www.youtube.com/watch?v=HNt7QHD-QII
  - Publisher description names Citi Housing, Ghazi Chowk, Wapda Town Clock Tower/Jamia Masjid/Fawara Chowk, Chase Up, Prisma Mall, Kings Mall, Master City, Model Bazar Kashmir Road, Peoples Colony parks/grounds, Purani Chungi, Sheikhupura Road Flyover, Mumtaz Market and Fazal Centre/Fun Dunya.
- 10 April 2025 tour: https://www.youtube.com/watch?v=Z285e4Izt2c
  - Publisher description names Ghanta Ghar, GT Road Flyover, Model Town, railway station, Upper Chenab Canal, Kashmir Park, Mall of Gujranwala, Jinnah Interchange, Chand Da Qila, Master City, Satellite Town Market, Markazi Jamia Masjid, Government College, Sialkot Bypass Chowk, QPS, Gulshan-e-Iqbal Park and General Bus Stand.
- These are useful broad visual-observation routes and landmark cross-check leads. They are not authoritative survey data and upload date is not necessarily the recording date.
- YouTube content remains owned/licensed by its rights holders. Use for observation and location research only; do not download, extract frames/audio, or ship footage/textures without permission or a valid licence.

### Pexels — Gujranwala aerial material
- Aerial highway video: https://www.pexels.com/video/aerial-view-of-gujranwala-city-highway-31590668/
- Aerial photograph (2020 capture): https://www.pexels.com/photo/aerial-view-of-city-on-a-hazy-day-5426249/
- Black-and-white aerial city/canal photograph: https://www.pexels.com/photo/aerial-view-of-a-city-19226891/
- Pexels' licence allows free personal and commercial use subject to its restrictions: https://www.pexels.com/license/ and https://help.pexels.com/hc/en-us/articles/360042295214-Can-I-use-the-photos-and-videos-for-a-commercial-project
- Pexels terms prohibit standalone redistribution; depicted people, brands, logos and third-party works can carry separate rights. If using an image/video in the shipped game, preserve source URL, contributor, download date, licence version and a record of the actual file. Prefer use as a reference or a transformed part of a new original composition, not as a substitute for geographic data.

## 4. Pakistan map-publication compliance gate
- Surveying and Mapping Act, 2014, Section 16 (including the 2020 amendment) is published at: https://pakistancode.gov.pk/pdffiles/administratorfcf78ffe9d6d8bf4a32a275bff4433e7.pdf
- The 2020 amendment text and Survey of Pakistan's public explanation refer to vetting/clearance of maps of Pakistan or any part of Pakistan before use/publication/dissemination/circulation: https://openparliament.pk/app/tables/files/The_Surveying_and_Mapping_%28Amendment%29_Act%2C_2020.pdf and https://nsdi.gov.pk/Detail/OTk4ZjAzYTctNzZlNy00ODkxLTk0MTYtN2E3MTA2YTU1NTEy
- Survey of Pakistan registration portal also describes registration requirements for geospatial surveying/mapping activity: https://www.surveyofpakistan.gov.pk/detail/MDRlMTFkMjktMDRiMy00MDAyLTkzOTQtNGZjYmFlN2ZkNTdi
- This note does not provide a legal interpretation. Before publishing/distributing the Gujranwala map or Pakistan world map in RAVEN CITY, obtain qualified legal guidance and written clarification from Survey of Pakistan about applicable registration, map vetting/clearance, data use and game distribution. Do not assume that an OSM/Copernicus/Pexels licence automatically resolves Pakistan's separate map-publication requirements.
- Preserve source licensing independently from regulatory clearance. Both gates must be satisfied.

## 5. Evidence handling and map-build rules
1. Use satellite imagery for broad geography, water/green cover, land-use and temporal change; use OSM/verified GIS vectors for road/building geometry; use geotagged street imagery and aerial videos to corroborate visible features and architectural character.
2. Keep observation separate from asset reuse. A source can be useful to inspect without granting permission to copy its frames, textures, logos, people or audio.
3. For each evidence item record URL, publisher/contributor, capture date (not merely upload date), retrieval date, licence/terms, location/extent, confidence and intended use (reference-only, derived geometry, or shipped asset).
4. Do not scrape Google Maps/Earth imagery, bypass platform controls, or infer a licence from public visibility.
5. Never infer exact road widths, parcel boundaries, building heights or hidden connections from low-resolution satellite pixels or a single oblique drone frame.
6. Keep MC 2013, MC 2019, EBA, City Tehsil, district, built-up extent and game streaming buffer as separate layers.
7. Do not fabricate missing streets/buildings to fill imagery gaps. Mark uncertain areas provisional and keep real scale.
8. Every accepted imagery layer must have a reproducible source manifest and checksum where the source file can lawfully be retained.

## 6. Research status and next technical actions
- Confirmed metadata/source descriptions: Sentinel-2 open data terms; Urban Unit 2023-24 built-up layer, Gujranwala urban expansion (1995/2005/2015/2022/2023), water supply and sewerage networks, historical railway layers; KartaView public API schema/rate-limit and CC BY-SA 4.0 platform documentation; two named Explore PK aerial tours; three Gujranwala Pexels aerial assets.
- Not confirmed: actual Gujranwala Mapillary/KartaView sequence coverage; OpenAerialMap Gujranwala imagery footprint; direct downloadable Urban Unit imagery/vector; rights to reuse any YouTube video frames; Survey of Pakistan clearance/registration requirements for this particular game's map workflow.
- The KartaView probe script and tests are committed, but no API coverage report has been generated because the current web environment cannot retrieve the API and no reviewed city-scale bbox has been acquired.
- Next: obtain/verify the MC or game playable-area polygon; run the bounded KartaView metadata probe over that reviewed extent; inspect Urban Unit's documented layer-download/API route and reuse terms; acquire cloud-filtered Sentinel-2 scenes with metadata; then fuse permitted observations with the existing OSM importer. Do not change the existing tiny prototype bbox until a reviewed city-scale polygon is audited.

## Verified first remote data build — 31 December 2026

- GitHub Actions run #29 (ID `53012685442`) completed successfully after the complete-way validator correction and the OSM downloader test fix. The run passed the manifest validator, all 17 Python tests, Sentinel-2 catalogue search, official KMZ acquisition/inspection, candidate extraction, OSM build, GeoJSON validation and artifact upload.
- Downloaded QA artifact: `raven-city-gujranwala-osm.zip`, 13,458,804 bytes; artifact SHA-256 `693a5f9470299dd5e3758133a023da7d5d225652c489f5b11dbef0472745c811`; expires 30 January 2027. It contains the GeoJSON prototype, source metadata, validation report, planning KMZ/candidate manifest and Sentinel-2 scene inventory/footprints.
- The OSM snapshot was obtained from Geofabrik (not the BBBike fallback): 159,862,614 bytes; SHA-256 `6d6147d0eb34476a7fa28dcac123fa30b2548c34aa0a51078ca2a76c7dd85079`. The output contains 961 features and 5,526 coordinate pairs: 830 LineString, 40 MultiPolygon and 91 Point features. Tag counts include 796 highway, 43 building, 13 railway, 64 amenity, 13 shop and 5 tourism features.
- Important scope limit: the source extent is still the original 0.02° prototype bbox `[74.17,32.15,74.19,32.17]`, not the complete Gujranwala city. Because `complete_ways` retains all nodes of ways intersecting the selection, the output geometry envelope is `[74.1488972,32.1167679,74.1970082,32.2154429]`; 794 coordinate pairs are outside the selector bbox. The updated validator reports this expected condition and passes structural/integrity checks; later streaming/chunk code must clip or split features at tile boundaries.
- Initial Sentinel-2 single-window inventory returned 100 items, from 3 June 2026 through 17 December 2026, with cloud cover 0.0–19.98% (median 0.355%). The inventory includes tiles T43SCR and T43SDR. A rough central Gujranwala research anchor at (74.18, 32.16) falls within 50 of those 100 returned footprint records, including a 17 December 2026 T43SDR scene reporting 0.0% cloud. This is scene-catalogue evidence only, not a raster download or proof of full-city coverage.
- To avoid silently missing older scenes due the 100-item query cap, updated `tools/search_gujranwala_sentinel2.py` to split the requested date range into six-month windows, deduplicate results and report any period that reaches the page limit. The new multi-period query is pending its next CI verification. Commit: `bffa2c8171c38940bf50ec742643bcbd00423126`; added a date-window regression test in commit `5958826ad9563aaaa7cc725165c3e52a63b63e54`.
- The official district KMZ was downloaded and checksum-verified, but its KML contains zero placemarks/geometries; it cannot provide the MC 2019 boundary. No official MC vector has been acquired.
- The 961-feature OSM file and 100-item Sentinel-2 inventory are generated QA artifacts, not committed as the full playable city. No satellite raster assets, full-city polygon, KartaView sequences, Godot runtime test or Android test are present yet.


## Verified multi-period Sentinel-2 catalogue inventory — 31 December 2026

- Successful workflow run #31 (ID `53012966201`) queried four consecutive six-month windows over the regional research envelope `[74.0,31.95,74.4,32.35]`, using Sentinel-2 L2A and cloud cover below 20%.
- Results: 92 scenes (2025-01-01 to 2025-06-30), 93 (2025-07-01 to 2025-12-31), 86 (2026-01-01 to 2026-06-30), and 85 (2026-07-01 to 2026-12-31), for 356 catalogue records. There were no API search errors and no period hit the 100-item limit.
- Inventory sensing dates range from 4 January 2025 to 17 December 2026. Cloud cover ranges from 0.0% to 19.98%, with median 0.06%. Platform distribution: Sentinel-2C 149, Sentinel-2B 148, Sentinel-2A 59. Tile distribution: T43SCR 184 and T43SDR 172.
- Workflow regression suite passed 18/18 tests, including date windows covering the full requested interval without gaps.
- Artifact: workflow run #31 uploaded `raven-city-gujranwala-osm.zip`, 13,477,358 bytes, GitHub SHA-256 digest `3b307a1456210973b0f6a3a6c43b653ca92d4e18411db787264683f55f1b3eba`.
- This is a catalogue inventory plus footprints, not raster imagery. The research bbox is not a municipal/playable boundary. Do not infer detailed building or road geometry from 10 m Sentinel-2 pixels.


## Additional Urban Unit HMIS boundary evidence — 31 December 2026

- The public HMIS v2 spatial metadata explicitly lists **MC boundary — PLGA 2019**, defining these as city administrative limits under the Local Government Department's Local Government Act 2019: https://ict.urbanunit.gov.pk/web_hmis_v2/public/metadata . The older HMIS public metadata also exposes this same layer description: https://ict.urbanunit.gov.pk/web_hmis/public/metadata .
- The Urban Unit's HMIS v3 user manual describes the GIS viewer's administrative-boundary overlays, including **MC (PLGA 2019)**, and documents layer controls for province/division, district/tehsil, MC, DHA, Cantonment and WADA. It describes the KML tool as uploading user-supplied geometry, not exporting the official MC layer: https://ict.urbanunit.gov.pk/web_hmis_v3/Assets/manuals/user_manual_hmis.pdf (see sections 11.2–11.3).
- The v2 metadata confirms that a layer of the correct legal-boundary class exists in the HMIS catalogue. It does **not** establish that Gujranwala's feature can be downloaded, that the layer is current for the exact MC jurisdiction required, or that commercial game redistribution is permitted. No feature geometry, service endpoint, CRS, positional accuracy or reuse permission was obtained in this research pass.
- Follow-up: use the documented viewer controls to determine whether Gujranwala can be selected and whether an explicit download/export control exists for the selected official MC layer. If not, ask The Urban Unit/PMU for the Gujranwala MC PLGA 2019 geometry, metadata and written game/commercial reuse terms. Do not scrape undocumented endpoints or substitute a drawn KML polygon.


### HMIS viewer export/API clarification — 31 December 2026
- The official HMIS v3 GIS manual documents the printer/export control as a way to generate a high-quality **snapshot of the current map view** for reports; it does not document a vector export of the MC boundary layer. The KML control is documented as KML upload for user-supplied geometry.
- HMIS public landing material mentions APIs in general, but the pages/manual reviewed in this pass do not identify a public spatial feature-service endpoint, WFS/FeatureServer URL, downloadable MC-boundary GeoJSON/Shapefile, or API contract for this layer.
- Therefore no viewer screenshot, map printout, undocumented request endpoint or visual trace is accepted as a replacement for the actual source polygon. The acquisition request should ask specifically for the Gujranwala MC PLGA 2019 feature, native format (SHP/GeoPackage/GeoJSON/KML), CRS, coordinate accuracy, source/vintage, and written commercial game redistribution terms.
- References: HMIS v3 GIS manual sections 11.2–11.4 (https://ict.urbanunit.gov.pk/web_hmis_v3/Assets/manuals/user_manual_hmis.pdf); GIS viewer (https://ict.urbanunit.gov.pk/web_hmis_v3/gis.php); HMIS portal (https://ict.urbanunit.gov.pk/web_hmis/public/).


### HMIS spatial-layer inventory cross-check — 31 December 2026
The public HMIS v2/v3 metadata exposes a useful research inventory beyond the MC boundary class:
- **Administrative context:** province, division, district and tehsil boundaries (metadata vintage May 2023), MC boundary (PLGA 2019), Cantonment and DHA.
- **Transport context:** national highways/highways (2018), motorways (2022), secondary roads (2018), railway track (2014–16) and railway stations (2015–16). These are dated reference layers and must be reconciled with current OSM/official transport sources before use.
- **Urban form:** built-up 2017 and 2023–24, and urban expansion 1995/2005/2015/2022/2023, with Gujranwala explicitly listed among covered cities.
- **Utilities:** Gujranwala is explicitly included in the sewerage-lines 2016–24 inventory; water-supply lines 2016–24 are also listed for Gujranwala in the v3 metadata.
- **Other contextual data:** public schools (2018), electricity network (2010), protected areas (2018), flood extent (2010–14), fault lines/earthquake zones (2022), and 2023–24 night-light mosaic at 10 m resolution (source CBAS; its copyright remains with CBAS).
- Metadata proves layer descriptions, dates and listed city coverage; it does not prove a downloadable vector or a licence for game redistribution. Keep all dated layers as QA/reference evidence, not unverified current operational truth.
- Sources: HMIS v2 metadata https://ict.urbanunit.gov.pk/web_hmis_v2/public/metadata ; HMIS v3 metadata https://ict.urbanunit.gov.pk/web_hmis_v3/MetaData.php ; HMIS GIS viewer https://ict.urbanunit.gov.pk/web_hmis_v3/gis.php .

### KartaView coverage probe queued for CI — 31 December 2026
- Integrated the existing conservative metadata-only probe into the Gujranwala workflow, using only the already configured 0.02° central-city prototype bbox, a 500 m sampling grid, maximum 4 API points, 36.5 seconds between requests, and zoom level 17.
- The step is `continue-on-error` so temporary public API/rate-limit failure cannot block the GIS build. It emits metadata-only GeoJSON and a coverage report; it never downloads photo files or stores photo URLs.
- A zero-result sample will not prove the full city lacks imagery. This is a tiny prototype-tile API smoke/coverage sample, not a full-city street-imagery audit. The run must finish before any coverage statement is made.


## Boundary legal-status update — PLGA 2025 and Gujranwala 2026 demarcation listing (31 December 2026)

- Reviewed the current Punjab legal framework rather than assuming the 2019 local-government demarcation remains operative. The Punjab Local Government Act 2025 was published in the Punjab Gazette on 20 October 2025. Section 6 requires local-area limits to be identified and demarcated by Government order published in the official Gazette; section 7 sets the classification of local governments.
- LG&CD's current Demarcation Notifications Under PLGA 2025 page explicitly lists Gujranwala among districts with a notification entry. The Rules page lists the Punjab Demarcation, Classification and Naming of Local Areas Rules 2025 dated 26 December 2025. The exact Gujranwala notification document, authenticated map, effective date and any later corrigenda were not acquired in this pass.
- The earlier Gujranwala PLGA 2019 order (5 November 2019) identifies Metropolitan Corporation Gujranwala as local area 09100, records a 2017-census population of 2,477,375, and enumerates revenue estates and census blocks. This is now catalogued as historical legal evidence, not automatically as the current boundary.
- The 2025 MC Gujranwala / MC Ladhewala Warraich SDZ structure-plan map depicts MC Boundary 2019 separately from MC 2013, EBA and planning boundaries. This confirms that these boundary classes must remain distinct, but does not resolve the post-2025 legal status.
- Boundary acquisition gate is now: obtain the PLGA 2025 Gujranwala demarcation notification and authenticated map; check effective date, amendments/corrigenda and transition status; reconcile with the 2019 order/map, Cantonment and other special jurisdictions; then acquire the native GIS feature with CRS, accuracy, vintage and written game/commercial reuse terms.
- No current 2025/2026 Gujranwala boundary polygon or vector has been acquired. No geometry was digitized from the PDF or inferred from census blocks. Do not expand the OSM extract until the current legal and playable extent are reviewed.

Sources:
- https://lgcd.punjab.gov.pk/system/files/PLGA_2025.pdf (Punjab Gazette, 20 Oct 2025)
- https://lgcd.punjab.gov.pk/node/889 (PLGA 2025 demarcation notifications; Gujranwala listed)
- https://lgcd.punjab.gov.pk/Rules (2025 demarcation rules dated 26 Dec 2025)
- https://lgcd.punjab.gov.pk/system/files/Gujranwala_8.pdf (2019 Gujranwala demarcation order)
- https://lgcd.punjab.gov.pk/system/files/Gujranwala_10.pdf (2019 succeeding-local-government chart)
- https://pmu-lgcdd.gop.pk/wp-content/uploads/2025/03/02-MC-Gujranwala.pdf (2025 SDZ map; historical/cartographic cross-check only)


### KartaView metadata probe — completed with zero sampled results (31 December 2026)
- GitHub Actions run #34 (ID 53017432588) completed successfully, including the KartaView step and artifact upload.
- Four points were queried inside only the original 0.02° prototype bbox [74.17,32.15,74.19,32.17]. The report records zero photo features, zero unique sequences and no request errors.
- Interpretation: no KartaView imagery was returned at those four sample points. This is not a full coverage query and does not establish that imagery is absent from the rest of Gujranwala or all of the prototype bbox.
- The artifact contains only metadata GeoJSON/report; no images or photo URLs were downloaded. Artifact ID 18350803710, size 13,568,886 bytes, SHA-256 64ba4d7e5434a64ef02e8a8e54ef3713c578d507802a846f89373350d54c30be, expires 30 January 2027.
- Run: https://github.com/mrjoker0001/RAVEN-CITY/actions/runs/53017432588


## Revenue-estate geometry research leads — 31 December 2026
- Official LG&CD Tehsil Council Sadar Gujranwala map: https://lgcd.punjab.gov.pk/system/files/Tehsil%20Council%20Sadar%20Gujranwala.pdf . Issued by the Deputy Commissioner / Demarcation Officer Gujranwala; includes mouza outlines, roads, Cantonment Board, proposed and existing municipal jurisdictions; printed scale 1 inch = 2 km. Its legend uses older local-government classes, so it is not the PLGA 2025 Town Corporation map.
- Official LG&CD Division Wise Demarcation Maps index lists Gujranwala Division: https://lgcd.punjab.gov.pk/node/605 . No 2025 three-Town-Corporation vector/map was retrieved from the accessible indexed material.
- PULSE public GIS: https://lis.pulse.gop.pk/ . Its own disclaimer explicitly says displayed property lines are indicative and must not be used as legal boundaries; full parcel details require login. No public export of the required 2025 local-area boundary was verified.
- PBS GIS states that mauza/urban maps were procured from Boards of Revenue / Local Government and that 2023 census-block boundaries were digitized. This supports a formal request for the underlying mauza/census boundary data but does not prove open download or game redistribution rights: https://www.pbs.gov.pk/gis/ .
- PDMA Gujranwala DDMP 2025 provides district/tehsil/mouza/QH/PC and Cantonment context plus rivers/nullahs; district-scale reference only: https://pdma.punjab.gov.pk/system/files/Gujranwala%20DDMP%202025.pdf .
- These sources are research/cross-check leads only. Do not georeference a scanned map and call it the current PLGA 2025 legal geometry.

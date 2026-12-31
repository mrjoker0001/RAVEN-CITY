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
- The Urban Unit metadata describes multi-date high-resolution satellite-image-derived urban expansion for Gujranwala, including historical years and a 2023 layer in its wider Punjab city set. It says urban extents were algorithmically mapped and manually refined.
- This is a particularly useful independent cross-check for built-up growth and urban edge. It is **not** a substitute for MC 2019 legal boundary, street centerlines or building footprints.
- The viewer's visible KML function is described in the user manual as KML upload for a user's own boundary/site; do not mistake it for a bulk export of the Urban Unit's official layers.
- No downloadable Gujranwala vector/raster layer, API endpoint, or commercial redistribution permission has been verified in this research pass. Next acquisition route: inspect the public viewer's documented downloads/API and request the exact Gujranwala urban-expansion layer, metadata, CRS, vintage, resolution and reuse terms from The Urban Unit if no documented download is offered.

### OpenAerialMap
- Platform/browser entry: https://openaerialmap.org/
- OpenAerialMap is a discovery and sharing platform for openly contributed aerial imagery.
- Gujranwala-specific coverage, capture dates, spatial resolution and per-image licences have **not** been confirmed. Treat it as a search lead only; never claim coverage until a real image footprint and its metadata/licence have been inspected.

## 2. Street-level imagery candidates

### Mapillary
- Platform and overview: https://www.mapillary.com/
- Official introduction: https://help.mapillary.com/hc/en-us/articles/115001770269-An-Introduction-to-Mapillary
- Official CC-BY-SA explanation: https://help.mapillary.com/hc/en-us/articles/115001770409-CC-BY-SA-license-for-open-data
- Mapillary documents crowdsourced, geotagged street-level imagery and derived map-feature data; images are shared under CC-BY-SA, with attribution requirements. It offers API/GIS workflows and face/plate blurring.
- The OpenStreetMap Gujranwala locality page links to Mapillary as a possible local imagery source: https://wiki.openstreetmap.org/wiki/Gujranwala
- Actual Gujranwala image/sequence coverage, recency and density were **not** verified in this pass. Check coverage at city scale before relying on it. Keep image metadata (image ID, contributor, capture date, GPS/heading, licence and attribution) if any images are used.
- Derived feature metadata may have separate reuse conditions; do not assume that all Mapillary website tiles, logos, videos or interface graphics are included in the image licence.

### KartaView
- Platform: https://kartaview.org/
- API/photo documentation: https://kartaview.org/doc/photos
- Open imagery and licence notes: https://kartaview.org/landing/open-imagery
- KartaView describes a public street-level imagery platform with nearby-photo/sequence discovery and CC-BY-SA licensing for contributed imagery.
- The public Gujranwala OSM locality page also links to KartaView. However, actual Gujranwala coverage was not confirmed: a nearby-photo API lookup could not be retrieved in this research environment. Do not infer coverage from the platform's global availability.
- Next: query the official map/API by Gujranwala coordinates in a functioning GIS/network environment, then record only sequences that actually exist, their timestamps, direction and licence.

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
- Confirmed sources: Sentinel-2 open data terms; Urban Unit's Gujranwala urban-expansion metadata; two named Explore PK aerial tours; three Gujranwala Pexels aerial assets; Mapillary and KartaView platform/licence documentation.
- Not confirmed: actual Gujranwala Mapillary/KartaView sequence coverage; OpenAerialMap Gujranwala imagery footprint; direct downloadable Urban Unit imagery/vector; rights to reuse any YouTube video frames; Survey of Pakistan clearance/registration requirements for this particular game's map workflow.
- Next: build a source-coverage matrix for Gujranwala; verify street-imagery sequences by coordinate; inspect Urban Unit download/API options without scraping private endpoints; acquire Sentinel-2 scenes with metadata; then fuse observations with the existing OSM importer and official boundary evidence. Do not change the existing tiny prototype bbox until a reviewed city-scale polygon is acquired and audited.

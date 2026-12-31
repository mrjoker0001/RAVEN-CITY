# Gujranwala Mass Transit System — RAVEN CITY reference

## Official station schedule captured

Source: Punjab Masstransit Authority, *Bidding Documents for Hiring of Security and Safety Services for the Gujranwala Metrobus System (GMBS)*, December 2026, Tender PMA-GMBS/2026/02. The document identifies the Eimanabad–Gakkhar system and publishes Annex III-A with 25 station names, chainage, station access type and bus-stop side.

Official document: https://pma.punjab.gov.pk/system/files?file=Tender+Document_37.pdf

The machine-readable transcription is stored at `godot/data/gujranwala_mass_transit.json`.

## Documented corridor facts

- Approximate corridor length: 31.5 km, Eimanabad Morr to Gakkhar.
- Mode described in the PMA tender: electric buses on a dedicated, access-controlled lane. This is a bus rapid transit / mass-transit bus corridor, not a rail metro line.
- 25 stations in Annex III-A of the December 2026 PMA tender.
- Gondianwala and Sheranwala Bagh are identified as underground stations in that tender.
- Gondalanwala Tunnel is named in the tender.
- Four underpasses are listed in the tender scope of services.
- Eminanabad and Gakkhar depots are identified in the tender.
- Station chainages run from 0+660 (Sabzi Mandi) to 30+185 (Eimnabad Morr).

## Station schedule

| # | Station | Chainage (m) | Access / type |
|---:|---|---:|---|
| 1 | Sabzi Mandi | 660 | At grade, overhead access |
| 2 | Gakkhar | 2,040 | At grade, overhead access |
| 3 | DHA | 4,550 | At grade, underground access |
| 4 | Chenab Gate | 6,331 | At grade, overhead access |
| 5 | Rawhali Cantt | 8,010 | At grade, overhead access |
| 6 | DC Colony | 9,735 | At grade, overhead access |
| 7 | Gulshan Colony | 11,275 | At grade, underground access |
| 8 | Lohinawala | 12,325 | At grade, underground access |
| 9 | Mustafa Colony | 13,800 | At grade, underground access |
| 10 | Industrial State | 15,175 | At grade, underground access |
| 11 | Railway Station | 16,040 | At grade, underground access |
| 12 | General Bus Stand | 16,460 | At grade, underground access |
| 13 | Gondianwala | 17,500 | Underground station |
| 14 | Sheranwala Bagh | 18,325 | Underground station |
| 15 | Sheikhupura Morr | 19,250 | At grade, underground access |
| 16 | Peoples Colony | 20,050 | At grade, underground access |
| 17 | Jinnah Colony | 21,330 | At grade, underground access |
| 18 | Kangni Wala | 22,075 | At grade, underground access |
| 19 | Sialkot Bypass | 23,190 | At grade, underground access |
| 20 | Theri Sensi | 24,240 | At grade, underground access |
| 21 | Chan Da Qila | 25,010 | At grade, underground access |
| 22 | Jalil Town | 26,060 | At grade, underground access |
| 23 | Attawa | 27,400 | At grade, underground access |
| 24 | City Housing | 28,075 | At grade, underground access |
| 25 | Eimnabad Morr | 30,185 | At grade, underground access; terminal |

## Additional visual and route references

- Punjab Transport Department, *Chief Minister Vision Transport 2030*, page 15 (PDF page 18): official architectural-scale model image of the Gujranwala Mass Transit System. It shows an elevated-looking corridor section, green transit vehicles, ramps, station/access structures, road lanes and landscaped edges. Use it to study the approved concept's design language, not as a georeferenced engineering drawing or proof that the whole 31.5 km is elevated: https://transport.punjab.gov.pk/system/files/chief-minister-vision-transport-2030.pdf
- Punjab Government's September 2026 public project summary describes a 31.5 km Yellow Line, 25 stations, 2 underground routes, 10 underpasses, 41 km service roads and signal-free U-turns; treat this as a public progress/overview summary, not the detailed engineering alignment: https://www.youtube.com/watch?v=BYbAdWVjf9U
- APP, 2 October 2026: reports two launched feeder e-bus services, Chan Da Qila–Lohianwala and Khiali–Jinnah/Nandipur. These are feeder routes and must remain separate from the main 31.5 km corridor: https://www.app.com.pk/punjab/two-e-bus-routes-launched-in-gujranwala-cardiology-institute-approved/
- Jahangir Vlogs, “Yellow Line BRT Gujranwala — Ghakhar to Eminabad Full Route | 25 Stations Complete Tour”: on-ground observational reference for corridor context and construction appearance: https://www.youtube.com/watch?v=4A52tUZcdXM
- Punjab Mass Transit Authority route-map page currently lists route maps for other systems; it does not presently provide a Gujranwala route-map download: https://pma.punjab.gov.pk/index.php/route-maps

## Source conflicts and interpretation policy

- Earlier May 2026 approval coverage described 24 stations and 17–19 km underground in-principle; later public project summaries and the December 2026 PMA tender describe 25 stations. The tender's Annex III-A is the controlling source for this station catalogue, while later formal addenda must be checked before treating it as final.
- The PMA tender describes an electric-bus corridor with at-grade station types, two named underground stations, a tunnel and underpasses. Do not infer a rail system from casual use of the word “metro”.
- The official Vision Transport 2030 scale model depicts an elevated-looking portion, while the tender scope describes a dedicated access-controlled lane and does not establish that the whole corridor is elevated. Treat the model as a visual concept reference only; confirm exact structure type section-by-section from approved engineering drawings.
- The official project summary and news coverage mention differing counts for underpasses, stations, depots and underground sections. Preserve source, date and confidence for each claim rather than silently combining counts.

## Map integration rules

1. Station chainage is not a geographic coordinate. Do not turn chainage into latitude/longitude without a surveyed alignment baseline.
2. The official route polyline is still pending. Obtain a georeferenced PMA/NESPAK alignment plan, official GIS/KML, or independently verified survey before placing the corridor precisely.
3. Keep dedicated bus lane, station footprints, access structures, underground station boxes, Gondalanwala Tunnel, underpasses, depots, and construction work zones as separate layers.
4. Separate existing roads from project roadworks, proposed changes and completed infrastructure.
5. Construction state and operational state must be independently represented. Do not depict the system as fully open before verified opening.
6. Feeder services are separate from the main corridor.
7. Use official drawings and field references to guide original modelling; do not redistribute copyrighted engineering sheets, logos or third-party footage without permission.

## Visual production plan

- Model the dedicated corridor and station architecture to match verified project drawings and on-site reference photos.
- Give Gondianwala and Sheranwala Bagh distinct underground entrances and subsurface station environments.
- Recreate the Gondalanwala Tunnel and underpasses as separate traversable structures once exact geometry is verified.
- Add depot yards, electric-bus charging infrastructure, control facilities, pedestrian access, barriers, lighting and road diversions only where supported by references.
- Until alignment data is georeferenced, retain station chainages and names in the data catalogue without inventing map pins.


## Newly verified infrastructure quantities and design reference

The December 2026 PMA tender's Section 3.2.1 also lists:
- Approximately 1,274 corridor pole lights (estimated, subject to confirmation at handover).
- Approximately 555 under-bridge flood lights (estimated, subject to confirmation at handover).
- 27 lighting control panels (estimated, subject to confirmation at handover).
- 10 controlled intersections; Annex III-B in the available tender text says there are 10 but does not disclose their names or chainages.
- Corridor fencing and 4 underpasses.
- Gakkhar Depot: approximately 6 acres, bus parking, charging, workshop and offices.
- Eminanabad Depot and a PMA-GMBS Command and Control Centre are also referenced.

Official source: https://pma.punjab.gov.pk/system/files?file=Tender+Document_37.pdf

### Official concept-model reference

Punjab Transport Department, *Chief Minister's Vision Transport 2030*, page 15 (printed page; PDF page 19), contains an architectural scale model labelled Gujranwala Mass Transit System. It visibly depicts elevated guideway sections, connecting ramps, green articulated transit vehicles, elevated station/access structures, wide roads, barriers, streetlights, landscaped strips and surrounding low-rise development.

Official source: https://transport.punjab.gov.pk/system/files/chief-minister-vision-transport-2030.pdf

Treat this as a design-intent visual reference only. It is not a georeferenced alignment or a construction drawing. The PMA tender describes a dedicated bus lane and refers to an elevated portion through its under-bridge lighting provisions, but does not prove every corridor segment is elevated.

### Official source discrepancies to preserve

The Vision Transport 2030 booklet gives a 31.2 km system, 26 stations, 36 articulated buses, 4 SRT/ART units and 2 depots. The later December 2026 PMA tender describes about 31.5 km, 25 stations and two named terminal depots in its scope. Earlier May 2026 approval coverage described 24 stations and three planned depots. These are source/date-specific figures; do not silently combine them. Use the latest PMA station schedule for the current station catalogue, and retain the booklet's 26-station figure as a documented earlier/alternate official publication pending a formal reconciliation.

### Production implications

- Build a modular corridor kit: at-grade dedicated busway, verified elevated viaduct/ramp modules, station platforms, pedestrian access, tunnel portals, underpasses, road barriers, lighting poles, floodlights and fencing.
- Place each elevated segment only after alignment/engineering evidence confirms it.
- Model the Gakkhar depot with charging bays, bus parking circulation, workshop and office buildings once its parcel boundary is verified.
- Add the lighting assets as corridor-wide systems, but avoid placing exactly 1,274 poles by hand; use measured spacing and verified layout drawings.
- Keep the 10 intersection locations unresolved until an authoritative intersection schedule or route drawing provides their names/chainages.
- Preserve the 31.2/31.5 km and 24/25/26-station differences in source metadata; do not change the station JSON based only on the older booklet.


## EIA document verification — false-positive search result rejected

A search result visually described a "ROUTE - COI MAP" and attributed it to PMA/NESPAK and Gujranwala. Direct inspection of the linked PDF disproved that attribution: the PDF cover is explicitly **Faisalabad Mass Transit System**, dated February 2026, and its contents repeatedly refer to Faisalabad. The map result was a search-index mismatch and MUST NOT be used for Gujranwala route geometry, coordinates, or visual modelling.

Incorrect/mismatched PDF URL (do not use as Gujranwala source):
https://epd.punjab.gov.pk/index.php/system/files/67.%20Fsd%20Mass%20Transit%20EIA%20Report.pdf

Evidence: the PDF cover/title and disclaimer identify Faisalabad Mass Transit Project; its table of contents and survey sections also identify Faisalabad. A search-engine visual summary alone is not adequate source verification.

A June 2026 public-hearing notice confirms that a separate EIA application/report for the **Construction of Yellow Line Mass Transit Project, Gujranwala** existed and was available via EPA Punjab, but the actual Gujranwala EIA PDF was not located in this research pass. The notice lists the public hearing at Quaid-e-Azam Divisional Public School, GT Road, Gujranwala, on 10 June 2026. This is evidence of the EIA process, not a substitute for the report or its route map.

Research references:
- EPA Punjab EIA section: https://epd.punjab.gov.pk/eia_section
- EPA Punjab Gujranwala district office: https://epd.punjab.gov.pk/district_office_gujranwala
- June 2026 hearing notice index: https://www.dailyads.pk/ad/49314/epa-punjab-public-hearing-yellow-line-mass-transit-project-gujranwala-eia-report
- NESPAK advertisement page lists a June 2025 invitation for geotechnical investigations for "Yellow Line Mass Transit Corridor, Gujranwala"; this may help identify project procurement records, but does not itself provide the alignment: https://nespak.com.pk/news/advertisements.html

Next verification steps:
1. Retrieve the actual Gujranwala EIA from EPA Punjab's EIA library or district office; request the report's route/COI map and annexed land-use/traffic drawings.
2. Check PMA-GMBS project page and NESPAK procurement/bidding records for the corridor alignment, station layout, and geotechnical investigation map.
3. Do not digitize or georeference any similarly named Faisalabad or Lahore Yellow Line drawing as a Gujranwala asset.
4. Continue using PMA December 2026 tender station chainages as linear reference only; no station GPS or exact route polyline until a Gujranwala-specific map with coordinate/grid control is verified.


## Additional December 2026 procurement leads

### PMA operating-services tender

PMA's December 2026 GMBS security/safety RFP confirms the 25-station system from Eimanabad to Gakkhar and states that Annex III-A (station details) and Annex III-B (10 intersections with chainage) form part of the RFP. The publicly indexed text confirms the annexes are part of the RFP but does not expose their detailed map geometry in the search extract. The full tender is available at:
https://pma.punjab.gov.pk/system/files?file=Tender+Document_37.pdf

This is an operations/security procurement document, not the EPC engineering drawing set. It is useful for operational layout requirements and chainage-based station/intersection referencing, but should not be treated as a geospatial alignment file.

### Green-belt design procurement lead

A December 2026 tender listing reports that Parks and Horticulture Authority Gujranwala sought consultancy for a comprehensive master plan, detailed design and implementation supervision of green belts along the GT Road Metro Bus Corridor. This indicates a separate corridor-landscaping design package may exist. The tender listing is a lead only; obtain the original PHA notice and any issued drawings before using planting layouts or dimensions:
https://pakopportunities.pk/tender/3436-hiring-of-consultancy-services-for-preparation-of-comprehensive-master

### Source distinction

Keep the Yellow Line GMBS main corridor separate from Gujranwala's existing/announced electric feeder bus routes. Feeder routes are separate transit services and must not be merged into the 31.5 km main corridor geometry without official route data.


## Critical mixed-document discovery — Gujranwala COI drawing embedded in Faisalabad EIA PDF

A deeper page-level text inspection of the EPA-hosted PDF previously rejected as a Faisalabad report revealed a more nuanced result:

- The PDF cover, disclaimer, contents, main project narrative, and later engineering drawings identify it as **Faisalabad Mass Transit System / Orange Line**.
- However, its printed page 1-7, Figure 1.2(a), has a drawing title block explicitly naming **Punjab Mass Transit Authority (PMA), NESPAK, "Gujranwala Mass Transit Corridor, Gujranwala", drawing title "ROUTE - COI MAP"**.
- The following Figure 1.2(b) is a separate COI map whose title block is not identified as Gujranwala in the extracted text.
- This is evidence that a Gujranwala route/COI drawing may have been accidentally included in, or indexed as part of, the Faisalabad EIA PDF. It is NOT proof that the complete PDF is a Gujranwala EIA, nor that the embedded drawing is the final/current alignment.
- Search-index visual extraction describes Figure 1.2(a) as a long east-west corridor with coordinate/grid frame, scale bar, north arrow, proposed alignment, ROW and COI boundary. But the PDF page screenshot could not be retrieved in this research pass, so no coordinates, route shape, road names, or station positions have been transcribed.

PDF URL:
https://epd.punjab.gov.pk/index.php/system/files/67.%20Fsd%20Mass%20Transit%20EIA%20Report.pdf

Relevant page references:
- PDF cover and contents identify Faisalabad: printed cover / opening pages.
- Printed page 1-7, Figure 1.2(a), title block identifies Gujranwala.
- PDF page index around 25 (search result page anchor) contains the COI figure; exact PDF viewer page indexing should be confirmed before digitization.

Required handling:
1. Reinstate this page as a **high-priority candidate Gujranwala source drawing**, not as an accepted alignment dataset.
2. Obtain a direct, high-resolution copy of printed page 1-7 from EPA/NESPAK or the actual Gujranwala EIA package.
3. Verify map labels, north arrow, coordinate reference system, grid ticks, scale, drawing number, revision/date, and approval status from the actual page image.
4. Compare the alignment against the December 2026 PMA station chainages and verified road network.
5. Do not digitize approximate linework from search-result descriptions; do not assume the whole PDF or its other figures apply to Gujranwala.
6. Retain the earlier false-positive warning: the report as a whole is a Faisalabad EIA. Only the single Figure 1.2(a) drawing title block points to Gujranwala, and the apparent document mix-up must be resolved with EPA/PMA/NESPAK.

This correction supersedes the earlier blanket statement that the PDF contains no usable Gujranwala map lead. It remains unsuitable as a complete Gujranwala EIA source, but its embedded Figure 1.2(a) is a promising drawing lead.


## Exact EIA page and additional historic mobility reference — research update

### Candidate Gujranwala drawing pinpointed

The EPA-hosted PDF's extracted page text now identifies the exact candidate drawing location:
- EIA Document No. 5005-01.
- Printed page 1-7.
- Figure 1.2(a), captioned "COI Map of the Proposed Project".
- Drawing title block names Punjab Mass Transit Authority (PMA), National Engineering Services Pakistan (NESPAK), project "Gujranwala Mass Transit Corridor, Gujranwala", drawing "ROUTE - COI MAP".
- The map's extracted visual description reports a north arrow, coordinate/grid frame, scale bar, proposed alignment, ROW and COI markings, and a predominantly west-east corridor that bends at the eastern end.
- The PDF cover, disclaimer, contents, and main project narrative are still explicitly for Faisalabad Mass Transit System. Therefore this is a mixed-document anomaly: Figure 1.2(a) is a candidate Gujranwala drawing embedded in a Faisalabad EIA PDF. Do not label the whole PDF as a Gujranwala EIA.

Direct PDF:
https://epd.punjab.gov.pk/index.php/system/files/67.%20Fsd%20Mass%20Transit%20EIA%20Report.pdf#page=25

The page image could not be downloaded/rendered at sufficient resolution in this research pass. Search-index visual extraction is not a substitute for inspection of the original drawing. No coordinates, scale measurements, station locations, or route polyline have been extracted. The map's coordinate reference system and grid labels still need visual verification.

### Historic Gujranwala public transport network — contextual reference only

Urban Unit publication, "Accessibility and Mobility Audit of Gujranwala Public Transport System", Chapter 4, Figure 4-10, printed page 80, "Proposed Public Transport Network":
https://urbanunit.gov.pk/Download/publications/Files/8/2021/Dilemma%20of%20Accessibility%20And%20Mobility%20In%20Major%20Cities%20Of%20Punjab.pdf#page=90

The map records historical proposed bus routes and stops, railway line and roads. Extracted route labels include:
- Ali ji town to Ferozwala.
- Merajpura to Chan da Qila.
- Noshera Sansi to Mafi wala.
- Qilla Sunder Singh to Sialkot Bypass.

Named road labels include GT Road, Gujranwala Bypass, Kashmir Road, DC Road, Ferozwala Road, Jinnah Road, Prince Road, Hafizabad Road, Rasul Shah Road, Qazafi Road, Sadiq Road, Mianwali Road, Muslim Road, Jail Road, Sheikhupura Road, Nowshera-Sansi Road, Sialkot Bypass and Eminabad Road.

This is a historic planning/mobility study, not proof these bus routes are operating today and not the current Yellow Line alignment. Use only as a dated contextual source to cross-check historic transport corridors and road-name spelling; validate current roads and conditions against current OSM, official planning layers and field observation.

### Research handling
- Prioritize obtaining a high-resolution original of EIA Figure 1.2(a) from EPA Punjab / PMA / NESPAK.
- Request the full Gujranwala Yellow Line EIA package, drawing register, route/COI map, ROW map, station layout, and coordinate reference system.
- Request the June 2025 Gujranwala Yellow Line geotechnical investigation bidding document and any annexed site/alignment plans from NESPAK's advertisements archive.
- Keep the historic Urban Unit map in a separate "legacy_transport_reference" layer; never merge it into the current GMBS route.


## NESPAK primary procurement and consultant confirmation

NESPAK's official advertisements archive lists the following Gujranwala-specific procurement item:
- "Invitation for Bids Yellow Line Mass Transit Corridor, Gujranwala Geotechnical Investigations"
- Publication date: 19 June 2025.
- The archive lists three associated resources: Bidding Document, Technical Evaluation Report, and Financial Evaluation Report.
- Official archive: https://nespak.com.pk/news/advertisements.html

NESPAK's October–December 2025 quarterly newsletter separately confirms that NESPAK is providing consultancy services for the Gujranwala Mass Transit System, describing a 31-km corridor operated with 100% electric buses:
https://nespak.com.pk/pdf/NROCT25.pdf#page=4

These are high-confidence project/procurement provenance records. The archive page's linked bidding/evaluation documents have not yet been individually retrieved and inspected in this pass. The existence of geotechnical procurement records does not itself establish the route alignment or geotechnical borehole locations.

Next retrieval priority: obtain the three linked 19 June 2025 documents from the NESPAK archive, especially the Bidding Document and its scope/site plan annexures. Search for a location schedule, chainage, borehole coordinates, route plan, and drawing register. Do not infer alignment from borehole names without source drawings.


## New construction-progress cross-check — Package 03 station observations

A publicly indexed post attributed to NESPAK's Infrastructure Engineering & Development Division describes active Yellow Line Package 03 station works. It names the following locations and specific construction activities:
- Sialkot Bypass Station — barrel wall and second-pour reinforcement/formwork.
- Theri Sensi / Theri Sani Station — barrel-wall formwork and foundation-bed steel fixing. Spelling differs across public sources; retain both variants until official station register resolves it.
- Chan Da Qila Station — station leg/barrel/lift reinforcement works.
- Jalil Town Station — lift concrete works.
- Attawa / Ataawa Station — lift slab and passageway wall works. Spelling differs across sources; preserve alias pending official register.
- City Housing Station — lift concrete and reinforcement works.
- More Eminabad Station — lift shaft footing reinforcement and first concrete pour.

Source: publicly indexed NESPAK IEID post, surfaced through LinkedIn search:
https://pk.linkedin.com/in/abubakar-shahzad-9564b9375

Confidence and limitations:
- Useful as evidence of named Package 03 construction locations and broad work stages, but not a signed engineer's progress certificate.
- Do not infer exact GPS coordinates, completion percentages, station geometry, or the package boundary from the post.
- Station name variants (Theri Sensi/Theri Sani; Attawa/Ataawa; Eminabad/More Eminabad) need reconciliation against the official PMA Annex III-A register.
- Treat the post as a dated public observation; obtain original post date and project-issued drawings before using as final status metadata.

### Visual construction reference lead

A publicly indexed NESPAK IEID post/repost includes a construction progress time-lapse described as showing Chan Da Qila, Chakkar Depot, Eminabad Depot, Pindi Bypass Tunnel Exit and Lahore-side Tunnel Entry. These are potential real-world visual reference targets for future field/vlog cross-checks. No footage frames are to be copied into game assets without permission; use only as observational reference and verify locations independently.

### Important distinction: route vs package progress

Station progress observations are not route alignment evidence. The current 25-station chainage register remains the controlling station list for data modelling. Package-level social posts are kept in a separate progress-observation layer, not merged into station coordinates or engineering geometry.


## NESPAK official project portfolio and newsletter cross-check

### Official ongoing-project listing
NESPAK's official Ongoing Projects page lists "Gujranwala Mass Transit System" as an active domestic project:
https://nespak.com.pk/projects/ongoing-projects.html

This independently confirms the project is in NESPAK's active portfolio. The listing is a project identity/provenance source, not a source for route geometry.

### NESPAK January–March 2026 newsletter
NESPAK's official newsletter reports a Gujranwala Mass Transit System progress review meeting chaired by the Punjab Transport Minister and attended by Transport Department officials, FWO and NESPAK senior management. It says planning, design and execution timelines were reviewed and coordination/quality were emphasized:
https://nespak.com.pk/pdf/NRJAN26.pdf#page=8

### NESPAK April–June 2025 newsletter
NESPAK's official newsletter refers to the project as the "Gujranwala Bus Rapid Transit (BRT) Project" and states NESPAK had an advisory/technical role, with feasibility, design, socio-economic, land acquisition and environmental mitigation issues discussed:
https://nespak.com.pk/pdf/NRAPR25.pdf#page=4

### NESPAK October–December 2025 newsletter
Previously recorded: NESPAK says it is providing consultancy for a 31-km mass-transit corridor using 100% electric buses:
https://nespak.com.pk/pdf/NROCT25.pdf#page=4

### Official project observations — package 03
A publicly indexed NESPAK IEID Package 03 post provides station-level construction activity observations at Sialkot Bypass, Theri Sani, Chan Da Qila, Jalil Town, Ataawa, City Housing and More Eminabad:
https://pk.linkedin.com/in/abubakar-shahzad-9564b9375

The latest indexed repost also describes the wider work fronts as underpasses, station structures, drainage, road widening, excavation, steel reinforcement and concrete works:
https://pk.linkedin.com/in/hamna-tariq-259691294

These are public progress observations, not approved as-built drawings or survey records. They do not provide GPS locations or reliable percentage-complete values.

### Current distinction for RAVEN CITY
- GMBS main corridor: 31.5 km electric-bus BRT/mass-transit corridor, 25 stations in the December 2026 PMA tender.
- Feeder electric bus routes: separate local services, initially reported as Chan Da Qila–Lohianwala and Khiali–Jinnah/Nandipur in October 2026.
- Historic Urban Unit bus routes: legacy proposed network only.
Do not merge the three systems into a single route network.


## Direct PDF text inspection of candidate COI page — confirmed page structure

The EPA-hosted PDF was opened as a full PDF text source and the relevant section inspected directly (not only search-result snippets). The extracted PDF text confirms:
- Figure 1.2(a) appears after the report's printed page 1-6 and before printed page 1-8; its footer explicitly reads EIA Document No. 5005-01, Page No. 1-7.
- Its drawing title block explicitly identifies PMA, NESPAK, "Gujranwala Mass Transit Corridor, Gujranwala", and "ROUTE - COI MAP".
- The extracted map description records a north arrow, coordinate/grid frame, scale bar, a predominantly west-east corridor, an eastern bend, and colored proposed-alignment / ROW / COI markings.
- The same PDF's cover, disclaimer, Figure 1.1, main project narrative, and subsequent figures identify Faisalabad Orange Line. This remains a mixed-document anomaly; the drawing title block is the only evidence tying Figure 1.2(a) to Gujranwala.
- Figure 1.2(b) is a separate map on printed page 1-8. Its extracted title block says only "COI MAP" and does not identify Gujranwala in the extracted text. Do not assume it belongs to Gujranwala.

PDF viewer URL targeting the figure:
https://epd.punjab.gov.pk/index.php/system/files/67.%20Fsd%20Mass%20Transit%20EIA%20Report.pdf#page=25

The PDF viewer's page screenshot endpoint returned an access error during this pass. Therefore the map's grid labels, CRS, exact coordinates, scale-bar value, drawing number/revision, and alignment linework have NOT been visually verified or digitized. The candidate is elevated to "document-text confirmed / map-image pending", not "approved alignment".

Research decision:
- Retain Figure 1.2(a) as the highest-priority candidate Gujranwala route/COI drawing.
- Request a clean original from EPA Punjab, PMA or NESPAK, with its drawing register and approval/revision history.
- Once obtained, georeference using its printed grid/CRS and independently validate against the PMA Annex III-A station chainages and verified road/rail/canal features.

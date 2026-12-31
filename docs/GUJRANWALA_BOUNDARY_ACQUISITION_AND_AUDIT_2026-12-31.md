# Gujranwala boundary acquisition and audit notes — 31 Dec 2026

## Confirmed public source leads

1. **PMU-LGCDD Gujranwala planning portal**  
   https://pmu-lgcdd.gop.pk/gujranwala/  
   The portal lists District Gujranwala KMZ and separate municipal / urban-settlement planning resources. Its district KMZ is not automatically the MC Gujranwala polygon; inspect the layers and labels before selecting any boundary.

2. **MC Gujranwala & MC Ladhewala Warraich SDZ Structure Plan (2023–2043)**  
   https://pmu-lgcdd.gop.pk/wp-content/uploads/2025/03/02-MC-Gujranwala.pdf  
   The plan distinguishes the MC boundary (2013), MC boundary (2019), established built-up area, PUSP boundary and urban growth boundary. These are different concepts and must not be conflated. The PDF is a cartographic reference, not a ready-to-use vector boundary.

3. **Punjab LG&CD Metropolitan Corporation Gujranwala map**  
   https://lgcd.punjab.gov.pk/system/files/Metropolitan%20Corporation%20Gujranwala.pdf  
   The map depicts proposed metropolitan corporation, existing municipal corporation, tehsil and mouza context. The proposed metropolitan extent is not interchangeable with the existing MC boundary.

4. **OCHA / HDX Pakistan COD-AB**  
   https://data.humdata.org/dataset/cod-ab-pak  
   Useful for national, province, district and tehsil context. It does not provide the required municipal MC polygon; source vintage and licence must be checked before reuse.

5. **JICA / GWMC Integrated Solid Waste Management Master Plan (2015)**  
   https://gwmc.com.pk/media/downloads/iswm-master-plan-in-gujranwala-volume-01.pdf  
   Useful historical map context for city, peri-urban and district distinctions, corridors and settlements. Not a current legal boundary.

## Boundary selection rule

The game-coverage polygon must be explicitly named and documented. Prefer a current, authoritative vector MC boundary where its status and reuse terms are clear. If that cannot be obtained, keep the extent marked unresolved; do not digitize a screenshot and label it official. A separately named peri-urban / streaming buffer may be added later, but it must not overwrite the municipal boundary.

## New structural audit tool

Run after acquiring a candidate Osmosis polygon:

```bash
python tools/validate_gujranwala_boundary_poly.py path/to/candidate.poly --report boundary_audit.json
```

The tool checks WGS84 coordinate ranges, finite coordinates, ring closure, minimum vertices, outer-ring presence, hole containment (first-point test), non-zero extent and approximate area. It does not certify legal status, currentness, self-intersection-free topology or city coverage. A passed report is only a structural gate.

## Next gate

1. Acquire the actual vector layer or an officially supplied KML/KMZ.
2. Record exact layer name, publisher, date/version, licence/permission, retrieval date and SHA-256.
3. Compare it with the MC 2019 and 2023–2043 planning references and the historical JICA map.
4. Review boundary differences with explicit categories: current MC, historical MC, built-up area, proposed metropolitan extent and peri-urban buffer.
5. Only after review, convert the chosen polygon to Osmosis .poly and run the audit tool.
6. Then run the existing OSM builder with `GUJRANWALA_OSM_POLYGON`; keep source metadata and the existing importer contract.

## Status

No verified MC boundary vector has yet been acquired in this development workflow. The current 0.02° prototype bbox remains the only configured extraction extent. No full-city GeoJSON is claimed.


## PLGA 2025 Gazette discovery — revised boundary acquisition gate (31 December 2026)

### Gazette order and corrigendum
- LG&CD's official PLGA 2025 demarcation index lists Gujranwala: https://lgcd.punjab.gov.pk/node/889 .
- Gujranwala order: No. SOR(LG)5-1/2026(Gujranwala), dated 2 March 2026, made under sections 6(1) and 8 of PLGA 2025; published as Punjab Gazette Notification 35 of 2026 on 4 March 2026.
- A mirrored Gazette PDF containing the order and its later corrigendum was retrieved at https://therealtimeofficial.com/wp-content/uploads/2026/07/Demarcation-Notification-under-PLGA-2025-GUJRAWALA_Revised.pdf . The official LG&CD page lists Gujranwala, but the direct official-hosted PDF URL was not resolved in this pass. Treat the mirror as a transcription source only pending an authenticated official copy.
- Corrigendum dated 25 March 2026, published in the Gazette on 30 March 2026, revises selected revenue-estate population figures and totals. Use the corrected figures recorded in the JSON dataset.
- Three Gujranwala urban local areas are listed:
  - Town Corporation Khiali Town — 19 revenue estates; 42 UCs; corrected total 1,039,575.
  - Town Corporation Aroop Town — 25 revenue estates; 38 UCs; corrected total 945,186.
  - Town Corporation Peoples Town — 22 revenue estates; 35 UCs; corrected total 918,911.
  - Combined reference total: 66 estate entries, 115 UCs and 2,903,672 population. The Gazette table's population reference year is not explicitly assigned in this dataset.
- Other local governments in the same district order (Kamoke, Qila Dedar Singh, Nowshera Virkan, Tatlay Aali, Sadhoki, Nokhar, Wahndo and Tehsil Councils) remain distinct district units, not automatically part of the Gujranwala continuous urban city area.

### Data now committed
- `godot/data/gujranwala_plga_2025_demarcation.json` contains a structured transcription of the three Town Corporations and corrected revenue-estate population figures. It explicitly records that no polygon geometry, coordinates or CRS are included and that the official-hosted PDF was not verified.
- `tests/test_gujranwala_plga_2025.py` verifies order/corrigendum identifiers, the 19/25/22 estate counts, corrected totals, arithmetic reconciliation and the no-geometry status.
- The existing OSM workflow now runs this test in its normal unittest suite and includes the JSON reference in the uploaded QA artifact.

### Revised spatial decision
- Keep Khiali, Aroop and Peoples Town as three separate PLGA 2025 administrative layers. A combined playable urban footprint is only a derived candidate after obtaining the actual revenue-estate/Town Corporation geometry and testing adjacency, gaps, enclaves and special jurisdictions.
- Do not assume the three polygons are contiguous, do not create a combined boundary from population lists, and do not treat their total population as an area estimate.
- Keep the 2019 MC boundary, Cantonment, 2015 JICA city/peri-urban outlines, built-up extent and game streaming buffer separate.
- Official LG&CD division-wise demarcation map index: https://lgcd.punjab.gov.pk/node/605 . A 2025 Gujranwala geometry/map has not yet been downloaded or authenticated from this index.

### Next acquisition gate
1. Obtain an authenticated official copy of Gazette Notification 35 of 2026 and the 25/30 March corrigendum.
2. Request native current GIS geometry for each Town Corporation and its component revenue estates, with cadastral/revenue-estate IDs, CRS, accuracy, map date and update history.
3. Request the 2019 MC polygon and any continuity/transition notification separately.
4. Verify special jurisdictions, particularly Cantonment, and compare the Town Corporation polygons with OSM, the 2015 JICA map, 2025 MC structure plan and built-up layers.
5. Only then define the combined city play area and streaming buffer, generate a reviewed Osmosis .poly, run structural/topology/area QA, and expand OSM extraction.

No full-city polygon or full-city OSM extract is claimed.


## Further official geometry leads — revenue estates / mouzas (31 December 2026)
- The official LG&CD **Tehsil Council Sadar Gujranwala** map is issued by the Deputy Commissioner / Demarcation Officer Gujranwala. It shows mouza boundaries, roads, Cantonment Board and proposed/existing municipal jurisdictions at a printed scale of 1 inch = 2 km: https://lgcd.punjab.gov.pk/system/files/Tehsil%20Council%20Sadar%20Gujranwala.pdf . This is an older administrative map with PLGA 2019-era municipal classes, not the new PLGA 2025 Town Corporation boundary.
- It provides useful revenue-estate name cross-checks (e.g. Arup, Nandipur, Lohian Wala, Abdal, Sango Wali, Chak Jagna, Jandiala Baghwala, Rattoki, Ado Rai, Chian Wali, Eminabad and Thatha Panj Hattan), but its map image is not a verified current vector.
- The LG&CD Division Wise Demarcation Maps index lists Gujranwala Division: https://lgcd.punjab.gov.pk/node/605 . A PLGA 2025 three-Town-Corporation map was not yet located in the accessible indexed files.
- PULSE public GIS (https://lis.pulse.gop.pk/) is based on Mussavie maps, but its own disclaimer says property lines are indicative and not legal boundaries; complete parcel details require login. No public Town Corporation export was verified.
- PBS GIS explains that mauza/urban maps were sourced from Boards of Revenue / Local Government and that 2023 census-block boundaries were digitized; request geometry through PBS/Revenue rather than assume open download: https://www.pbs.gov.pk/gis/ .
- PDMA Gujranwala DDMP 2025 has district/tehsil/mouza, QH/PC and Cantonment context and hydrology/hazard maps, useful only as broad cross-check: https://pdma.punjab.gov.pk/system/files/Gujranwala%20DDMP%202025.pdf .
- Current geometry gate remains unchanged: obtain authenticated PLGA 2025 Town Corporation and revenue-estate polygons; do not digitize these map images and label them current law.


### Corrigendum sequence caveat
- The final mirrored Gazette copy's 30 March 2026 page is headed “TO BE SUBSTITUTED BEARING NOTIFICATION OF EVEN NUMBER DATED 14.03.2026”, followed by a 25 March 2026 corrigendum to Notification 35 of 2026. The 25 March text appears to substitute an earlier corrigendum dated 14 March; that earlier version was not found.
- The structured dataset now records the replacement date and uses the 25 March substituted text. Obtain both the 14 March and 25 March versions from LG&CD before treating the correction history as fully authenticated.

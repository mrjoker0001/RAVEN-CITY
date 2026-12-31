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

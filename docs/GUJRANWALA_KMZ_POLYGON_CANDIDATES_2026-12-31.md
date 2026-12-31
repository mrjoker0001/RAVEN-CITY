# Gujranwala planning KMZ polygon candidate extraction — 31 Dec 2026

## Official source distinctions confirmed

The PMU-LGCDD Gujranwala page exposes separate MC Gujranwala SDZ plan material and a District Gujranwala KMZ. The district KMZ must not be assumed to be the MC polygon.

The official MC Gujranwala & MC Ladhewala Warraich SDZ structure plan (2023–2043) legend explicitly distinguishes MC Boundary (2013), MC Boundary (2019), PUSP Boundary and Urban Growth Boundary. It records MC Gujranwala plan notification dated 29 April 2024. These boundaries describe different vintages/planning concepts and are not interchangeable.

The Punjab LG&CD administrative map separately depicts an existing Municipal Corporation boundary and a proposed Metropolitan Corporation boundary. The proposed metropolitan area is not automatically the current municipal boundary.

## New candidate extraction utility

```bash
python tools/extract_gujranwala_boundary_candidates.py district_gujranwala_official.kmz \
  --out gujranwala_boundary_candidates.geojson \
  --manifest gujranwala_boundary_candidates_manifest.json
```

The script extracts all polygon placemarks from all KML documents in the KMZ, preserving names, folder hierarchy, descriptions, polygon holes and multi-polygons. It records the source archive SHA-256 and creates a candidate manifest.

**No candidate is selected automatically.** The output is an inventory for human/source review. Each candidate must be identified by exact layer name and compared with official planning references before any polygon can be promoted to the playable city boundary.

## Source links

- PMU-LGCDD Gujranwala portal: https://pmu-lgcdd.gop.pk/gujranwala/
- Direct MC Gujranwala SDZ plan PDF: https://pmu-lgcdd.gop.pk/Land_Use_Plan/Gujranwala/SDZ/MC_Gujranwala.pdf
- Published MC Gujranwala & MC Ladhewala Warraich SDZ plan (2023–2043): https://pmu-lgcdd.gop.pk/wp-content/uploads/2025/03/02-MC-Gujranwala.pdf
- Punjab LG&CD existing/proposed metropolitan map: https://lgcd.punjab.gov.pk/system/files/Metropolitan%20Corporation%20Gujranwala.pdf
- District Gujranwala KMZ: https://pmu-lgcdd.gop.pk/Land_Use_Plan/LUP_KML/District_Gujranwala.kmz

## Next acceptance gate

1. Run the existing KMZ inspector and new polygon candidate extractor on the same downloaded KMZ.
2. Inspect candidate names, folder hierarchy, coordinate extents and geometry types.
3. Identify which candidate, if any, represents the currently intended municipal boundary. Do not infer this from geographic size alone.
4. Compare against MC Boundary 2019 and notified plan material; record source vintage, authority, legal status and reuse terms.
5. Convert only the reviewed candidate to Osmosis .poly and run the existing boundary validator.
6. Keep district, proposed metropolitan, MC 2013, MC 2019, established built-up area, urban growth boundary and any game streaming buffer as separately named layers.

## Current limitation

The public KMZ download has not yet succeeded in the current development environment, so no candidate geometries or full-city extent are claimed. The current prototype OSM bbox remains unchanged.

# Gujranwala Yellow Line — 31 December 2026 verification note

Branch: develop-gujranwala-city
Purpose: preserve newly checked source facts without inventing route geometry.

## 1. PMA December 2026 operating-services RFP — direct inspection

Source: Punjab Masstransit Authority, Tender PMA-GMBS/2026/02, December 2026.
URL: https://pma.punjab.gov.pk/system/files?file=Tender+Document_37.pdf

Directly inspected sections:
- Section 3.2.1: approximately 31.5 km between Eminabad and Gakkhar; electric buses on a dedicated, access-controlled lane.
- 25 stations; Gondalanwala Station is associated with the Gondalanwala Tunnel; Sheranwala Station is separately identified.
- Scope lists 4 underpasses, corridor fencing, approximately 1,274 pole lights, approximately 555 under-bridge flood lights, 27 lighting-control panels and 10 controlled intersections. Quantities are estimates subject to handover confirmation.
- Gakkhar depot is described as approximately 6 acres with bus parking, charging, workshop and offices. Eminanabad depot and a PMA-GMBS Command and Control Centre are also referenced.
- Annex III-A provides station chainage (RD), spacing, station/access type, bus-stop side and remarks.
- Annex III-B in the accessible tender text only says there are 10 intersections; names and chainages are blank/not exposed. Do not fabricate them.
- Tender's operational-hours statements differ within the document: Section 3.2.1 says about 06:15–23:00 subject to PMA, while another paragraph gives 06:00–22:00 subject to change. Do not hard-code a final timetable from this RFP.

## 2. Station schedule — verified fields

The full 25-station schedule is already stored in `godot/data/gujranwala_mass_transit.json`. Important additional fields directly verified in Annex III-A:
- Package I: stations 1–8.
- Package II: stations 9–18.
- Package III: stations 19–25.
- Access type is not the same as station vertical alignment. Most are labelled “AT GRADE WITH OVER HEAD ACCESS” or “AT GRADE WITH UNDERGROUND ACCESS”; only Gondianwala and Sheranwala Bagh are labelled “UNDERGROUND STATION”.
- Bus-stop side is specified per station (both sides or left side); Sheranwala Bagh has “-”.
- “WITHOUT BYPASS LANE” appears in remarks for Sabzi Mandi, Gakkhar, Chenab Gate, Rawhali Cantt, DC Colony, Sheranwala Bagh and Chan Da Qila; Eimnabad Morr is marked terminal.
- Do not reinterpret “underground access” as an underground station. Keep access architecture separate from platform/station type.

## 3. COI drawing candidate — mixed-document anomaly, not accepted map geometry

EPA-hosted PDF:
https://epd.punjab.gov.pk/index.php/system/files/67.%20Fsd%20Mass%20Transit%20EIA%20Report.pdf#page=25

Direct PDF inspection confirms:
- The PDF cover, disclaimer, contents and main narrative identify the Faisalabad Mass Transit System / EIA (February 2026).
- Extracted text for printed page 1-7, Figure 1.2(a), identifies a drawing title block as PMA / NESPAK, “Gujranwala Mass Transit Corridor, Gujranwala”, drawing title “ROUTE - COI MAP”.
- The following Figure 1.2(b) must not be assumed to be Gujranwala.
- The PDF page text indicates a map with north arrow, grid frame, scale bar, proposed alignment, ROW and COI markings. However the actual high-resolution page image, grid values, CRS, drawing revision/date and approval status have NOT been visually verified.
- This is a promising source lead but remains quarantined. Do not digitize, georeference, derive GPS, or place station pins from the search visual summary or this mixed PDF until EPA/PMA/NESPAK confirms the original drawing page.

## 4. Production and data rules

1. Keep the main Yellow Line BRT corridor separate from the two feeder e-bus routes.
2. Keep station chainage as a linear reference only; it is not latitude/longitude.
3. Model station type, access type, bypass-lane presence, bus-stop side, underground boxes, tunnel, underpasses, depots and construction state as separate attributes/layers.
4. Do not assume the whole corridor is elevated from the Vision Transport 2030 concept model.
5. Do not label the corridor open/operational until an authoritative opening notice confirms it.
6. Preserve conflicting source quantities with source dates; do not merge 4/9/10/12 underpass counts or 24/25/26 station counts into one unsupported claim.
7. No exact corridor polyline or station coordinates until a Gujranwala-specific georeferenced PMA/NESPAK drawing or verified GIS/survey is obtained.

## 5. Next research actions

- Obtain the original high-resolution printed page 1-7 drawing directly from EPA Punjab, PMA or NESPAK and verify drawing number, revision, scale, coordinate reference system and grid labels.
- Retrieve the actual Gujranwala Yellow Line EIA report from EPA Punjab's EIA library/district office; do not substitute the Faisalabad EIA.
- Retrieve the NESPAK June 2025 geotechnical investigation bidding document and its technical/financial evaluation reports from the official advertisement listing.
- Seek the approved station GA drawings, tunnel/underpass cross-sections, depot layout and route chainage plan.
- Once verified source material exists, georeference and QA the route against current OSM/official road geometry before any Godot placement.


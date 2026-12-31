# Gujranwala Mass Transit System — RAVEN CITY reference

## Official station schedule captured

Source: Punjab Masstransit Authority, *Bidding Documents for Hiring of Security and Safety Services for the Gujranwala Metrobus System (GMBS)*, December 2026, Tender PMA-GMBS/2026/02. The document identifies the Eimanabad–Gakkhar system and publishes Annex III-A with 25 station names, chainage, station access type and bus-stop side.

Official document: https://pma.punjab.gov.pk/system/files?file=Tender+Document_37.pdf

The machine-readable transcription is stored at `godot/data/gujranwala_mass_transit.json`.

## Documented corridor facts

- Approximate corridor length: 31.5 km, Eimanabad Morr to Gakkhar.
- Mode described in the PMA tender: electric buses on a dedicated, access-controlled lane.
- 25 stations in Annex III-A.
- Gondianwala and Sheranwala Bagh are identified as underground stations.
- Gondalanwala Tunnel is named in the tender.
- Four underpasses are listed in the scope-of-services table.
- Eminanabad and Gakkhar depots are identified.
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

- Punjab Transport Department, *Chief Minister Vision Transport 2030*, page 15 (PDF page 18): official architectural-scale model image of the Gujranwala Mass Transit System. Use it to study the intended design language and broad infrastructure composition, not as a georeferenced plan: https://transport.punjab.gov.pk/system/files/chief-minister-vision-transport-2030.pdf
- Jahangir Vlogs, “Yellow Line BRT Gujranwala — Ghakhar to Eminabad Full Route | 25 Stations Complete Tour”: on-ground observational reference for corridor context and construction appearance: https://www.youtube.com/watch?v=4A52tUZcdXM
- Punjab Mass Transit Authority route-map page currently lists route maps for other systems; it does not presently provide a Gujranwala route-map download: https://pma.punjab.gov.pk/index.php/route-maps

## Map integration rules

1. Station chainage is not a geographic coordinate. Do not turn chainage into latitude/longitude without a surveyed alignment baseline.
2. The official route polyline is still pending. Obtain a georeferenced PMA/NESPAK alignment plan, official GIS/KML, or independently verified survey before placing the corridor precisely.
3. Keep dedicated bus lane, station footprints, access structures, underground station boxes, Gondalanwala Tunnel, underpasses, depots, and construction work zones as separate layers.
4. Separate existing roads from project roadworks, proposed changes and completed infrastructure.
5. Construction state and operational state must be independently represented. Do not depict the system as fully open before verified opening.
6. Feeder services are separate from the main corridor. October 2026 reporting identifies Chan Da Qila–Lohianwala and Khiali–Jinnah/Nandipur e-bus routes; do not merge them into the 31.5 km alignment.
7. Use official drawings and field references to guide original modelling; do not redistribute copyrighted engineering sheets, logos or third-party footage without permission.

## Important distinction

Public announcements have varied in their reported station count and underground length. For this project data file, the December 2026 PMA tender's Annex III-A is the controlling source for the 25 station names and chainages. Any later formal revision/addendum should supersede this transcription after review.

## Visual production plan

- Model the dedicated corridor and station architecture to match verified project drawings and on-site reference photos.
- Give Gondianwala and Sheranwala Bagh distinct underground entrances and subsurface station environments.
- Recreate the Gondalanwala Tunnel and four underpasses as separate traversable structures once exact geometry is verified.
- Add depot yards, electric-bus charging infrastructure, control facilities, pedestrian access, barriers, lighting and road diversions only where supported by references.
- Until alignment data is georeferenced, retain station chainages and names in the data catalogue without inventing map pins.

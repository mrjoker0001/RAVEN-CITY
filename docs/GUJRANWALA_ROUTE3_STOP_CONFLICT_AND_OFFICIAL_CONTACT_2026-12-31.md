# Route 3 stop-count discrepancy and official verification path (31 Dec 2026)

## Stop-list discrepancy confirmed

Two reports published 19 December 2026 describe the Gujranwala electric-bus Route 3 notification/map differently:

- ProPakistani reproduces a 25-name stop list attributed to a Punjab Mass Transit Authority notification:
  https://propakistani.pk/2026/12/19/punjab-to-launch-15-electric-buses-on-20-5km-route/
- UrduPoint reproduces a route map captioned as a Punjab Mass Transit Authority map and lists 26 stops:
  https://www.urdupoint.com/commercial/news/gujranwala-electric-bus-route-3-starts-28-december-with-15-buses-n1661.html

The extra name in the 26-stop version is **Gali Wala Peha**, between Awan Chowk and Alam Chowk. The 25-name list moves directly from Awan Chowk to Alam Chowk.

The game data has been revised to preserve both source-specific variants rather than silently choosing one. See `godot/data/gujranwala_feeder_bus_routes.json` schema version 2. No GPS positions or route polyline are inferred from stop names.

## Official verification channels

The Punjab Mass Transit Authority's eTransit Punjab portal identifies PMA, Punjab Transport Company and PITB as platform partners and advertises journey planning, real-time schedules, stop-wise arrivals and service interruption notices:
https://etransit.punjab.gov.pk/about

Official PMA eTransit contact page lists:
- Helpline: 1762
- Email: info@pma.punjab.gov.pk
- Address: 5th Floor, Arfa Software Technology Park, Lahore
https://etransit.punjab.gov.pk/contact

This is the appropriate official route to request the Route 3 notification/map, exact stop list, service start confirmation, stop coordinates or route GIS. The published contact page is not itself proof that Route 3 map files are downloadable.

## Separate Yellow Line reminder

Do not conflate the Route 3 feeder service with the Gujranwala Yellow Line / Gujranwala Metrobus System. The December 2026 PMA operations tender describes the latter as a 31.5 km dedicated, access-controlled electric-bus corridor between Eminabad and Gakkhar with 25 stations:
https://pma.punjab.gov.pk/system/files?file=Tender+Document_37.pdf

The feeder route and the dedicated Yellow Line corridor are distinct systems and must have separate route IDs, stop lists, geometry and in-game signage.

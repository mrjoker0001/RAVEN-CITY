# Gujranwala feeder bus Route 3 and build-pipeline status (31 Dec 2026)

## Electric-bus feeder Route 3

A separate feeder-bus dataset has been added at:

- `godot/data/gujranwala_feeder_bus_routes.json`

It records the reported Route 3 from Chan Da Qila Chowk to Sialkot Bypass Chowk:
- Announced length: 20.5 km.
- Announced fleet: 15 electric buses.
- Announced start date: 28 December 2026.
- Published stop sequence: 26 stops, including Tablighi Markaz, Canal View, Wapda Town, Industrial Estate No. 2, Khiali Bypass, Sim Nala, Malhi Chowk, Awan Chowk, Alam Chowk, Rehmanabad, Nawab Chowk, PAF Housing Scheme, Ali Pur Chowk, Punjab University, Shalimar Town, Samanabad Chungi, Pindi Bypass, Gift University, Punjab College and Mafia Wala.

Sources:
- ProPakistani, 19 Dec 2026: https://propakistani.pk/2026/12/19/punjab-to-launch-15-electric-buses-on-20-5km-route/
- UrduPoint, 19 Dec 2026: https://www.urdupoint.com/commercial/news/gujranwala-electric-bus-route-3-starts-28-december-with-15-buses-n1661.html

UrduPoint attributes the route map to Punjab Mass Transit Authority. These are media reproductions of a PMA notification/map; the original authority document has not yet been retrieved. Accordingly, the dataset uses medium confidence, records no GPS coordinates, and does not claim field verification of actual operations or exact stop pole positions. Reported launch date is not equivalent to independently verified day-to-day service.

Keep this feeder route separate from the Yellow Line corridor and its 25 station chainages. Do not connect the two systems by invented coordinates.

## Official government concept reference

The Punjab Government's Chief Minister Vision Transport 2030 booklet includes an architectural scale-model image captioned “Gujranwala Mass Transit System” on page 15:
https://transport.punjab.gov.pk/system/files/chief-minister-vision-transport-2030.pdf#page=18

Use it as a visual/concept reference for the corridor's proposed elevated-looking infrastructure, buses, ramps, station access, landscaping and roadside development. It is not a georeferenced engineering plan and does not establish that the entire corridor is elevated. The December 2026 PMA tender remains the stronger source for the currently documented BRT/electric-bus system classification and station chainages.

## GitHub Actions pipeline diagnosis

The Gujranwala OSM workflow is enabled/active and the branch file is present. The latest inspected run (run #6, push event, commit `fa2773a6d3178f198523b08ca651d712c057b009`) failed with a job record that returned `steps: null` and no logs URL. Attempting to fetch job logs returned HTTP 404 / BlobNotFound. Earlier inspected runs show the same very-early failure pattern.

This evidence does **not** identify a Python, OSM, or KMZ script failure: no runner step output was available. Do not repeatedly rerun the same workflow until the Actions execution/runner failure is understood. Next diagnostic: inspect repository Actions settings/usage and workflow-run details in GitHub UI, then run a minimal one-step workflow on the same branch to distinguish runner initialization/permissions from the GIS scripts. Keep the existing workflow and generated-data claims unchanged until a run completes and produces the expected artifact.

## Next verification work

1. Obtain the original PMA Route 3 notification/map and preserve its revision/date.
2. Georeference the route map against verified road intersections before assigning stop coordinates.
3. Capture field/vlogger observations as corroboration, not as a substitute for official route data.
4. Continue pursuing the NESPAK Yellow Line geotechnical attachments and the actual Gujranwala EIA; neither has been downloaded yet.
5. Do not treat the feeder bus route as a Yellow Line branch or infer a Yellow Line stop from feeder-stop proximity.

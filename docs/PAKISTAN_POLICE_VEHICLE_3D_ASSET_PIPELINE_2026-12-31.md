# Pakistan Police Vehicle 3D Asset Build Pipeline — 31 December 2026

## Purpose
Convert police fleet research into original, rights-compliant 3D assets. This is a modelling specification, not a claim that any vehicle mesh or playable scene already exists.

## First priority: Dolphin Force Honda CB500X
Use the 2016 Honda CB500X as the provisional dimensioned baseline, because police fleet sources identify the Dolphin heavy bike as CB500X but do not conclusively identify the exact local batch year.

| Measurement | 2016 manufacturer value |
|---|---:|
| Overall length | 2095 mm |
| Overall width | 830 mm |
| Overall height | 1360 mm low screen / 1390 mm high screen |
| Wheelbase | 1420 mm |
| Seat height | 810 mm |
| Ground clearance | 170 mm |
| Engine | 471 cc liquid-cooled parallel twin |
| Front/rear tyres | 120/70ZR17; 160/60ZR17 |
| Front/rear brake discs | 320 mm; 240 mm |
| Fuel tank | 17.5 L |

Sources: Honda 2016 press kit https://hondanews.eu/gb/en/media/pressreleases/66657/2016-honda-cb500x and Honda owner's manual https://cdn.powersports.honda.com/documentum/MWOM/ml.remawmom.2016_31mjwc00_cb500x.pdf#page=131.

### Geometry and rig
- Set 1 Godot unit = 1 metre. Set axle centres 1.420 m apart for the 2016 baseline.
- Model frame, tank, fairings, beak, windscreen, seat, swingarm, fork, wheels, brake discs, chain, exhaust, controls, mirrors and lights as separate logical parts.
- Steering rotates the front fork/wheel around the steering axis. Suspension compression must move fork and swingarm correctly; wheel spin follows vehicle speed.
- Lean and rider pose respond to speed and steering but remain stable at low speed.
- Use simplified collision proxies; do not collide against every spoke, disc or trim detail.
- Police livery, radio, auxiliary lamps, storage and antennas remain modular and require local/Dolphin imagery before final fitment.

### Generation safeguards
- Keep the 2016 bodywork separate from the 2019 redesign and 2022 USD-fork/dual-front-disc update.
- Exact Dolphin procurement/delivery year remains unverified. The 2016 geometry is a baseline hypothesis only, not a confirmed police batch.
- Anti-Riot 125cc motorcycle manufacturer/model remains unknown; do not assign a make/model.

## Hilux modelling split
Create independent body shells/packages for N140 1997–2005, Vigo pre-Champ, Vigo Champ facelift, Revo pre-2021 refresh and Revo 2021 refresh.
- Every generation needs distinct single-cab and double-cab cab/bed geometry.
- For Revo double-cab, Toyota Indus' 2022 brochure lists 1800 mm standard body width for Hilux E and 1855 mm wide body for G/V.
- Front/rear fascia, headlamps, grille, bumper, wheels, cabin trim and police accessories must be trim-specific.

### Revo wheelbase discrepancy
The 2022 brochure lists 3085 mm for Hilux E and Revo G/V. Earlier Rocco brochure research returned 3090 mm. Preserve the discrepancy and verify exact model-code/year sheets before final dimensions; do not apply a universal wheelbase.
Sources: https://toyota-indus.com/wp-content/uploads/2022/10/Revo-Brochure.pdf#page=21 and https://toyota-indus.com/wp-content/uploads/2025/07/Rocco-Brochure.pdf#page=21.

## Asset production gates
1. Confirm reference rights and same-year/same-trim front, rear, side and three-quarter views.
2. Build dimensioned blockout and compare silhouette before detail.
3. Add mechanical details and functional steering/suspension/wheels.
4. Add materials, lights and modular police fit-out.
5. Export GLB and Godot scene; validate scale, collision, centre of mass and LOD.
6. Test on the target Android device and record frame time/memory before marking playable.

## Mobile performance
- LOD0 only for nearby player/hero vehicles; simplified LOD1 for medium traffic; silhouette LOD2 at distance.
- Share materials and mesh parts across same-generation trims where physically correct.
- Avoid many real-time shadow-casting lights. Emergency lighting should use controlled emissive/flash effects and a strict visible-vehicle budget.
- Keep detailed rider controls and cockpit geometry out of distant LODs.

## Rights and status
Use official specifications to measure and reference; create original meshes and textures. Do not bundle PakWheels/manufacturer photographs or logos without permission. Structured specification: godot/data/pakistan_police_vehicle_asset_build_specs.json.

**Status:** research/specification complete for first modelling brief; no 3D mesh, GLB, vehicle scene, police conversion or Android test has yet been created.
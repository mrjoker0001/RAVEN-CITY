# Pakistan Police, Uniform and Toyota Hilux Research — 31 December 2026

## Scope
Reference research for RAVEN CITY, prioritising Gujranwala/Punjab. Procurement records are not proof of current Gujranwala deployment. Preserve unit, date, confidence and unknowns.

## Punjab Police fleet evidence
- Punjab Police Annual Statutory Report 2023–24 records procurement of Corolla Altis 1.6 M/T, Hilux 4x2 single cabin, Hilux 4x4 double cabin Revo-V and Revo-G, Fortuner GR-S and Sigma4. Its fleet tables also list Corolla, Prius, Baleno, Cultus, Santro, Mehran, Wagon-R, Hilux double cabin/Revo and Hilux single cabin.
- Punjab Police logistics/procurement records list prison vans, buses, ambulances, single-cabin pickups, Hiace support/ambulance vans, 345 500cc motorcycles allocated to Dolphin in five districts, Hino buses/minibuses, anti-riot double/single-cabin pickups, an Isuzu FTR truck and 125cc anti-riot motorcycles.
- These sources establish recorded vehicle types, not exact district allocation, current condition, exact livery or make/model for every motorcycle.

## Toyota Hilux
- Toyota Indus official specification sheet distinguishes Hilux E, Revo G M/T, Revo G A/T, Revo V A/T, Rocco and GR-S.
- Revo sheet dimensions include 5325 mm length, 3090 mm wheelbase and 1815 mm height. Standard-body width is listed as 1800 mm and wide variants as 1855 mm. Do not apply these dimensions to older Vigo generations or all trims.
- Punjab Police procurement explicitly records Revo-V and Revo-G 4x4 double cabins with 2.8L diesel. Model-year/facelift and exact police conversion still need reference verification.
- Model separate older Hilux/Vigo and Revo body generations; single-cabin and double-cabin are different silhouettes and interiors.

## Police motorcycles
- Procurement evidence supports 500cc Dolphin Squad motorcycles and 125cc anti-riot motorcycles, but the extracted official record does not identify manufacturer/model. Do not guess Honda, Yamaha or another make. Keep displacement-level research records until a primary source or permitted visual reference identifies the bike.

## Uniforms and unit distinctions
- Punjab Police Traffic Police page identifies Gujranwala as one of the city districts historically served by the Punjab Traffic Warden Service and describes bluish-grey wardens' uniforms.
- Punjab Police standing orders specify bluish-grey shirt/trousers, black socks, white belt/gloves, nameplate and beret/field-cap options.
- 2026 reporting describes a traffic uniform transition to white shirt and dark navy trousers, field peak caps and reflective jackets. August 2026 reports describe phased provincial rollout. Verify Gujranwala's local issue date before using one as the universal current uniform.
- August 2026 reporting says district police olive-green uniforms are part of procurement and unit accessories are being standardised while colours remain distinct across District Police, PHP, Traffic, Elite, SPU and Mounted Police.
- Dolphin, Elite, PHP, CCD and NHMP require separate character/wardrobe variants. NHMP is a highway/motorway unit, not the default Gujranwala city police.

## Structured catalogue
Data file: godot/data/pakistan_police_vehicle_uniform_catalog.json
It records departments, fleet types, Hilux variants/specification values, motorcycle unknowns, uniform variants, evidence URLs, modelling requirements and assets not yet created.

## Modelling order
1. Research Hilux Vigo and Revo year/facelift silhouettes from permitted front/rear/side/three-quarter/cabin references.
2. Build an original civilian double-cabin Revo base mesh; make single-cabin and police conversion variants separately.
3. Add modular emergency fit-out (roof lights, siren speaker, radio, antenna, interior equipment) only where supported by unit references.
4. Identify exact Dolphin and anti-riot motorcycle models before producing production geometry.
5. Create separate District Police, Traffic Warden, PHP, Elite, Dolphin and NHMP uniforms with date/rollout metadata.
6. Implement drivable police vehicle/bike only after the original model exists and passes Godot Android validation.

## Rights and limitations
- No third-party photos, logos, badges, meshes or sounds were copied.
- Use official documents/public images for research only where permitted; obtain permissions or use independently licensed references for shipped assets.
- Vehicle trademarks, distinctive trade dress, police crests and exact livery require a rights review before commercial release.
- No playable police vehicles, Hilux meshes, police motorcycles, character uniforms, sirens or emergency-light systems have been created in this research pass.
- Godot runtime and Android visual/performance validation were not performed.


## Dolphin Force motorcycle model identification — 31 December 2026
- The earlier procurement record confirms 500cc motorcycles but does not name the manufacturer/model. Additional evidence now identifies the Dolphin Force heavy patrol bike as the **Honda CB500X / CBX 500**: official Lahore Police describes the force as equipped with 500cc Honda sports bikes; PakWheels reported CB500X deployment in the Dolphin programme and specifically listed Gujranwala among intended expansion cities; The News described two Honda CBX 500 bikes per four-person patrol team; a 2018 Pakistan Auto Show video is explicitly titled Atlas Honda CB500X / Dolphin Police Force Heavy Bike.
- Sources: https://lahorepolice.punjab.gov.pk/index.php/force-units ; https://www.pakwheels.com/blog/dolphin-force-will-be-launched-in-rawalpindi-multan-faisalabad-and-gujranwala-as-well/ ; https://www.thenews.com.pk/tns/detail/565726-force-reckon ; https://www.youtube.com/watch?v=VWrVDiCyNvk
- Modelling decision: use a Honda CB500X 500cc base reference for the Dolphin heavy patrol bike, then verify model year, local trim, livery, emergency equipment and current Gujranwala operational status from local images. Do not infer that every historical bike remains in service or assign an unverified current fleet count.
- The Anti-Riot 125cc motorcycle make/model remains unknown; no guess added.

### Honda CB500X year-specific modelling references
- Honda's own history distinguishes the original 2013 model, a 2016 update (LED lighting, taller screen, revised tank/bodywork), a major 2019 redesign (19-inch front wheel, longer travel suspension and new fairing/handlebar), and a 2022 update (Showa USD fork and dual front discs).
- Sources: https://global.honda/en/newsroom/news/2018/2181106eng.html ; https://hondanews.com/en-US/releases/release-eba6d7f219a846f5a64c1e396d17f50a-2016-cb500x-spec-sheet ; https://hondanews.eu/eu/en/motorcycles/media/pressreleases/155720/2019-honda-cb500x ; https://hondanews.eu/eu/en/motorcycles/media/pressreleases/341954/22ym-honda-cb500x
- 2016 reporting and the 2018 Pakistan Auto Show video support CB500X as the Dolphin bike, but do not conclusively establish the exact production year/trim of every police unit. Use a 2016-era visual hypothesis for the initial reference only; do not merge 2019/2022 parts into it.

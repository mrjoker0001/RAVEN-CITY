# Toyota Hilux Pakistan Generation and Police Reference Research — 31 December 2026

## Research result
Three Pakistan-relevant generations are separated in `godot/data/toyota_hilux_generation_reference_catalog.json`: N140 (1997–2005), Vigo/AN10 family (2005–2016; Pakistan introduction recorded 2013), and Revo/AN120-AN130 family (Pakistan launch November 2016 onward). These are distinct body shells, not cosmetic presets.

## Generation evidence
- N140: PakWheels documents single- and double-cab bodies, boxy late-1990s styling, side-swept trapezoid headlamps and vertical rectangular rear lamps. Its listed dimensions are generation-level and require OEM/variant cross-check before exact mesh scaling.
- Vigo/AN10 family: PakWheels identifies the 2005–2016 PKDM generation and says Vigo Champ arrived in Pakistan in 2013. Indus Motor corporate history records Hilux Vigo in 2014. Single and double cabins must be separate meshes.
- Revo/AN120-AN130 family: Indus Motor annual report records the 8th-generation Revo launch in November 2016. Current Toyota Indus specification sheets list Hilux E, Revo G M/T, G A/T, V A/T, Rocco and GR-S.

## Verified Revo geometry/spec distinctions
- Double cabin length 5325 mm, wheelbase 3090 mm, height 1815 mm. Hilux E standard body width 1800 mm; G/V/Rocco/GR-S wide body width 1855 mm. Wide-body tread is 1535/1550 mm; E tread is 1495/1510 mm.
- Toyota Indus single-cabin 4x2 UPSPEC sheet lists 5335 x 1800 x 1690 mm, wheelbase 3085 mm, and model code GUN122R-BPMLXP.
- Double-cabin model codes: Hilux E GUN126R-DPFLXP; Revo G M/T GUN126R-DPFSXP; Revo G A/T GUN126R-DPTSXP; Revo V A/T, Rocco and GR-S use GUN126R-DPTHXP in the cited spec sheet. The same model code does not mean same exterior trim; grille, wheels, bumpers and cabin equipment still differ.
- Punjab Police procurement records Revo G and Revo V double-cabin 4x4 variants. Do not assign a particular police livery or year-specific facelift without a photograph/official evidence.

## Police photo evidence
- Wikimedia Commons file page `Pakistan Motorway Police Vehicle.jpg` identifies a Toyota Hilux motorway patrol vehicle photographed at Murree on 5 January 2022. The page states CC BY-SA licensing and names Xtreme o7 as author.
- This confirms a Hilux patrol vehicle in that photographed motorway context; it does not identify exact generation/trim or prove the same vehicle type is deployed by Gujranwala District Police. Any reuse of the photo must follow CC BY-SA terms; an original model is preferred.

## Uniform evidence reconciliation
- Official Punjab Police traffic page says Gujranwala is one of the five city districts whose traffic wardens have historically worn greyish-blue uniforms.
- February 2026 reporting describes a white shirt/dark-blue trouser uniform rollout; August 2026 reporting describes province-wide replacement/procurement plans. July 2026 reporting also describes further uniform changes/revisions.
- Because these reports and the official page are not fully aligned on current local rollout, the catalogue now records a dated conflict. Do not hard-code one uniform as universal current Gujranwala attire until local issue is verified.

## Modelling decision
Create separate N140, Vigo and Revo shells. Within each, create separate single-/double-cabin bodies. For Revo, Hilux E standard-width body (1800 mm) must differ from wide-body G/V/Rocco/GR-S (1855 mm). Keep police lights, radios, antennas, livery and interior equipment as modular unit-specific variants. Model year/facelift packages only after multi-angle reference verification.

## Limitations
No meshes, textures, wheel/suspension rigs, collision scenes or drivable vehicles were created in this research pass. No Godot runtime or Android visual/performance test was performed. Exact N140/Vigo year-specific facelifts and local police fleet allocations remain open research.


## Facelift separation added — 31 December 2026
- **Vigo Champ:** PakWheels' historical overview describes the 2012 Champ refresh as a major front-end redesign from the A-pillar forward, with bonnet, guards, headlamps, grille, bumpers, rear lamps and cabin/dashboard changes. This supports separate pre-Champ and Champ fascia packages, but exact Pakistan model-year cutover and every local trim still need photo/VIN verification. Source: https://www.pakwheels.com/blog/toyota-hilux-through-the-years/
- **Revo:** Indus Motor's 2021 annual report describes the Pakistan refresh marketing launch towards the end of June 2021 and lists redesigned headlights, LED tail-lamps, bumper, radiator grille and 18-inch alloy rims. Model this as a separate refresh package; verify trim fitment before assigning every feature to every variant. Source: https://toyota-indus.com/wp-content/uploads/2022/08/Annual-Report-2021-IMC.pdf#page=61
- The catalogue now records these facelift milestones and modelling splits. They remain reference specifications, not finished 3D models.

## Wheelbase source discrepancy — variant-specific handling
Toyota Indus' Revo brochure lists a 3085 mm wheelbase for Hilux E, Revo G M/T, Revo G A/T and Revo V A/T. The previously consulted Rocco brochure/research transcription yielded 3090 mm. The structured catalogue now uses 3085 mm for the E/G/V double-cabin group and records the 3090 mm value as an unresolved trim/year discrepancy; do not assign one wheelbase to every Revo without checking the exact model-code brochure. Source: https://toyota-indus.com/wp-content/uploads/2022/10/Revo-Brochure.pdf#page=21 and https://toyota-indus.com/wp-content/uploads/2025/07/Rocco-Brochure.pdf#page=21.

# Pakistan Car Reference Research — 31 December 2026

## Goal
Populate RAVEN CITY with recognizable vehicles that are actually found in Pakistan, using PakWheels as a discovery and research index. The first catalogue is a curated starting set, not a claim to include every listing, every import, or every model-year.

## Public discovery sources
- PakWheels new-car directory: https://www.pakwheels.com/new-cars/
- PakWheels used-car directory: https://www.pakwheels.com/used-cars/
- PakWheels sitemap/model index: https://www.pakwheels.com/sitemap/
- PakWheels new-car price list: https://www.pakwheels.com/new-cars/pricelist/
- PakWheels terms: https://www.pakwheels.com/main/terms/

The new-car directory currently surfaces locally marketed models and manufacturers including Suzuki, Toyota, Honda, Kia, Hyundai, Changan, MG, BYD, Haval, BAIC, Peugeot, Jetour, Jaecoo and others. The used-car directory and sitemap also expose discontinued local cars and imported/Japanese models such as Mehran, Khyber, Vitz, Passo, Aqua, Prius, Vezel, Mira, Move, Dayz and Moco. These indexes change over time; each record needs a generation/year check before modelling.

## Asset and rights policy
- PakWheels pages, listing descriptions, images and user-uploaded photos are not treated as free game assets. PakWheels terms state that the site claims intellectual-property rights in its website/service content, graphics, ads, user-uploaded pictures and vehicle descriptions.
- Use PakWheels images only as temporary visual observation references where access/use is permitted; do not bulk-download, redistribute or ship them in the game without written permission.
- Create original 3D meshes, or license vehicle models with explicit commercial game-use rights.
- Use independently licensed manufacturer press imagery, commissioned photography, or user-owned photos with permission for the reference library.
- Exact commercial reproduction of vehicle trademarks, badges, logos and distinctive trade dress requires a separate rights review. Do not add badges/logos by default.

## Initial structured catalogue
File: `godot/data/pakwheels_vehicle_reference_catalog.json`
- 94 curated model records across Pakistani-market and commonly imported makes.
- Records include make, model, broad body-style reference, market-status hint, generation-research status and 3D-asset status.
- It deliberately does not invent generation-specific dimensions, engine trims, exact body geometry or photo URLs. Those are still to be researched and verified.
- This catalogue is not a playable vehicle system and contains no copied photographs or 3D models.

Loader: `godot/scripts/pakistan_car_reference_data.gd`
- Parses and validates the catalogue.
- Exposes summary and make/model lookup.
- Startup integration is in `godot/scripts/main.gd`.

## Modelling pipeline for each chosen car
1. Confirm exact generation and model-year range sold/imported in Pakistan.
2. Gather permitted front, rear, left, right, front-three-quarter, rear-three-quarter, cabin and dashboard references.
3. Record dimensions, wheelbase, track, ride height, body proportions and wheel/tire size from reliable manufacturer/specification sources.
4. Build an original high-quality exterior mesh with correct silhouette, glazing, lights, wheels, mirrors, door seams and interior.
5. Add LODs, collision, suspension points, wheel pivots, lights, indicators, brake/reverse lights and sound.
6. Validate silhouette against references from multiple angles; do not use one image to infer unseen geometry.
7. Only then mark the model as a finished in-game asset.

## Recommended Gujranwala-first vehicle selection
Prioritize common local traffic before rare luxury imports: Suzuki Alto/Mehran/Cultus/Wagon R/Swift, Toyota Corolla/Yaris, Honda Civic/City, Toyota Vitz/Passo, Suzuki Bolan/Every, Toyota Hilux, Suzuki Ravi, Kia Sportage, Hyundai Tucson, Changan Alsvin, and common three-wheelers already represented by the life-simulation catalogue. Exact spawn frequency must be based on local observation, not guesses from the national directory.

## Current limitations
- The 94 entries are a curated discovery list, not exhaustive PakWheels inventory.
- Exact generations, trims, body dimensions and visual references are pending.
- No car photographs, 3D meshes, brands or badges have been copied into the game.
- Godot parsing/runtime and Android performance are untested.


## Generation research expansion — 31 December 2026

Expanded `godot/data/pakistan_car_generation_research.json` from 16 to 24 records (commit `b3229262a8ee1541ed24ffa751a8463a01fe3bb1`). New records:
- Suzuki Mehran Pakistan-local model (800cc; 3300 x 1405 x 1410 mm; 2175 mm wheelbase) — PakWheels specification source.
- Suzuki Wagon R Pakistan-local 1000cc body and separate Japanese FA-series 660cc import body. These are deliberately separate silhouettes; local dimensions 3600 x 1475 x 1670 mm / 2400 mm wheelbase, JDM reference 3395 x 1475 x 1640 mm / 2425 mm wheelbase.
- Suzuki Swift Pakistan-local RS413/M13A-based generation seed (2010-era local body) with brochure dimensions 3755 x 1690 x 1525 mm and 2390 mm wheelbase; year/trim mapping still needs reconciliation.
- Honda City GD pre-facelift (2003-2006), GD facelift (2006-2009), and GM2 local-market generation (2009-2021) with source-specific dimensions.
- Honda Civic FD/Reborn (2006-2012), including 4540 x 1755 x 1435 mm and 2700 mm wheelbase.

### Evidence and modelling caveats
- Primary discovery/spec references are PakWheels generation/specification pages; Suzuki Swift 2018 brochure provides a separate dimensions reference.
- PakWheels pages sometimes label a global/JDM generation differently from the Pakistan-local assembly timeline. The JSON records therefore preserve market context and confidence notes rather than asserting all chassis/year mappings as final.
- The Wagon R local and JDM FA body records must never share one exterior mesh. The same principle applies to pre-facelift/facelift Honda City and trim-specific light/wheel differences.
- Dimensions are useful scale constraints, not sufficient to reconstruct a car. Each production mesh still needs permitted front/rear/left/right/three-quarter/cabin references and silhouette review. No photos or 3D meshes were copied into the game.
- Structural data only: no Godot runtime, visual mesh or Android performance test was performed in this research pass.


## PakWheels visual gallery index — 31 December 2026

Commit `daa8366161a02fd42173ba4dbb25c072e20e59d7` adds `visual_reference_set` records to 8 high-priority generation entries in `godot/data/pakistan_car_generation_research.json`. Each record stores a PakWheels generation overview URL, photo-gallery URL, the gallery's reported view coverage, reported paint colours, missing-angle work and an explicit rights warning.

Indexed galleries and their reported coverage:
- Mehran 2012-2019: 5 interior/exterior images; front/rear/side profiles — https://www.pakwheels.com/new-cars/suzuki/mehran/photos/
- Pakistan-local Wagon R 2014-2025: only 1 gallery image; insufficient alone for production modelling — https://www.pakwheels.com/new-cars/suzuki/wagon-r/photos/
- JDM Wagon R MH34S 2012-2017: 3 images; front/rear/side profiles — https://www.pakwheels.com/new-cars/suzuki/wagon-r/2012-2017/photos/
- Pakistan Swift RS family 2009-2021: 8 images; front/rear/side profiles — https://www.pakwheels.com/new-cars/suzuki/swift/2009-2021/photos/
- Honda City GD 2003-2006: 3 images; front/rear/side profiles — https://www.pakwheels.com/new-cars/honda/city/2003-2006/photos/
- Honda City GD facelift 2006-2009: 5 images; front/rear/side profiles — https://www.pakwheels.com/new-cars/honda/city/2006-2009/photos/
- Honda City GM2 2009-2021: 8 images; front/rear/side profiles — https://www.pakwheels.com/new-cars/honda/city/2009-2021/photos/
- Honda Civic FD/Reborn 2006-2012: 4 images; front/rear/side profiles — https://www.pakwheels.com/new-cars/honda/civic/2006-2012/photos/

Gallery page counts/coverage are publisher-reported, not a guarantee of high-resolution or all-angle production references. The GM2 gallery spans several facelift years and cannot alone validate each facelift. Local Wagon R gallery is especially sparse. A separate FA Wagon R image/spec catalogue exists, but the MH34S gallery is not proof every image is the FA trim. Continue with permitted independent references and exact year/trim cross-checks.

**Use policy:** URLs are recorded for research navigation only. Do not copy or package PakWheels photographs, logos or text into the game without permission. Build original meshes from independently permitted references or use commercially licensed assets. No image files or 3D meshes were downloaded or added in this pass.

No playable vehicle was created. No Godot parser/runtime or Android rendering/performance test was performed.

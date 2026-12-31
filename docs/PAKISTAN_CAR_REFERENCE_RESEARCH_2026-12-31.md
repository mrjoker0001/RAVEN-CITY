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

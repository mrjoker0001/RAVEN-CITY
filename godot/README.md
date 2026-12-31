# RAVEN CITY — Godot Mobile Prototype

This folder contains the first engine-specific prototype foundation. It does not lock the final production engine.

## Current target
- Engine: Godot 4.x
- Initial renderer: Compatibility
- Development device: Samsung Galaxy A17 4G (6 GB RAM)
- Workflow: GitHub source + Godot Android Editor

## Open on Android
1. Download the repository ZIP, or download this `godot/` folder while preserving its directory structure.
2. In Godot Android Editor, use **Import** and select the `project.godot` file inside this folder.
3. Open the project and run the main scene.
4. Report any import, rendering, or runtime errors with a screenshot.

## Current prototype
A minimal 3D test scene with a ground plane, directional light, and camera. This is a technical smoke-test foundation, not a completed city or gameplay build.

## Constraints
- Use GDScript for the phone-first workflow.
- Keep geometry and rendering lightweight until device tests are recorded.
- Do not claim Android performance or APK export success until tested on the target phone.
- Keep engine-specific code isolated so a future engine decision remains possible.

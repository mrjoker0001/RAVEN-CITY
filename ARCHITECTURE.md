# RAVEN CITY — Technical Architecture

## Architecture goals
RAVEN CITY is planned Android-first, with later desktop and PlayStation targets. The architecture should reduce future porting work, while acknowledging that console SDK integration, certification, performance tuning, and platform services still require official access and dedicated work.

## High-level layers
1. **Game experience:** scenes, UI, camera, animation, audio, input presentation.
2. **Gameplay domain:** player state, movement, interaction, vehicles, missions, crime, jobs, properties, relationships.
3. **Application services:** save orchestration, matchmaking client, inventory requests, localization, settings, telemetry.
4. **Platform adapters:** Android, desktop, and future console input, identity, achievements, commerce, storage, and lifecycle.
5. **Network boundary:** versioned messages and API contracts; client is an untrusted endpoint.
6. **Backend services:** authentication, player profiles, sessions, authoritative economy/inventory, social graph, teams, moderation, analytics.
7. **Persistence:** versioned player data, campaign saves, audit records, backups, and migration tools.

## Required boundaries
- Gameplay code must not directly call platform-specific APIs.
- Platform-specific functionality must be behind interfaces/adapters.
- Input actions must be device-independent (Move, Look, Interact, Confirm, Cancel, Phone, Map) with separate touch/controller/keyboard mappings.
- UI must support multiple aspect ratios, safe areas, scalable text, and controller navigation.
- Rendering quality must use device profiles and scalable settings.
- Save formats and network messages must be versioned and migratable.
- Server validates currency, trades, inventory, property ownership, team permissions, mission rewards, and crime records.
- Story-campaign data is isolated from online economy and online progression.

## Suggested module boundaries
- core: shared types, game state, event contracts, configuration.
- player: movement, stats, appearance, identity presentation.
- world: world streaming, districts, environment, time, weather.
- vehicles: definitions, handling, damage, ownership.
- interactions: prompts and contextual actions.
- npc: schedules, navigation, dialogue, reactions.
- missions: mission framework and campaign content.
- simulation: needs, jobs, economy client, properties and businesses.
- law: reports, evidence, wanted state, arrest and court systems.
- online: networking client, sessions, friends, teams, chat.
- ui: menus, HUD, phone, map, accessibility and settings.
- audio: ambience, dialogue, radio and spatial audio.
- platform: platform adapters and capability detection.
- tools: validation, import, build and content checks.

## Online authority model
Clients may predict movement and render local effects for responsiveness. The server remains authoritative for persistent and valuable state. Requests must be validated, rate-limited, permission-checked, and logged where appropriate. Never store privileged server credentials in the game client.

## Cross-platform strategy
Keep core gameplay and data models portable; abstract platform services and input; use feature detection; maintain separate quality profiles; test on real Android hardware early; later add desktop builds and console test kits when access is available. PlayStation release is conditional on developer approval, SDK access, compliance, and certification.

## Engine decision
No engine has been locked in this foundation document. Before creating engine-specific project files, compare current stable engine versions against Android workflow, visual targets, online needs, desktop exports, licensing, team skills, and future console route. Record the decision in the project docs.

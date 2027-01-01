# RAVEN CITY — Production Roadmap

**Project type:** Online open-world life simulation and crime sandbox  
**Initial target:** Android  
**Future targets:** Desktop and PlayStation, subject to platform access and certification  
**Status:** Foundation phase

## Product vision
Build a persistent Pakistan-inspired open world where players can choose a lawful life, a criminal path, or a mix of both. The game combines free-roam freedom, life simulation, social play, business and property ownership, dynamic institutions, and a cinematic story campaign.

## Production principles
- Build modular systems with platform-independent gameplay and data contracts.
- Keep online progression server-authoritative; never trust the client for currency, inventory, crime records, or team assets.
- Separate story-campaign progression from online progression and economy.
- Start with one polished, performant city slice; expand only after its core loop is stable.
- Design for Android constraints while keeping desktop/console input, rendering, and platform services abstracted.
- Treat post-launch updates and expansions as part of the architecture.
- Be honest about scope: a large, high-fidelity online world requires sustained production, backend operations, testing, and funding.

## Phased roadmap
1. **Foundation and branding:** engine decision, repository standards, visual identity, architecture, prototype.
2. **First playable city:** compact Pakistan-inspired district, roads, buildings, traffic, pedestrians, player movement, camera, ambience.
3. **Core life simulation:** player profile, phone, contacts, jobs, money, needs, homes, vehicles, shops, save/load.
4. **Online multiplayer:** accounts, shared sessions, friends, messaging, teams, persistence, reconnect, moderation, anti-cheat foundations.
5. **Crime and institutions:** witnesses, reports, evidence, wanted state, police, arrest, custody, courts, hospitals, death and respawn.
6. **Social and business:** relationships, activities, properties, businesses, staff, economy, crew assets and permissions.
7. **Story campaign — THE LAST WITNESS:** cinematic missions, dialogue choices, supporting characters, side missions, multiple endings.
8. **World expansion:** more cities, provinces, villages, languages, vehicles, landmarks, culture and activities.
9. **Final polish and release:** optimization, accessibility, localization QA, security, anti-cheat, testing and launch readiness.

## Post-launch
Stability patches, balance updates, new missions, activities, vehicles, properties, districts, cities, languages, seasonal events, quality-of-life improvements, and optional futuristic expansions/DLC.

## Milestone acceptance
A milestone is complete only after the feature builds, runs on its target test device, passes defined checks, and known limitations are recorded.


## Gujranwala master world roadmap

The detailed, founder-approved production sequence and acceptance gates are maintained in [docs/RAVEN_CITY_GUJRANWALA_MASTER_WORLD_PRODUCTION_ROADMAP.md](docs/RAVEN_CITY_GUJRANWALA_MASTER_WORLD_PRODUCTION_ROADMAP.md). It covers the complete city map and street fabric, roads/bridges/canals/underpasses/flyovers, housing societies and gates, public services and institutions, markets/plazas/banks/digital-wallet franchises, buildings/interiors/accessibility, hero home/GPS navigation, vehicles/traffic, Urdu voices/NPCs, weather/audio, gameplay systems, GTA VI design study, mobile QA and strict one-task-at-a-time change control. New requests are added to the backlog and must not interrupt the active milestone.

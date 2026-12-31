# RAVEN CITY — Game Design Document (Living)

## High concept
A persistent online open-world life simulation and crime sandbox set in a richly detailed fictional world inspired by Pakistan. Players shape their identity through lawful work, business, social life, exploration, or criminal activity, with consequences that persist.

## Player fantasy
Build a clean life through work, business, property, transport, and social connections; follow a criminal path and face investigations, records, arrests, and legal consequences; mix paths; explore, drive, socialize, form crews, and take part in missions and events.

## Identity and reputation
Each player has a unique account/player identifier, profile, progression, achievements, friends, privacy settings, and behavioural record. Lawful and criminal reputation are separate dimensions. Allegations, active investigations, arrests, and convictions must not be conflated. Past records can remain visible according to clear game rules even when reputation improves.

## World and citizens
A Pakistan-inspired world with dense urban districts, villages, highways, mountains, forests, deserts, rivers, coastline, airports, ports, railways, bazaars, industrial zones, hospitals, schools, public services, and enterable interiors. Build incrementally, beginning with one compact city district. NPCs have roles, schedules, destinations, reactions, and context-aware behaviours. Traffic includes cars, motorcycles, rickshaws, buses, trucks, and commercial vehicles.

## Time and environment
Day/night, sunrise/sunset, rain, storms, lightning, wet surfaces, fog, clouds, seasonal changes, and region-appropriate snow or sandstorms. Weather and time can influence NPC routines and activities.

## Language and accessibility
Spoken language and UI text language are separate settings. Regional voice plans include Punjabi, Urdu, Sindhi, Pashto, Balochi, Brahui, Shina, Balti, Burushaski, Pahari/Pothwari, Kashmiri, and English as appropriate to region and production capacity. English is the initial text baseline; Urdu and Arabic are planned additions. Do not label a language fully voiced until voice assets and QA are complete. Include subtitles, scalable text, control remapping, sensitivity, colour/visibility and audio options.

## Smartphone and social play
An in-game phone provides contacts, calls, messages, call history, navigation, camera/gallery, social posting, privacy controls, and player communication. Social systems include friendships, outings, cafés, restaurants, parks, dating, and consensual relationship interactions. Online communication requires moderation and privacy controls. Marriage/family systems remain optional design scope pending detailed approval.

## Vehicles and transport
Cars, sports and luxury vehicles, SUVs, jeeps, motorcycles, buses, trucks, rickshaws, loaders, emergency vehicles, aircraft, and boats/ships. Systems may include fuel, maintenance, damage, insurance, ownership, rentals, customization, dealerships, garages, hired drivers, escorts, and commercial transport. Content is staged by milestone.

## Properties and businesses
Homes, apartments, houses, farmhouses, villas, mansions, offices, shops, plazas, factories, hotels, land, warehouses, and garages. Business simulation includes staff, payroll, stock, sales, profit/loss, banking, taxes, and permissions. Shared assets require explicit roles, confirmation for sensitive actions, and auditable transactions.

## Crime and institutions
Crime reports, witnesses, evidence, investigations, wanted status, police response, arrests, custody, bail, courts, prison, fines, hospitals, ambulances, fire services, licences, permits, banks, and government offices. Distinguish suspicion from proven guilt and provide fair, understandable consequences.

## Death and recovery
Death is not permanent account deletion. Players recover through hospital treatment or a safe spawn, with balanced inventory/cash rules, spawn protection, and anti-camping safeguards.

## Crews and online
Teams of up to four players are planned for the initial crew design. Roles may include leader, finance, operations, and security. Shared treasury, vehicles, properties, HQ, reputation, missions, chat, and invites require permission checks and server-side validation. Personal identity and records persist if a player leaves a crew.

## Story campaign — THE LAST WITNESS
An experienced gangster attempts to leave his past behind and build a new life with his wife and son. A masked gang's attack destroys that life; he survives and begins investigating, guided by a distinctive detail remembered from one attacker. Old contacts, a rebuilt crew, and a hidden network lead toward a larger conspiracy. Planned chapters:
1. A New Beginning
2. The Robbery
3. The Survivor
4. The First Clue
5. The Hidden Network
6. Old Contacts
7. The Crew
8. The Investigation
9. The Bigger Truth
10. The Final Reckoning

The campaign uses cinematic scenes, dialogue choices, side missions, character development, and multiple endings. Campaign progress is separate from online economy and progression.

## Technical and production constraints
High visual quality is a goal, but content and simulation must be profiled for mobile. Use LOD, streaming, scalable effects, optimized materials, and device-specific quality profiles. Online features require secure backend services, anti-cheat, moderation, backups, monitoring, and operating costs. Scope must be staged; the first release is not assumed to contain every planned city and system.

## Open design decisions
Engine and renderer; first-city district and playable slice boundaries; camera perspective and control scheme; online hosting model and launch region; initial Android performance tiers; monetization policy.

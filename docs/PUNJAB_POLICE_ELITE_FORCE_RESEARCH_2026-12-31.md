# Punjab Police Elite Force — gameplay and visual research (2026-12-31)

## Verified public structure
Punjab Police describes Elite as a specialist force supporting district police in high-risk searches, raids and rescue operations. The 2022–23 annual report identifies District Elite Unit (DEU), Regional Elite Unit (REU), Special Operations Unit (SOU), Monitoring Branch and Elite Training School. It states that DEU is under CPO/DPO administrative and operational control and coordinates with district police.

Sources:
- https://www.punjabpolice.gov.pk/elitepolice
- https://punjabpolice.gov.pk/system/files/Annual%20Statutory%20Book%202022-23.pdf#page=199

## Vehicle evidence
The provincial procurement schedule lists 60 Toyota single-cabin pickups with fabrication and 56 fabricated single-cabin vehicles in Elite Police pattern. This is provincial procurement evidence, not an exact model-year, current serviceability or Gujranwala allocation. No Elite-specific vehicle blockout is created in this task. Existing Hilux single-cabin police Dala is a generic base-shape study, not an authenticated Elite vehicle.

Source: https://punjabpolice.gov.pk/system/files/APP.pdf#page=11

## Uniform evidence
Punjab Police Standing Orders Volume 1 describes black shirt, trousers, socks and cap, with field boots in black or camel. 2026 reporting describes accessory standardisation while retaining unit colours. Keep colour, insignia, cap, boots and protective kit modular; current issue details need visual verification.

Sources:
- https://punjabpolice.gov.pk/system/files/Standing%20Orders%20Volume%201%20Complete.pdf#page=149
- https://propakistani.pk/2026/08/07/punjab-police-to-buy-253000-uniforms-under-new-policy/

## Implementation
- Extended shared patrol data with Elite DEU unit class and specialist support incident classes.
- Added godot/data/elite_force_operations.json for formations, command scope, uniform and vehicle evidence.
- Added godot/scripts/elite_force_coordinator.gd to manually register DEU units with the existing patrol director and request specialist support.
- Integrated the coordinator at startup. No personnel or vehicles auto-spawn.

## Unknowns
No verified current Gujranwala DEU roster/headcount, exact base, exact vehicle chassis/year, local allocation or daily deployment schedule was established. No tactical procedures or real communications integration are modelled. Godot runtime and Android testing remain pending.

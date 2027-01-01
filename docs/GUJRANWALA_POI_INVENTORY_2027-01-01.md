# Gujranwala POI Inventory — initial source-backed research

**Research date:** 1 January 2027  
**Working branch:** `develop-gujranwala-city`  
**Registry:** `godot/data/gujranwala_poi_registry.json`  
**Status:** M01 in progress — initial sources captured; most site footprints, entrances and coordinates remain pending.

## Rules

- This is a city-and-district research register, not yet a finished map layer.
- A name in an official directory does not prove the exact building footprint or gate location.
- A district-wide directory must be spatially filtered; Kamoke, Wazirabad, Nowshera Virkan, Eminabad and other outlying places must not be inserted into the city core automatically.
- Store coordinates as WGS84 longitude/latitude, but do metric distance, routing and meshes in a suitable projected CRS.
- Preserve current/proposed/under-construction/closed/unknown status separately.
- Every POI must ultimately include a physical entrance and connected access route, not only a centre pin.

## Initial confirmed source findings

### Landmarks and public places
The District Administration's official Important Places page identifies Nishan-e-Manzil (in Gujranwala Cantonment), Gujranwala Railway Station, Liaquat Park / Company Bagh, Sheranwala Bagh Baradari, Sialkoti Darwaza / Brandreth Gate and the Lodhi-era mosque at Eminabad. The page is a reliable name/context source, but it does not supply GIS polygons or entrance coordinates. Keep Eminabad as regional context until the city extent and exact location are resolved.

Source: https://gujranwala.punjab.gov.pk/important-places

### Police and public safety
Punjab Police's CPO Gujranwala directory lists station/circle names across the wider district, including Cantt, Aroop, Sabzi Mandi, Khiali, Baghbanpura, Kotwali, Gerjakh, Model Town, Dhalay, Saddar Gujranwala, Peoples Colony, Ferozwala, Satellite Town, Civil Lines and Jinnah Road. It also lists outlying stations for Kamoke, Eminabad, Wahndo, Nowshera Virkan, Qila Didar Singh, Wazirabad, Ahmad Nagar, Ali Pur Chatha, Gakhar Mandi and Sohdara. The page is a directory, not a current station geospatial layer. Each city candidate needs an address, coordinate, current operating status, gate and jurisdiction check.

Source: https://www.punjabpolice.gov.pk/GujranwalaDirectory

The District Administration helpline page confirms emergency numbers and public contacts for Police 15, Fire Brigade 16, Rescue 1122, DHQ Hospital, WASA, GWMC, GDA and PHA. These service contacts are not station coordinates.

Source: https://gujranwala.punjab.gov.pk/helplines

An older Punjab Emergency Service publication places the Gujranwala Central Station at Gondlanwala Chowk / Old GTS Bus Stand. This is retained only as a historical address lead; current station address and operational site must be reverified before a final marker or building model is placed.

Source: https://www.rescue.gov.pk/5YearofExcellence.pdf

### Hospitals and health facilities
Punjab DDMP 2025 Annex III lists DHQ / Teaching Hospital Gujranwala at coordinate fields X=32.169034 and Y=74.191712. The registry stores the converted candidate as [74.191712, 32.169034] (longitude, latitude). This is a source coordinate candidate, not a verified emergency entrance or surveyed site boundary.

Source: https://pdma.punjab.gov.pk/system/files/Gujranwala%20DDMP%202025.pdf

A Gujranwala Teaching Hospital procurement document identifies the hospital as opposite the Main Branch of National Bank of Pakistan, providing an independent address clue.

Source: https://health.punjab.gov.pk/uploads/tenders/301121website_0001.pdf

PHIMC's Gujranwala Division hospital directory provides addresses and coordinates for several empanelled hospitals. It includes both city and outlying district locations. The registry has initial candidates for Salamat Hospital in Satellite Town and Rathore Institute near Qila Chand; the latter needs city-fringe scope review. Wazirabad, Gakhar and Nowshera Virkan entries are not city-core POIs.

Source: https://phimc.punjab.gov.pk/grwdiv

### Universities and colleges
Punjab University Gujranwala Campus is identified by the university as an 81-kanal campus near Ali Pur Chowk on Rawalpindi Bypass. Exact campus polygon, gate and internal road geometry still need to be acquired and checked.

Sources:
- https://pugc.edu.pk/about
- https://www.pu.edu.pk/home/campus/3

Punjab HED's public-college directory lists Government Degree College, Peoples Colony and multiple colleges across the wider district. Its autonomous-college directory identifies Government College Satellite Town and Government Post Graduate College for Women, Satellite Town. Its private degree and intermediate college directories provide street addresses for a number of Satellite Town, Civil Lines, GT Road, Shaheenabad and Peoples Colony colleges. These addresses are discovery leads; verify current operation, exact building, entrance and whether the listing is still current.

Sources:
- https://hed.punjab.gov.pk/DC_Gujranwala
- https://hed.punjab.gov.pk/auto_Gujranwala
- https://hed.punjab.gov.pk/degreec_Gujranwala
- https://hed.punjab.gov.pk/pvt_intermed_Gujranwala

The Punjab School Education Department portal links to the School Information System / School Locator and school census. School-level export, current records and reuse terms still need review.

Source: https://schools.punjab.gov.pk/

### Mass transit
The December 2026 Punjab Masstransit Authority tender catalogue already exists in `godot/data/gujranwala_mass_transit.json`. It names 25 stations on the approximately 31.5 km Eimanabad Morr–Gakkhar corridor and supplies chainage, but not station GPS coordinates or a georeferenced alignment. The tender describes a dedicated electric-bus mass-transit corridor; do not model it as a rail metro. Station names/chainages are not enough to draw the route precisely. The exact route polyline, structures and operational status remain pending engineering/as-built evidence.

Source: https://pma.punjab.gov.pk/system/files?file=Tender+Document_37.pdf

### Markets, housing and local businesses
The existing city catalogue already names Old Town, Satellite Town, Model Town, Peoples Colony, Shaheenabad, DC Colony, Rahwali Cantonment, Aroop, Nandipur, Chan Da Qila, Wapda Town and Eminabad; and markets including Rail Bazaar, Jinnah Bazaar, Dal Bazaar, Haji Pura Bazaar, Degan Wala Bazaar, Said Nagri Bazaar, Mumtaz Market and Super X Market. These names are not yet complete boundaries or shop inventories.

GDA's housing-scheme register and layout-plan attachments are district-wide. Master City, Citi Housing Phase-I/Extensions/Phase-II, Royal Palm, WAPDA/GEHF Town, DC Colony extensions, Garden Town phases, Fazaia, Ajwa City, Green Valley, Bilal Garden, Jinnah City, University Town, Punjab Garden, Sharjah City, Johar City, Canal View, G. Magnolia, Prime City and Harram City remain separate scheme/phase records. Approved layout, developed footprint, gates, blocks and illegal extensions must not be conflated.

Sources:
- https://gda.punjab.gov.pk/housing_schemes
- https://gda.punjab.gov.pk/approved-private-housing-scheme?page=0
- https://gda.punjab.gov.pk/node/71

## Explicit founder watchlist requiring disambiguation

- Jandiala Bridge — identify exact crossing and approaches.
- Pasrur Road canal bridge(s) — trace the road and every canal/distributary crossing; verify whether structures are at-grade or grade-separated.
- Villages along Pasrur Road — enumerate from revenue-estate/settlement records and mapped road links; keep municipal, peri-urban and district layers separate.
- Hero home/start point — choose a fictional in-game home inside a verified playable neighbourhood; do not use or infer the founder's private residence.

## Registry status

The first machine-readable registry seed is `godot/data/gujranwala_poi_registry.json`. It includes 25 unique initial records, 16 source records, a district/city police-directory split, the 25-station mass-transit name schedule, and the four founder watchlist items. Most geometry is deliberately marked pending. The DHQ and selected PHIMC hospital coordinates are candidate points, not final site polygons or gates.

## Next work inside M01

1. Enumerate schools from the School Information System and official education sources.
2. Expand current hospital/clinic and Rescue 1122 site inventory, separating city from district.
3. Geocode the listed police stations and verify each current physical address and entrance.
4. Add all verified government offices, parks/green belts, banks/ATMs, digital-wallet franchises, markets, malls/plazas, hotels and retail areas.
5. Disambiguate Jandiala Bridge and all Pasrur Road canal crossings.
6. Reconcile all housing schemes and phases against GDA LOPs and actual developed footprints.
7. Only then mark M01 complete and move to the full geographic extent/build milestone.


### Gujranwala Medical College — unresolved address conflict
The current GMC contact page gives Gondalanwala Village, Ali Pur Chitta Road. The UHS institution directory gives Satellite Town, Pasrur Road. These are materially different location descriptions. Keep one unresolved record and do not create two campus pins or choose a location by guess. Verify current campus entrance and footprint against on-ground/current official material.

Sources:
- GMC official contact: https://gmcg.edu.pk/page/contact-us
- UHS public-sector institution directory: https://uhs.edu.pk/public-sector-institutions.php


## Commercial discovery leads (1 January 2027)

A first pass of map/business-listing discovery produced 52 leads, stored separately from the canonical source-backed records in the JSON registry. The leads include:

- **Banks/ATMs:** Soneri, Meezan (Outside Khiali Gate), MCB at Trust Plaza/Model Town/Satellite Town, UBL at Civil Lines/Satellite Town/D Point Plaza, Sindh Bank Bank Square, HBL Old Town, Apna Microfinance, JS Bank Model Town, Bank Alfalah Krishan Nagar, Allied Bank Satellite Town, Bank of Punjab Mohalla Noor Bawa and NBP Civil Lines.
- **Wallet/telecom and money transfer:** Jazz Franchise leads at Peoples Colony/Kashmir Road and Khiali Darwaza/Gujna Bazar; Al Riaz Mobile Center near Crown Cinema as a possible JazzCash/EasyPaisa retail point.
- **Malls, plazas and shopping centres:** Mall of Gujranwala, Kings Mall, Fazal Centre, Prisma Mall, Chase Up, Trade Center, Satellite Town Mall, Civic Centre, Shopping Centre Gujranwala, Al Noor Shopping Center, Brands Village, Citi Center, Carrefour Gujranwala, Mumtaz Market, Super X Market, Haji Pura Bazar and Gujranwala Emporium.
- **Hotels/guest houses and services:** Avari Boutique Hotel, Mughal Mahal, Meridien Hotel, Faletti's Grand Hotel, Best Western Hotel City Center, Hotel One, SH Farm and Guest House, SH Residence, Lepari Hotel, Shelton Hotel, Arham Guest House, Lords Hotel, Circuit House, Hotel HD Smart and New Gujranwala Hotel.
- **Fuel:** PSO Police Welfare Filling Station opposite Jinnah Stadium.

**Important:** these 52 are discovery leads only, not verified POI geometry. Business-listing data has no confirmed redistribution licence in this project. Do not package third-party photos, reviews or descriptions, and do not treat the addresses as surveyed coordinates. Cross-check against OSM, official branch locators, current institutional pages and the physical street network before promotion into the game map. Outlying Cantonment, Eminabad, WAPDA Town and city-fringe candidates retain separate scope labels.


## Police, Rescue and school GIS leads (1 January 2027)

### Police station address candidates
A Punjab Commission on the Status of Women / Punjab Police address-list PDF supplies address clues for 17 Gujranwala-area stations, including Model Town, Dhullay, Baghbanpura, Kotwali, Garjakh, Sabzi Mandi, Khiali, Satellite Town, Civil Lines, Jinnah Road, Cantt, Aroop, Peoples Colony, Ferozwala, Saddar Gujranwala, Qila Didar Singh and Ladhewala. The addresses are recorded in the registry as candidates only. The list needs currentness, station identity, jurisdiction, exact building footprint and gate verification.

Source: https://pcsw.punjab.gov.pk/system/files/gujranwala.pdf

### Rescue 1122 historical coordinates
PDMA's older Gujranwala district profile lists historical coordinates for four city/fringe Rescue locations:

| Station lead | Longitude | Latitude | Scope |
|---|---:|---:|---|
| Central Station, Gondlanwala Chowk / GT Road | 74.1875 | 32.1628 | City |
| Pindi Bypass sub-station | 74.1734 | 32.2109 | City fringe |
| Sialkot Bypass Chowk / Lahore Road sub-station | 74.2153 | 32.1952 | City fringe |
| Chan Da Qila sub-station | 74.2017 | 32.0865 | City fringe |

The same old table lists Kamoke and Wazirabad separately; these are district locations, not Gujranwala city-core points. All coordinates are historical candidates and must be checked against current sites, OSM and visible access gates before use.

Source: https://pdma.punjab.gov.pk/system/files/Gujranwala.pdf

### School GIS sources
- PMIU / Open Punjab public school dashboard states it provides public-school information and School Census 2024–25, with district/tehsil-level access: https://openpunjab.pesrp.edu.pk/schools/home/landing
- EMIS GIS portal provides district, cluster and school filters plus school-profile search: https://emis.gob.pk/Views/Gis/FrmGis3.aspx
- Punjab School Education Department portal and School Information System: https://schools.punjab.gov.pk/

Use public school identity/geometry only. Do not collect student, parent, teacher or staff personal information. Confirm whether bulk export and game redistribution are permitted before ingesting any school dataset.

### Government office leads
Anti-Corruption Establishment Punjab lists a Gujranwala regional headquarter at Old DHO Office, Session Court Road, and a Gujranwala regional/district police-station address at an old building near Press Club / General Bus Stand / Model Town. These are official address leads; verify the exact current office and entrance.

Source: https://ace.punjab.gov.pk/gujranwala


## Pasrur Road, canal crossings and Jandiala Bridge disambiguation

The PMU District Land Use & Zoning Plan Report separates Pasrur Road into two planning segments: **Pasrur Road 1** from Upper Chenab Canal to Distributary Jandiala Baghwala, and **Pasrur Road 2** from that distributary to Cheema Floor Mills. Both are shown with a 100-foot planned right-of-way. This is planning ROW, not the measured existing carriageway width or proof of a bridge structure.

Source: https://pmu-lgcdd.gop.pk/public/assets/wp-content/uploads/landuse_report/District_Gujranwala_LandUse_Zoning_Plan_Report.pdf

GDA separately describes a one-way road along both banks of the Upper Chenab Canal from the GT Road bridge near Haji Murad Trust Eye Hospital to the bypass near WAPDA Town, built to relieve Chanda Qila Chowk congestion. The present alignment and one-way state must be rechecked against current mapped roads.

Source: https://gda.punjab.gov.pk/upperchenabroad

The name **Jandiala Bridge** is not yet uniquely resolved. Discovery leads point to:
- Farid Town Bridge, Jandiala Bagh Wala (listed as a canal bridge by a local directory);
- Chicharwali Bridge near the WAPDA grid station, Jandiala Baghwala, on Sialkot Bypass Road (a different road corridor);
- the Pasrur Road crossing at Distributary Jandiala Baghwala (a planning segment endpoint, but the planning report does not itself prove a bridge);
- a reported bridge at Wadala Sandhuan bus stop on Gujranwala–Pasrur Road, observed under construction in a local video dated 2 November 2025.

These remain candidate names/locations. Do not place a final bridge marker or mesh until the exact crossing, watercourse, road alignment, structure type and approaches are checked. Wadala Sandhuan and Jandiala Baghwala are rural/peri-urban context, not assumed city-core locations.

Additional sources:
- Urban Unit Gujranwala Regional Connectivity Plan: https://urbanunit.gov.pk/Download/publications/Files/13/2021/Gujranwala%20Regional%20Plan%20-%20Connectivity%20Plan.pdf
- OGRA outlet-wise fuel list (December 2026), which includes a Hamid Depot filling-station entry at Gujranwala Pasrur Road / Jandiala Baghwala: https://ogra.org.pk/download/19188?lang=en

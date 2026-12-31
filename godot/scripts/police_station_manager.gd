extends Node
class_name RavenPoliceStationManager

## Directory, roster, parking register and station-scoped dispatch bridge.
## No invented coordinates or automatic personnel/vehicle spawning.
const CATALOG_PATH := "res://data/gujranwala_police_stations.json"
const PATROL_DIRECTOR_PATH := NodePath("../PolicePatrolDirector")
var catalog: Dictionary = {}
var stations: Dictionary = {}
var staff_rosters: Dictionary = {}
var vehicle_parking: Dictionary = {}
var patrol_director: RavenPolicePatrolDirector

func _ready() -> void:
    _load_catalog()
    patrol_director = get_node_or_null(PATROL_DIRECTOR_PATH) as RavenPolicePatrolDirector
    if patrol_director == null:
        push_warning("RAVEN CITY: Police Station Manager could not find PolicePatrolDirector.")

func _load_catalog() -> void:
    if not FileAccess.file_exists(CATALOG_PATH):
        push_warning("RAVEN CITY: police station directory missing.")
        return
    var parser := JSON.new()
    var error := parser.parse(FileAccess.get_file_as_string(CATALOG_PATH))
    if error != OK or not parser.data is Dictionary:
        push_error("RAVEN CITY: police station directory JSON is invalid.")
        return
    var parsed: Dictionary = parser.data
    if int(parsed.get("schema_version", 0)) != 1:
        push_error("RAVEN CITY: unsupported police station directory version.")
        return
    catalog = parsed
    for circle_value in catalog.get("circles", []):
        if not circle_value is Dictionary:
            continue
        var circle: Dictionary = circle_value
        for station_value in circle.get("stations", []):
            if not station_value is Dictionary:
                continue
            var station: Dictionary = station_value.duplicate(true)
            var station_id := str(station.get("id", ""))
            if station_id == "" or stations.has(station_id):
                continue
            station["circle_id"] = str(circle.get("id", ""))
            station["circle_label"] = str(circle.get("label", ""))
            stations[station_id] = station
            staff_rosters[station_id] = {}
            vehicle_parking[station_id] = {}
    print("RAVEN CITY: police station manager ready (%d stations)." % stations.size())

func get_station_directory() -> Array:
    return stations.values().duplicate(true)

func get_station(station_id: String) -> Dictionary:
    if not stations.has(station_id):
        return {}
    return stations[station_id].duplicate(true)

func assign_staff_member(station_id: String, staff_id: String, role_id: String, shift_id: String = "day") -> bool:
    if not stations.has(station_id) or staff_id.strip_edges() == "" or role_id.strip_edges() == "":
        return false
    var roster: Dictionary = staff_rosters[station_id]
    roster[staff_id] = {"staff_id": staff_id, "role_id": role_id, "shift_id": shift_id, "on_duty": true}
    return true

func set_staff_duty(station_id: String, staff_id: String, on_duty: bool) -> bool:
    if not staff_rosters.has(station_id):
        return false
    var roster: Dictionary = staff_rosters[station_id]
    if not roster.has(staff_id):
        return false
    var member: Dictionary = roster[staff_id]
    member["on_duty"] = on_duty
    return true

func register_parked_vehicle(station_id: String, vehicle_id: String, vehicle_type: String) -> bool:
    if not stations.has(station_id) or vehicle_id.strip_edges() == "" or vehicle_type.strip_edges() == "":
        return false
    var parking: Dictionary = vehicle_parking[station_id]
    if parking.has(vehicle_id):
        return false
    parking[vehicle_id] = {"vehicle_id": vehicle_id, "vehicle_type": vehicle_type, "state": "parked"}
    return true

func set_vehicle_parking_state(station_id: String, vehicle_id: String, state: String) -> bool:
    if not vehicle_parking.has(station_id) or not ["parked", "deployed", "maintenance"].has(state):
        return false
    var parking: Dictionary = vehicle_parking[station_id]
    if not parking.has(vehicle_id):
        return false
    var vehicle: Dictionary = parking[vehicle_id]
    vehicle["state"] = state
    return true

func register_station_patrol_unit(station_id: String, unit_id: String, unit_type_id: String, world_position: Vector3) -> bool:
    if not stations.has(station_id) or patrol_director == null:
        return false
    return patrol_director.register_unit(unit_id, unit_type_id, world_position, station_id)

func create_station_incident(station_id: String, incident_type_id: String, world_position: Vector3, description: String = "") -> String:
    if not stations.has(station_id) or patrol_director == null:
        return ""
    return patrol_director.create_incident(incident_type_id, world_position, station_id, description)

func dispatch_station_incident(incident_id: String) -> String:
    if patrol_director == null:
        return ""
    return patrol_director.dispatch_nearest_unit(incident_id)

func get_station_snapshot(station_id: String) -> Dictionary:
    if not stations.has(station_id):
        return {}
    var roster: Dictionary = staff_rosters.get(station_id, {})
    var parking: Dictionary = vehicle_parking.get(station_id, {})
    var on_duty := 0
    var parked := 0
    var deployed := 0
    var maintenance := 0
    for member_value in roster.values():
        var member: Dictionary = member_value
        if bool(member.get("on_duty", false)):
            on_duty += 1
    for vehicle_value in parking.values():
        var vehicle: Dictionary = vehicle_value
        match str(vehicle.get("state", "")):
            "parked":
                parked += 1
            "deployed":
                deployed += 1
            "maintenance":
                maintenance += 1
    return {"station": get_station(station_id), "staff_total": roster.size(), "staff_on_duty": on_duty, "vehicles_total": parking.size(), "vehicles_parked": parked, "vehicles_deployed": deployed, "vehicles_maintenance": maintenance}

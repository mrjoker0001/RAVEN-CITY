extends Node
class_name RavenPolicePatrolDirector

## Data-driven patrol dispatch foundation. Units are registered by gameplay systems;
## no unverified district fleet quantities or vehicle models are spawned automatically.

signal incident_created(incident_id: String, incident: Dictionary)
signal unit_dispatched(unit_id: String, incident_id: String)
signal unit_arrived(unit_id: String, incident_id: String)
signal incident_resolved(incident_id: String)

const CATALOG_PATH := "res://data/pakistan_police_patrol_system.json"
const ARRIVAL_DISTANCE := 7.5

var catalog: Dictionary = {}
var unit_types: Dictionary = {}
var incident_types: Dictionary = {}
var units: Dictionary = {}
var incidents: Dictionary = {}
var next_incident_number: int = 1

func _ready() -> void:
    _load_catalog()

func _load_catalog() -> void:
    if not FileAccess.file_exists(CATALOG_PATH):
        push_warning("RAVEN CITY: police patrol catalogue missing.")
        return
    var parser := JSON.new()
    var error := parser.parse(FileAccess.get_file_as_string(CATALOG_PATH))
    if error != OK or not parser.data is Dictionary:
        push_error("RAVEN CITY: police patrol catalogue JSON is invalid.")
        return
    var parsed: Dictionary = parser.data
    if int(parsed.get("schema_version", 0)) != 1:
        push_error("RAVEN CITY: unsupported police patrol catalogue version.")
        return
    catalog = parsed
    for entry in catalog.get("unit_types", []):
        if entry is Dictionary and str(entry.get("id", "")) != "":
            unit_types[str(entry.id)] = entry
    for entry in catalog.get("incident_types", []):
        if entry is Dictionary and str(entry.get("id", "")) != "":
            incident_types[str(entry.id)] = entry
    print("RAVEN CITY: patrol director ready (%d unit types, %d incident types)." % [
        unit_types.size(), incident_types.size()
    ])

func register_unit(unit_id: String, unit_type_id: String, world_position: Vector3, jurisdiction: String = "gujranwala") -> bool:
    if unit_id.strip_edges() == "" or not unit_types.has(unit_type_id) or units.has(unit_id):
        return false
    var type_data: Dictionary = unit_types[unit_type_id]
    var supported: Array = type_data.get("supported_incidents", [])
    units[unit_id] = {
        "unit_id": unit_id,
        "unit_type_id": unit_type_id,
        "position": world_position,
        "jurisdiction": jurisdiction,
        "supported_incidents": supported.duplicate(),
        "state": "available",
        "active_incident_id": ""
    }
    return true

func unregister_unit(unit_id: String) -> bool:
    if not units.has(unit_id):
        return false
    var unit: Dictionary = units[unit_id]
    if str(unit.get("state", "")) == "dispatched" or str(unit.get("state", "")) == "on_scene":
        return false
    units.erase(unit_id)
    return true

func create_incident(incident_type_id: String, world_position: Vector3, jurisdiction: String = "gujranwala", description: String = "") -> String:
    if not incident_types.has(incident_type_id):
        return ""
    var incident_id := "RC-POL-%06d" % next_incident_number
    next_incident_number += 1
    var type_data: Dictionary = incident_types[incident_type_id]
    var incident := {
        "incident_id": incident_id,
        "incident_type_id": incident_type_id,
        "position": world_position,
        "jurisdiction": jurisdiction,
        "description": description,
        "priority": int(type_data.get("priority", 1)),
        "state": "queued",
        "assigned_unit_id": ""
    }
    incidents[incident_id] = incident
    incident_created.emit(incident_id, incident.duplicate())
    return incident_id

func dispatch_nearest_unit(incident_id: String) -> String:
    if not incidents.has(incident_id):
        return ""
    var incident: Dictionary = incidents[incident_id]
    if str(incident.get("state", "")) != "queued":
        return ""
    var chosen_id := ""
    var best_distance := INF
    var incident_type_id := str(incident.get("incident_type_id", ""))
    var incident_position: Vector3 = incident.get("position", Vector3.ZERO)
    var incident_jurisdiction := str(incident.get("jurisdiction", ""))
    for candidate_id in units:
        var unit: Dictionary = units[candidate_id]
        if str(unit.get("state", "")) != "available":
            continue
        if str(unit.get("jurisdiction", "")) != incident_jurisdiction:
            continue
        var supported_incidents: Array = unit.get("supported_incidents", [])
        if not supported_incidents.has(incident_type_id):
            continue
        var candidate_position: Vector3 = unit.get("position", Vector3.ZERO)
        var distance := candidate_position.distance_to(incident_position)
        if distance < best_distance:
            best_distance = distance
            chosen_id = str(candidate_id)
    if chosen_id == "":
        return ""
    var assigned: Dictionary = units[chosen_id]
    assigned["state"] = "dispatched"
    assigned["active_incident_id"] = incident_id
    incident["state"] = "dispatched"
    incident["assigned_unit_id"] = chosen_id
    unit_dispatched.emit(chosen_id, incident_id)
    return chosen_id

func update_unit_position(unit_id: String, world_position: Vector3) -> bool:
    if not units.has(unit_id):
        return false
    var unit: Dictionary = units[unit_id]
    unit["position"] = world_position
    if str(unit.get("state", "")) != "dispatched":
        return true
    var incident_id := str(unit.get("active_incident_id", ""))
    if not incidents.has(incident_id):
        return true
    var incident: Dictionary = incidents[incident_id]
    var target: Vector3 = incident.get("position", Vector3.ZERO)
    if world_position.distance_to(target) <= ARRIVAL_DISTANCE:
        unit["state"] = "on_scene"
        incident["state"] = "on_scene"
        unit_arrived.emit(unit_id, incident_id)
    return true

func complete_incident(incident_id: String) -> bool:
    if not incidents.has(incident_id):
        return false
    var incident: Dictionary = incidents[incident_id]
    if str(incident.get("state", "")) != "on_scene":
        return false
    var unit_id := str(incident.get("assigned_unit_id", ""))
    if units.has(unit_id):
        var unit: Dictionary = units[unit_id]
        unit["state"] = "available"
        unit["active_incident_id"] = ""
    incident["state"] = "resolved"
    incident_resolved.emit(incident_id)
    return true

func set_unit_off_duty(unit_id: String, off_duty: bool) -> bool:
    if not units.has(unit_id):
        return false
    var unit: Dictionary = units[unit_id]
    if str(unit.get("state", "")) in ["dispatched", "on_scene"]:
        return false
    unit["state"] = "off_duty" if off_duty else "available"
    return true

func get_unit_snapshot(unit_id: String) -> Dictionary:
    if not units.has(unit_id):
        return {}
    var snapshot: Dictionary = units[unit_id]
    return snapshot.duplicate(true)

func get_incident_snapshot(incident_id: String) -> Dictionary:
    if not incidents.has(incident_id):
        return {}
    var snapshot: Dictionary = incidents[incident_id]
    return snapshot.duplicate(true)

func get_dispatch_summary() -> Dictionary:
    var counts := {"available": 0, "dispatched": 0, "on_scene": 0, "off_duty": 0}
    for unit in units.values():
        var state := str(unit.get("state", ""))
        if counts.has(state):
            counts[state] = int(counts[state]) + 1
    return {
        "registered_units": units.size(),
        "queued_incidents": _count_incidents("queued"),
        "active_incidents": _count_incidents("dispatched") + _count_incidents("on_scene"),
        "unit_states": counts
    }

func _count_incidents(state_name: String) -> int:
    var total := 0
    for incident in incidents.values():
        if str(incident.get("state", "")) == state_name:
            total += 1
    return total

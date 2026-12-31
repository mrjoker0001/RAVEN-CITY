extends Node
class_name RavenEliteForceCoordinator

## Bridges manually registered District Elite Unit units into shared police dispatch.
const CATALOG_PATH := "res://data/elite_force_operations.json"
const PATROL_DIRECTOR_PATH := NodePath("../PolicePatrolDirector")
var catalog: Dictionary = {}
var patrol_director: RavenPolicePatrolDirector

func _ready() -> void:
    _load_catalog()
    patrol_director = get_node_or_null(PATROL_DIRECTOR_PATH) as RavenPolicePatrolDirector
    if patrol_director == null:
        push_warning("RAVEN CITY: Elite coordinator could not find PolicePatrolDirector.")

func _load_catalog() -> void:
    if not FileAccess.file_exists(CATALOG_PATH):
        push_warning("RAVEN CITY: Elite Force operations catalogue missing.")
        return
    var parser := JSON.new()
    var error := parser.parse(FileAccess.get_file_as_string(CATALOG_PATH))
    if error != OK or not parser.data is Dictionary:
        push_error("RAVEN CITY: Elite Force operations catalogue is invalid.")
        return
    var parsed: Dictionary = parser.data
    if int(parsed.get("schema_version", 0)) != 1:
        push_error("RAVEN CITY: unsupported Elite Force catalogue version.")
        return
    catalog = parsed
    print("RAVEN CITY: Elite Force catalogue ready (%d formations)." % [catalog.get("formations", []).size()])

func register_district_elite_unit(unit_id: String, world_position: Vector3, jurisdiction: String = "gujranwala") -> bool:
    if patrol_director == null:
        return false
    return patrol_director.register_unit(unit_id, "elite_force_deu", world_position, jurisdiction)

func request_specialist_support(world_position: Vector3, jurisdiction: String = "gujranwala", description: String = "") -> Dictionary:
    if patrol_director == null:
        return {}
    var incident_id := patrol_director.create_incident("elite_specialist_support", world_position, jurisdiction, description)
    if incident_id == "":
        return {}
    var unit_id := patrol_director.dispatch_nearest_unit(incident_id)
    return {"incident_id": incident_id, "assigned_unit_id": unit_id, "state": "dispatched" if unit_id != "" else "queued"}

func get_formation_catalog() -> Array:
    return catalog.get("formations", []).duplicate(true)

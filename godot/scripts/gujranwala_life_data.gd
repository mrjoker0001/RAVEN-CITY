extends RefCounted
class_name GujranwalaLifeData

const CATALOG_PATH := "res://data/gujranwala_life_simulation_catalog.json"

static func load_catalog() -> Dictionary:
	if not FileAccess.file_exists(CATALOG_PATH):
		push_warning("RAVEN CITY: life simulation catalogue is not present.")
		return {}
	var parser := JSON.new()
	var error := parser.parse(FileAccess.get_file_as_string(CATALOG_PATH))
	if error != OK:
		push_error("RAVEN CITY: life catalogue JSON error at line %d: %s" % [parser.get_error_line(), parser.get_error_message()])
		return {}
	if not parser.data is Dictionary:
		push_error("RAVEN CITY: life catalogue root must be a Dictionary.")
		return {}
	var data: Dictionary = parser.data
	if int(data.get("schema_version", 0)) != 1:
		push_error("RAVEN CITY: unsupported life catalogue schema version.")
		return {}
	for required_key in ["vehicle_families", "npc_archetypes", "building_archetypes", "door_system"]:
		if not data.has(required_key):
			push_error("RAVEN CITY: life catalogue missing required section: %s" % required_key)
			return {}
	return data

static func get_summary(data: Dictionary) -> String:
	var vehicles: Array = data.get("vehicle_families", [])
	var npcs: Array = data.get("npc_archetypes", [])
	var buildings: Array = data.get("building_archetypes", [])
	var doors: Dictionary = data.get("door_system", {})
	var door_types: Array = doors.get("door_types", [])
	return "Life catalogue loaded: %d vehicle families, %d NPC archetypes, %d building archetypes, %d door types." % [
		vehicles.size(), npcs.size(), buildings.size(), door_types.size()
	]

static func get_building_archetype(data: Dictionary, archetype_id: String) -> Dictionary:
	for item in data.get("building_archetypes", []):
		if item is Dictionary and str(item.get("id", "")) == archetype_id:
			return item
	return {}

static func get_vehicle_family(data: Dictionary, family_id: String) -> Dictionary:
	for item in data.get("vehicle_families", []):
		if item is Dictionary and str(item.get("id", "")) == family_id:
			return item
	return {}

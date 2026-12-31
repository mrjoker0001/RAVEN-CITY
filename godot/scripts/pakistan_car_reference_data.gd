extends RefCounted
class_name PakistanCarReferenceData

const CATALOG_PATH := "res://data/pakwheels_vehicle_reference_catalog.json"

static func load_catalog() -> Dictionary:
    if not FileAccess.file_exists(CATALOG_PATH):
        push_warning("RAVEN CITY: Pakistan car reference catalogue is missing.")
        return {}
    var parser := JSON.new()
    var error := parser.parse(FileAccess.get_file_as_string(CATALOG_PATH))
    if error != OK:
        push_error("RAVEN CITY: car reference JSON error at line %d: %s" % [parser.get_error_line(), parser.get_error_message()])
        return {}
    if not parser.data is Dictionary:
        push_error("RAVEN CITY: car reference root must be a Dictionary.")
        return {}
    var data: Dictionary = parser.data
    if int(data.get("schema_version", 0)) != 1 or not data.get("models", []) is Array:
        push_error("RAVEN CITY: unsupported or invalid car reference catalogue.")
        return {}
    for model in data.get("models", []):
        if not model is Dictionary or str(model.get("make", "")).is_empty() or str(model.get("model", "")).is_empty():
            push_error("RAVEN CITY: invalid car model record.")
            return {}
    return data

static func get_summary(data: Dictionary) -> String:
    var models: Array = data.get("models", [])
    var makes := {}
    for item in models:
        makes[str(item.get("make", ""))] = true
    return "Pakistan car reference catalogue loaded: %d models across %d makes. 3D assets are not yet created." % [models.size(), makes.size()]

static func find_model(data: Dictionary, make_name: String, model_name: String) -> Dictionary:
    for item in data.get("models", []):
        if str(item.get("make", "")).to_lower() == make_name.to_lower() and str(item.get("model", "")).to_lower() == model_name.to_lower():
            return item
    return {}

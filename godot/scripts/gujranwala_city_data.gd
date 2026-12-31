extends RefCounted
class_name GujranwalaCityData

const CATALOG_PATH := "res://data/gujranwala_city_catalog.json"

static func load_catalog() -> Dictionary:
    if not FileAccess.file_exists(CATALOG_PATH):
        push_error("RAVEN CITY: Gujranwala city catalog is missing.")
        return {}
    var source := FileAccess.get_file_as_string(CATALOG_PATH)
    var parser := JSON.new()
    var error := parser.parse(source)
    if error != OK:
        push_error("RAVEN CITY: Gujranwala catalog JSON error at line %d: %s" % [parser.get_error_line(), parser.get_error_message()])
        return {}
    if not parser.data is Dictionary:
        push_error("RAVEN CITY: Gujranwala catalog root must be a Dictionary.")
        return {}
    return parser.data

static func get_summary(catalog: Dictionary) -> String:
    var roads: Array = catalog.get("road_corridors", [])
    var landmarks: Array = catalog.get("landmarks", [])
    var parks: Array = catalog.get("parks", [])
    var neighbourhoods: Array = catalog.get("districts_and_neighbourhoods", [])
    return "Gujranwala catalog loaded: %d road corridors, %d landmarks, %d parks, %d neighbourhoods." % [
        roads.size(), landmarks.size(), parks.size(), neighbourhoods.size()
    ]

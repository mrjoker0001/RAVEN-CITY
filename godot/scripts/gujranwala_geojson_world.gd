extends Node3D
class_name GujranwalaGeoJSONWorld

## Builds a lightweight first-pass 3D city blockout from the generated OSM
## GeoJSON. It is a geometry importer, not the final art pass.
@export_file("*.geojson") var geojson_path := "res://data/generated/gujranwala_core.geojson"
@export_file("*.json") var road_graph_path := "res://data/generated/road_network_graph.json"
@export var origin_latitude := 32.16
@export var origin_longitude := 74.18
@export var road_y := 0.035
@export var default_building_height := 8.0
@export var max_features := 4000

var road_material: StandardMaterial3D
var building_material: StandardMaterial3D
var park_material: StandardMaterial3D
var water_material: StandardMaterial3D
var railway_material: StandardMaterial3D
var canal_material: StandardMaterial3D
var road_surface_materials: Dictionary = {}
var building_type_materials: Dictionary = {}

func _ready() -> void:
	road_material = _make_material(Color(0.105, 0.115, 0.12), 0.92)
	building_material = _make_material(Color(0.66, 0.61, 0.53), 0.88)
	park_material = _make_material(Color(0.19, 0.34, 0.17), 0.95)
	water_material = _make_material(Color(0.12, 0.31, 0.39), 0.32)
	railway_material = _make_material(Color(0.24, 0.22, 0.20), 0.82)
	canal_material = _make_material(Color(0.08, 0.29, 0.39), 0.28)
	if not FileAccess.file_exists(geojson_path):
		push_warning("Gujranwala GeoJSON missing. Build/download the GitHub Actions artifact first.")
		return
	var parsed := JSON.parse_string(FileAccess.get_file_as_string(geojson_path))
	if not parsed is Dictionary or not parsed.has("features"):
		push_error("Invalid Gujranwala GeoJSON FeatureCollection.")
		return
	var features: Array = parsed["features"]
	var processed := 0
	for feature in features:
		if processed >= max_features:
			break
		if not feature is Dictionary:
			continue
		var geometry: Dictionary = feature.get("geometry", {})
		var properties: Dictionary = feature.get("properties", {})
		if geometry.is_empty():
			continue
		var kind: String = str(geometry.get("type", ""))
		var tags: Dictionary = properties.get("tags", properties)
		if tags.has("highway"):
			_build_roads(kind, geometry.get("coordinates", []), tags)
		elif tags.has("railway") and str(tags.get("railway", "")) in ["rail", "light_rail", "tram", "disused", "abandoned"]:
			_build_linear_features(kind, geometry.get("coordinates", []), 2.2, railway_material)
		elif tags.has("waterway") and str(tags.get("waterway", "")) in ["river", "canal", "stream", "drain", "ditch"]:
			var channel_width := 3.0
			if str(tags.get("waterway", "")) == "river":
				channel_width = 8.0
			elif str(tags.get("waterway", "")) in ["stream", "drain", "ditch"]:
				channel_width = 1.2
			_build_linear_features(kind, geometry.get("coordinates", []), channel_width, canal_material)
		elif tags.has("building"):
			_build_buildings(kind, geometry.get("coordinates", []), tags)
		elif tags.get("natural", "") == "water" or tags.get("landuse", "") == "reservoir":
			_build_areas(kind, geometry.get("coordinates", []), water_material)
		elif tags.get("leisure", "") == "park" or tags.get("landuse", "") == "grass":
			_build_areas(kind, geometry.get("coordinates", []), park_material)
		processed += 1
	_build_junction_patches()
	print("RAVEN CITY: imported ", processed, " Gujranwala OSM features.")

func _build_junction_patches() -> void:
	# Fill small gaps where the evidence-based road graph finds shared OSM vertices.
	# These are neutral asphalt pads, not finished junction markings or signal layouts.
	if not FileAccess.file_exists(road_graph_path):
		push_warning("Road graph missing; skipping junction candidate pads.")
		return
	var graph_data := JSON.parse_string(FileAccess.get_file_as_string(road_graph_path))
	if not graph_data is Dictionary:
		push_warning("Invalid road graph JSON; skipping junction candidate pads.")
		return
	var candidates: Array = graph_data.get("junction_candidates", [])
	var edge_by_id: Dictionary = {}
	for edge in graph_data.get("edges", []):
		if edge is Dictionary:
			edge_by_id[str(edge.get("id", ""))] = edge
	for candidate in candidates:
		if not candidate is Dictionary:
			continue
		var coord: Array = candidate.get("coordinate", [])
		if coord.size() < 2:
			continue
		var center := _to_world(coord)
		var max_road_width := 0.0
		for edge_id in candidate.get("connected_edge_ids", []):
			var edge: Dictionary = edge_by_id.get(str(edge_id), {})
			max_road_width = maxf(max_road_width, float(edge.get("road_width_m", 5.2)))
		if max_road_width <= 0.0:
			max_road_width = 5.2
		var radius := max_road_width * 0.5 + 0.15
		var st := SurfaceTool.new()
		st.begin(Mesh.PRIMITIVE_TRIANGLES)
		var segments := 12
		for i in range(segments):
			var a0 := TAU * float(i) / float(segments)
			var a1 := TAU * float(i + 1) / float(segments)
			var p0 := center + Vector3(cos(a0) * radius, road_y + 0.008, sin(a0) * radius)
			var p1 := center + Vector3(cos(a1) * radius, road_y + 0.008, sin(a1) * radius)
			var c := center + Vector3.UP * (road_y + 0.008)
			st.add_vertex(c)
			st.add_vertex(p1)
			st.add_vertex(p0)
		st.generate_normals()
		var mesh := st.commit()
		if mesh != null:
			var patch := MeshInstance3D.new()
			patch.mesh = mesh
			patch.material_override = _road_material_for_surface("asphalt")
			patch.name = "OSMJunctionCandidatePad"
			patch.set_meta("junction_candidate_id", str(candidate.get("id", "")))
			patch.set_meta("junction_degree", int(candidate.get("degree", 0)))
			patch.set_meta("visual_radius_is_estimated", true)
			patch.set_meta("max_connected_road_width_m", max_road_width)
			add_child(patch)

func _make_material(color: Color, roughness_value: float) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = roughness_value
	return material

func _to_world(coord: Array) -> Vector3:
	var lat := float(coord[1])
	var lon := float(coord[0])
	var x := (lon - origin_longitude) * 111320.0 * cos(deg_to_rad(origin_latitude))
	var z := -(lat - origin_latitude) * 110540.0
	return Vector3(x, 0.0, z)

func _road_width(road_type: String, tags: Dictionary = {}) -> float:
	# Prefer mapped width. If absent, estimate from lanes/class and keep the
	# estimate conservative; this is visual blockout data, not surveyed width.
	var explicit_width := _parse_distance_m(tags.get("width", ""))
	if explicit_width > 0.5 and explicit_width < 80.0:
		return explicit_width
	var lanes := int(str(tags.get("lanes", "0")))
	if lanes > 0 and lanes <= 12:
		return clampf(float(lanes) * 3.1, 2.5, 32.0)
	match road_type:
		"motorway", "trunk": return 13.0
		"primary": return 10.0
		"secondary": return 8.0
		"tertiary": return 6.5
		"residential", "unclassified": return 5.2
		"service": return 3.5
		_: return 2.6

func _parse_distance_m(value: Variant) -> float:
	var raw := str(value).strip_edges().to_lower()
	if raw.is_empty():
		return 0.0
	var cleaned := raw.replace("meters", "").replace("meter", "").replace("metres", "").replace("metre", "").replace("m", "").strip_edges()
	if cleaned.is_valid_float():
		return float(cleaned)
	return 0.0

func _road_material_for_surface(surface: String) -> StandardMaterial3D:
	if road_surface_materials.has(surface):
		return road_surface_materials[surface]
	var color := Color(0.105, 0.115, 0.12)
	match surface:
		"concrete", "concrete:plates": color = Color(0.31, 0.31, 0.29)
		"paving_stones", "sett", "cobblestone": color = Color(0.34, 0.32, 0.28)
		"gravel", "fine_gravel": color = Color(0.38, 0.35, 0.29)
		"ground", "dirt", "earth", "unpaved": color = Color(0.36, 0.29, 0.20)
		"asphalt", "chipseal": color = Color(0.105, 0.115, 0.12)
	var material := _make_material(color, 0.94)
	road_surface_materials[surface] = material
	return material

func _build_linear_features(kind: String, coords: Variant, width: float, material: Material) -> void:
	var lines: Array = []
	if kind == "LineString":
		lines.append(coords)
	elif kind == "MultiLineString":
		lines = coords
	else:
		return
	for line in lines:
		if line.size() < 2:
			continue
		var st := SurfaceTool.new()
		st.begin(Mesh.PRIMITIVE_TRIANGLES)
		for i in range(line.size() - 1):
			var a := _to_world(line[i])
			var b := _to_world(line[i + 1])
			var direction := Vector2(b.x - a.x, b.z - a.z)
			if direction.length_squared() < 0.01:
				continue
			var side := Vector3(-direction.normalized().y, 0.0, direction.normalized().x) * width * 0.5
			var a1 := a + side
			var a2 := a - side
			var b1 := b + side
			var b2 := b - side
			a1.y = road_y + 0.015
			a2.y = road_y + 0.015
			b1.y = road_y + 0.015
			b2.y = road_y + 0.015
			_add_quad(st, a1, b1, b2, a2)
		st.generate_normals()
		var mesh := st.commit()
		if mesh != null:
			var instance := MeshInstance3D.new()
			instance.mesh = mesh
			instance.material_override = material
			add_child(instance)

func _build_roads(kind: String, coords: Variant, tags: Dictionary) -> void:
	var lines: Array = []
	if kind == "LineString":
		lines.append(coords)
	elif kind == "MultiLineString":
		lines = coords
	else:
		return
	var road_type := str(tags.get("highway", "residential"))
	var width := _road_width(road_type, tags) * 0.5
	var surface := str(tags.get("surface", ""))
	var material := _road_material_for_surface(surface)
	for line in lines:
		if line.size() < 2:
			continue
		var st := SurfaceTool.new()
		st.begin(Mesh.PRIMITIVE_TRIANGLES)
		for i in range(line.size() - 1):
			var a := _to_world(line[i])
			var b := _to_world(line[i + 1])
			var direction := Vector2(b.x - a.x, b.z - a.z)
			if direction.length_squared() < 0.01:
				continue
			var side := Vector3(-direction.normalized().y, 0.0, direction.normalized().x) * width
			var a1 := a + side
			var a2 := a - side
			var b1 := b + side
			var b2 := b - side
			a1.y = road_y
			a2.y = road_y
			b1.y = road_y
			b2.y = road_y
			_add_quad(st, a1, b1, b2, a2)
		st.generate_normals()
		var mesh := st.commit()
		if mesh != null:
			var instance := MeshInstance3D.new()
			instance.mesh = mesh
			instance.material_override = material
			instance.name = str(tags.get("name", road_type))
			instance.set_meta("road_class", road_type)
			instance.set_meta("road_surface", surface)
			instance.set_meta("road_lanes", str(tags.get("lanes", "")))
			instance.set_meta("road_oneway", str(tags.get("oneway", "")))
			add_child(instance)
			instance.create_trimesh_collision()
			_build_roadside_features(line, width * 2.0, tags)

func _build_roadside_features(line: Array, road_width: float, tags: Dictionary) -> void:
	# Only add generated pavements when OSM explicitly indicates a sidewalk.
	# This avoids pretending every Pakistani street has a footpath.
	var sidewalk_tag := str(tags.get("sidewalk", "")).to_lower()
	if sidewalk_tag == "separate":
		return # A separately mapped footway should be rendered from its own feature.
	var left_tag := str(tags.get("sidewalk:left", "")).to_lower()
	var right_tag := str(tags.get("sidewalk:right", "")).to_lower()
	var has_left := left_tag in ["yes", "both", "left"] or (not tags.has("sidewalk:left") and sidewalk_tag in ["yes", "both", "left"])
	var has_right := right_tag in ["yes", "both", "right"] or (not tags.has("sidewalk:right") and sidewalk_tag in ["yes", "both", "right"])
	if not has_left and not has_right:
		return
	var tagged_sidewalk_width := _parse_distance_m(tags.get("sidewalk:width", tags.get("width:sidewalk", "")))
	var sidewalk_width := tagged_sidewalk_width
	var width_is_estimated := tagged_sidewalk_width < 0.5 or tagged_sidewalk_width > 8.0
	if width_is_estimated:
		sidewalk_width = 1.5 # Explicitly a visual fallback, not a measured width.
	var material := _make_material(Color(0.43, 0.42, 0.38), 0.96)
	for side_sign in [-1.0, 1.0]:
		if side_sign < 0.0 and not has_left:
			continue
		if side_sign > 0.0 and not has_right:
			continue
		var st := SurfaceTool.new()
		st.begin(Mesh.PRIMITIVE_TRIANGLES)
		for i in range(line.size() - 1):
			var a := _to_world(line[i])
			var b := _to_world(line[i + 1])
			var direction := Vector2(b.x - a.x, b.z - a.z)
			if direction.length_squared() < 0.01:
				continue
			var side := Vector3(-direction.normalized().y, 0.0, direction.normalized().x) * side_sign
			var inner_a := a + side * (road_width * 0.5 + 0.08)
			var inner_b := b + side * (road_width * 0.5 + 0.08)
			var outer_a := inner_a + side * sidewalk_width
			var outer_b := inner_b + side * sidewalk_width
			inner_a.y = road_y + 0.055
			inner_b.y = road_y + 0.055
			outer_a.y = road_y + 0.055
			outer_b.y = road_y + 0.055
			_add_quad(st, inner_a, inner_b, outer_b, outer_a)
		st.generate_normals()
		var mesh := st.commit()
		if mesh != null:
			var pavement := MeshInstance3D.new()
			pavement.mesh = mesh
			pavement.material_override = material
			pavement.name = "MappedSidewalk"
			pavement.set_meta("source_sidewalk_tag", sidewalk_tag)
			pavement.set_meta("sidewalk_width_m", sidewalk_width)
			pavement.set_meta("width_is_estimated", width_is_estimated)
			add_child(pavement)

func _building_material_for(building_kind: String) -> StandardMaterial3D:
	if building_type_materials.has(building_kind):
		return building_type_materials[building_kind]
	var color := Color(0.66, 0.61, 0.53)
	match building_kind:
		"commercial", "retail", "supermarket": color = Color(0.70, 0.65, 0.56)
		"industrial", "warehouse", "garages": color = Color(0.55, 0.55, 0.51)
		"apartments", "residential", "house", "detached": color = Color(0.72, 0.66, 0.57)
		"school", "university", "college": color = Color(0.68, 0.62, 0.49)
		"hospital", "clinic": color = Color(0.72, 0.70, 0.63)
		"mosque": color = Color(0.68, 0.65, 0.54)
	var material := _make_material(color, 0.9)
	building_type_materials[building_kind] = material
	return material

func _build_buildings(kind: String, coords: Variant, tags: Dictionary) -> void:
	var polygons: Array = []
	if kind == "Polygon":
		polygons.append(coords)
	elif kind == "MultiPolygon":
		for polygon in coords:
			polygons.append(polygon)
	else:
		return
	var building_kind := str(tags.get("building", "yes"))
	var levels_value := str(tags.get("building:levels", "")).strip_edges()
	var levels := 2.0
	if levels_value.is_valid_float():
		levels = clampf(float(levels_value), 1.0, 20.0)
	var height_value := str(tags.get("height", "")).to_lower().replace("meters", "").replace("meter", "").replace("metres", "").replace("metre", "").replace("m", "").strip_edges()
	var height := levels * 3.1
	if height_value.is_valid_float():
		height = float(height_value)
	height = clampf(height, 2.8, 65.0)
	var facade_material := _building_material_for(building_kind)
	for polygon in polygons:
		if polygon.is_empty() or polygon[0].size() < 4:
			continue
		var ring: Array = polygon[0]
		var points := PackedVector2Array()
		var world_points: Array[Vector3] = []
		for i in range(ring.size() - 1):
			var p := _to_world(ring[i])
			points.append(Vector2(p.x, p.z))
			world_points.append(p)
		if points.size() < 3:
			continue
		var indices := Geometry2D.triangulate_polygon(points)
		if indices.is_empty():
			continue
		var st := SurfaceTool.new()
		st.begin(Mesh.PRIMITIVE_TRIANGLES)
		for index in range(0, indices.size(), 3):
			var p0: Vector3 = world_points[indices[index]]
			var p1: Vector3 = world_points[indices[index + 1]]
			var p2: Vector3 = world_points[indices[index + 2]]
			p0.y = height
			p1.y = height
			p2.y = height
			st.add_vertex(p0)
			st.add_vertex(p1)
			st.add_vertex(p2)
		for i in range(world_points.size()):
			var a: Vector3 = world_points[i]
			var b: Vector3 = world_points[(i + 1) % world_points.size()]
			var a_top := a + Vector3.UP * height
			var b_top := b + Vector3.UP * height
			_add_quad(st, a, b, b_top, a_top)
		st.generate_normals()
		var mesh := st.commit()
		if mesh != null:
			var instance := MeshInstance3D.new()
			instance.mesh = mesh
			instance.material_override = facade_material
			instance.name = building_kind
			instance.set_meta("building_type", building_kind)
			instance.set_meta("building_height_m", height)
			instance.set_meta("building_levels", levels)
			add_child(instance)
			instance.create_trimesh_collision()

func _build_areas(kind: String, coords: Variant, material: Material) -> void:
	# GeoJSON MultiPolygon coordinates are [polygon][ring][position].
	# Keep each polygon intact; flattening its rings makes the outer ring vanish.
	var polygons: Array = []
	if kind == "Polygon":
		polygons.append(coords)
	elif kind == "MultiPolygon":
		polygons = coords
	else:
		return
	for polygon in polygons:
		if not polygon is Array or polygon.is_empty():
			continue
		var ring: Array = polygon[0]
		if ring.size() < 4:
			continue
		var points := PackedVector2Array()
		for i in range(ring.size() - 1):
			var p := _to_world(ring[i])
			points.append(Vector2(p.x, p.z))
		if points.size() < 3:
			continue
		var indices := Geometry2D.triangulate_polygon(points)
		if indices.is_empty():
			continue
		var st := SurfaceTool.new()
		st.begin(Mesh.PRIMITIVE_TRIANGLES)
		for i in range(0, indices.size(), 3):
			var a := points[indices[i]]
			var b := points[indices[i + 1]]
			var c := points[indices[i + 2]]
			st.add_vertex(Vector3(a.x, road_y - 0.01, a.y))
			st.add_vertex(Vector3(b.x, road_y - 0.01, b.y))
			st.add_vertex(Vector3(c.x, road_y - 0.01, c.y))
		st.generate_normals()
		var mesh := st.commit()
		if mesh != null:
			var instance := MeshInstance3D.new()
			instance.mesh = mesh
			instance.material_override = material
			add_child(instance)

func _add_quad(st: SurfaceTool, a: Vector3, b: Vector3, c: Vector3, d: Vector3) -> void:
	st.add_vertex(a)
	st.add_vertex(b)
	st.add_vertex(c)
	st.add_vertex(a)
	st.add_vertex(c)
	st.add_vertex(d)

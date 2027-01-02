extends Node3D

## RAVEN CITY - Pakistan environment and first third-person movement test.

@export_file("*.tscn") var starting_character_scene: String = "res://scenes/hero_male.tscn"

func _ready() -> void:
    _build_environment()
    if FileAccess.file_exists("res://data/generated/gujranwala_core.geojson"):
        _build_geographic_city()
    else:
        _build_world()
    _build_player()
    var city_catalog := GujranwalaCityData.load_catalog()
    if not city_catalog.is_empty():
        print(GujranwalaCityData.get_summary(city_catalog))
    var life_catalog := GujranwalaLifeData.load_catalog()
    if not life_catalog.is_empty():
        print(GujranwalaLifeData.get_summary(life_catalog))
    var car_catalog := PakistanCarReferenceData.load_catalog()
    if not car_catalog.is_empty():
        print(PakistanCarReferenceData.get_summary(car_catalog))
    var car_generation_research := PakistanCarReferenceData.load_generation_research()
    if not car_generation_research.is_empty():
        print(PakistanCarReferenceData.get_generation_summary(car_generation_research))
    _build_police_patrol_director()
    _build_elite_force_coordinator()
    _build_police_station_manager()
    print("RAVEN CITY playable character prototype initialized.")

func _material(color: Color, roughness_value: float = 1.0) -> StandardMaterial3D:
    var material := StandardMaterial3D.new()
    material.albedo_color = color
    material.roughness = roughness_value
    return material

func _add_plane(node_name: String, dimensions: Vector2, position_value: Vector3, color: Color) -> MeshInstance3D:
    var instance := MeshInstance3D.new()
    instance.name = node_name
    var plane := PlaneMesh.new()
    plane.size = dimensions
    instance.mesh = plane
    instance.material_override = _material(color)
    instance.position = position_value
    add_child(instance)
    return instance

func _add_box(node_name: String, dimensions: Vector3, position_value: Vector3, color: Color) -> MeshInstance3D:
    var instance := MeshInstance3D.new()
    instance.name = node_name
    var mesh := BoxMesh.new()
    mesh.size = dimensions
    instance.mesh = mesh
    instance.material_override = _material(color)
    instance.position = position_value
    add_child(instance)
    return instance

func _build_environment() -> void:
    var world_environment := WorldEnvironment.new()
    var environment := Environment.new()
    environment.background_mode = Environment.BG_SKY
    var sky := Sky.new()
    var sky_material := ProceduralSkyMaterial.new()
    sky_material.sky_top_color = Color(0.12, 0.34, 0.62)
    sky_material.sky_horizon_color = Color(0.66, 0.79, 0.88)
    sky_material.ground_bottom_color = Color(0.20, 0.25, 0.18)
    sky_material.ground_horizon_color = Color(0.68, 0.75, 0.70)
    sky.sky_material = sky_material
    environment.sky = sky
    environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
    environment.ambient_light_color = Color(0.72, 0.79, 0.88)
    environment.ambient_light_energy = 0.65
    world_environment.environment = environment
    add_child(world_environment)

    var sun := DirectionalLight3D.new()
    sun.name = "PakistaniSunlight"
    sun.rotation_degrees = Vector3(-48.0, -28.0, 0.0)
    sun.light_energy = 1.15
    sun.shadow_enabled = true
    add_child(sun)

func _build_world() -> void:
    _add_plane("Grassland", Vector2(120.0, 120.0), Vector3.ZERO, Color(0.20, 0.34, 0.18))
    var ground_body := StaticBody3D.new()
    ground_body.name = "GroundCollision"
    var ground_collision := CollisionShape3D.new()
    ground_collision.shape = WorldBoundaryShape3D.new()
    ground_body.add_child(ground_collision)
    add_child(ground_body)
    _add_plane("MainRoad", Vector2(9.0, 100.0), Vector3(0.0, 0.035, 0.0), Color(0.105, 0.12, 0.13))

    for z in range(-45, 50, 10):
        _add_box("RoadCentreMarking", Vector3(0.22, 0.035, 4.2), Vector3(0.0, 0.075, float(z)), Color(0.94, 0.88, 0.62))

    for side in [-1.0, 1.0]:
        _add_box("RoadEdgeLine", Vector3(0.14, 0.025, 100.0), Vector3(side * 4.15, 0.07, 0.0), Color(0.88, 0.88, 0.82))

    _add_buildings()
    _add_trees()
    # Temporary standalone door interaction rig removed from the founder-facing fallback view.
    _add_police_station_prototype()

func _add_buildings() -> void:
    var building_colors: Array[Color] = [
        Color(0.76, 0.66, 0.51),
        Color(0.82, 0.78, 0.67),
        Color(0.66, 0.70, 0.69),
        Color(0.72, 0.57, 0.43)
    ]
    var positions: Array[Vector3] = [
        Vector3(-13.0, 3.0, -17.0),
        Vector3(14.0, 4.0, -25.0),
        Vector3(-17.0, 2.5, 8.0),
        Vector3(16.0, 3.5, 17.0),
        Vector3(-12.0, 3.0, 32.0),
        Vector3(13.0, 2.8, 39.0)
    ]
    for i in range(positions.size()):
        var height_value := positions[i].y * 2.0
        _add_box("PlaceholderPakistaniBuilding", Vector3(8.0, height_value, 9.0), positions[i], building_colors[i % building_colors.size()])

func _add_trees() -> void:
    for z in range(-40, 46, 14):
        _add_tree(Vector3(-8.0, 0.0, float(z)))
        _add_tree(Vector3(8.0, 0.0, float(z) + 6.0))

func _add_tree(tree_position: Vector3) -> void:
    var trunk := MeshInstance3D.new()
    var trunk_mesh := CylinderMesh.new()
    trunk_mesh.top_radius = 0.22
    trunk_mesh.bottom_radius = 0.34
    trunk_mesh.height = 2.2
    trunk.mesh = trunk_mesh
    trunk.material_override = _material(Color(0.30, 0.19, 0.10))
    trunk.position = tree_position + Vector3(0.0, 1.1, 0.0)
    add_child(trunk)

    var crown := MeshInstance3D.new()
    var crown_mesh := SphereMesh.new()
    crown_mesh.radius = 1.35
    crown_mesh.height = 2.7
    crown.mesh = crown_mesh
    crown.material_override = _material(Color(0.12, 0.29, 0.13))
    crown.position = tree_position + Vector3(0.0, 2.9, 0.0)
    add_child(crown)

func _build_player() -> void:
    var player := CharacterBody3D.new()
    player.name = "Player"
    player.position = Vector3(0.0, 0.2, 15.0)
    player.set_script(load("res://scripts/player_controller.gd"))
    player.set("character_scene_path", starting_character_scene)
    add_child(player)

    var controls := CanvasLayer.new()
    controls.name = "MobileControls"
    add_child(controls)

    var overlay := Control.new()
    overlay.name = "TouchOverlay"
    overlay.set_script(load("res://scripts/mobile_controls.gd"))
    overlay.set("player_path", NodePath("../../Player"))
    controls.add_child(overlay)

func _build_geographic_city() -> void:
    # Keep a simple walkable ground and collision beneath the imported OSM tile.
    _add_plane("GujranwalaGroundBase", Vector2(2400.0, 2400.0), Vector3(0.0, -0.16, 0.0), Color(0.24, 0.31, 0.21))
    var ground_body := StaticBody3D.new()
    ground_body.name = "GujranwalaGroundCollision"
    var ground_collision := CollisionShape3D.new()
    var ground_shape := BoxShape3D.new()
    ground_shape.size = Vector3(2400.0, 0.2, 2400.0)
    ground_collision.shape = ground_shape
    ground_collision.position.y = -0.26
    ground_body.add_child(ground_collision)
    add_child(ground_body)

    var city_script := load("res://scripts/gujranwala_geojson_world.gd")
    if city_script == null:
        push_error("Gujranwala GeoJSON importer script could not be loaded.")
        return
    var city := Node3D.new()
    city.name = "GujranwalaGeoJSONCity"
    city.set_script(city_script)
    add_child(city)

func _add_demo_doorway() -> void:
    # Temporary interaction test rig in the fallback prototype scene only.
    # Real mapped buildings will receive door anchors from the frontage system.
    var doorway := Node3D.new()
    doorway.name = "DoorInteractionTestRig"
    doorway.position = Vector3(-3.0, 0.0, 8.0)
    add_child(doorway)

    var frame_material := _material(Color(0.70, 0.63, 0.51), 0.9)
    for side in [-1.0, 1.0]:
        var post := MeshInstance3D.new()
        var post_mesh := BoxMesh.new()
        post_mesh.size = Vector3(0.22, 2.5, 0.28)
        post.mesh = post_mesh
        post.material_override = frame_material
        post.position = Vector3(side * 0.62, 1.25, 0.0)
        doorway.add_child(post)

    var lintel := MeshInstance3D.new()
    var lintel_mesh := BoxMesh.new()
    lintel_mesh.size = Vector3(1.46, 0.24, 0.3)
    lintel.mesh = lintel_mesh
    lintel.material_override = frame_material
    lintel.position = Vector3(0.0, 2.52, 0.0)
    doorway.add_child(lintel)

    var door := Node3D.new()
    door.name = "DemoFrontDoor"
    door.set_script(load("res://scripts/door_interactable.gd"))
    door.set("building_id", "prototype_house_001")
    door.set("door_id", "front_door_001")
    door.set("prompt_text", "TAP TO OPEN")
    doorway.add_child(door)
    print("RAVEN CITY: temporary door interaction test rig created.")


func _build_police_patrol_director() -> void:
    var director := Node.new()
    director.name = "PolicePatrolDirector"
    director.set_script(load("res://scripts/police_patrol_director.gd"))
    add_child(director)
    print("RAVEN CITY: district police patrol dispatch foundation attached.")

func _build_elite_force_coordinator() -> void:
    var coordinator := Node.new()
    coordinator.name = "EliteForceCoordinator"
    coordinator.set_script(load("res://scripts/elite_force_coordinator.gd"))
    add_child(coordinator)
    print("RAVEN CITY: Elite Force specialist support coordinator attached.")

func _build_police_station_manager() -> void:
    var manager := Node.new()
    manager.name = "PoliceStationManager"
    manager.set_script(load("res://scripts/police_station_manager.gd"))
    add_child(manager)
    print("RAVEN CITY: Gujranwala Police Station Manager attached.")


func _add_police_station_prototype() -> void:
    var packed_scene := load("res://scenes/police_station_prototype.tscn") as PackedScene
    if packed_scene == null:
        push_warning("RAVEN CITY: police station prototype scene could not be loaded.")
        return
    var station := packed_scene.instantiate()
    station.name = "PoliceStationPrototype_Unmapped"
    station.position = Vector3(-16.0, 0.0, -25.0)
    add_child(station)
    print("RAVEN CITY: unmapped police station prototype placed in fallback test world only.")

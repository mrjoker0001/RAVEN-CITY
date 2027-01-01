extends Node3D

## Unmapped modular police-station architecture prototype.
## Geometry is an original greybox study, not a scan or representation of a named real station.

const WALL := Color(0.78, 0.74, 0.65)
const TRIM := Color(0.20, 0.30, 0.25)
const DARK := Color(0.12, 0.16, 0.15)
const FLOOR := Color(0.48, 0.45, 0.39)
const GLASS := Color(0.22, 0.38, 0.43, 0.72)
const WOOD := Color(0.34, 0.22, 0.14)

func _ready() -> void:
    _build_station()
    print("RAVEN CITY: unmapped police station exterior/interior prototype loaded.")

func _mat(color: Color, roughness: float = 0.86, metallic: float = 0.0) -> StandardMaterial3D:
    var material := StandardMaterial3D.new()
    material.albedo_color = color
    material.roughness = roughness
    material.metallic = metallic
    if color.a < 1.0:
        material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
    return material

func _box(parent: Node3D, label: String, size: Vector3, pos: Vector3, material: Material, collision: bool = false) -> MeshInstance3D:
    var mesh_node := MeshInstance3D.new()
    mesh_node.name = label
    var mesh := BoxMesh.new()
    mesh.size = size
    mesh_node.mesh = mesh
    mesh_node.material_override = material
    mesh_node.position = pos
    parent.add_child(mesh_node)
    if collision:
        var body := StaticBody3D.new()
        body.name = label + "Collision"
        var shape_node := CollisionShape3D.new()
        var shape := BoxShape3D.new()
        shape.size = size
        shape_node.shape = shape
        body.position = pos
        body.add_child(shape_node)
        parent.add_child(body)
    return mesh_node

func _label(parent: Node3D, label: String, text_value: String, pos: Vector3, font_size_value: int, color: Color) -> void:
    var text_node := Label3D.new()
    text_node.name = label
    text_node.text = text_value
    text_node.position = pos
    text_node.font_size = font_size_value
    text_node.pixel_size = 0.004
    text_node.modulate = color
    text_node.outline_size = 8
    text_node.outline_modulate = Color(0.08, 0.10, 0.09)
    text_node.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    parent.add_child(text_node)

func _build_station() -> void:
    var walls := _mat(WALL)
    var trim := _mat(TRIM)
    var dark := _mat(DARK)
    var floor_mat := _mat(FLOOR)
    var glass := _mat(GLASS, 0.22, 0.12)
    var wood := _mat(WOOD)

    # Main public-facing building shell. Front entrance is intentionally left open for the door leaf.
    _box(self, "PublicLobbyFloor", Vector3(13.6, 0.22, 11.6), Vector3(0, -0.11, 0), floor_mat, true)
    _box(self, "RearWall", Vector3(13.6, 4.2, 0.30), Vector3(0, 2.1, -5.8), walls, true)
    _box(self, "LeftWall", Vector3(0.30, 4.2, 11.6), Vector3(-6.8, 2.1, 0), walls, true)
    _box(self, "RightWall", Vector3(0.30, 4.2, 11.6), Vector3(6.8, 2.1, 0), walls, true)
    _box(self, "FrontLeftWall", Vector3(5.6, 4.2, 0.30), Vector3(-4.0, 2.1, 5.8), walls, true)
    _box(self, "FrontRightWall", Vector3(5.6, 4.2, 0.30), Vector3(4.0, 2.1, 5.8), walls, true)
    _box(self, "FrontDoorLintel", Vector3(2.4, 1.05, 0.30), Vector3(0, 3.675, 5.8), walls, true)
    _box(self, "RoofSlab", Vector3(14.0, 0.28, 12.0), Vector3(0, 4.25, 0), trim, true)
    _box(self, "FrontParapet", Vector3(14.0, 0.65, 0.34), Vector3(0, 4.70, 5.8), walls)

    # Raised entrance canopy, restrained green trim and two square columns.
    _box(self, "EntranceCanopy", Vector3(5.4, 0.22, 2.4), Vector3(0, 4.0, 7.0), trim, true)
    for side in [-1.0, 1.0]:
        _box(self, "CanopyColumn", Vector3(0.34, 3.85, 0.34), Vector3(side * 2.35, 1.92, 7.85), walls, true)
    _box(self, "FrontPlinth", Vector3(14.0, 0.35, 0.48), Vector3(0, 0.18, 5.88), trim)

    # Public entrance door: existing reusable door component and interaction system.
    var door := Node3D.new()
    door.name = "PublicEntranceDoor"
    door.position = Vector3(-0.70, 0.0, 5.62)
    door.set_script(load("res://scripts/door_interactable.gd"))
    door.set("building_id", "police_station_prototype_unmapped")
    door.set("door_id", "public_entrance")
    door.set("access_state", "public_access")
    door.set("door_width", 1.40)
    door.set("door_height", 2.60)
    door.set("interaction_distance", 2.5)
    door.set("prompt_text", "ENTER POLICE STATION")
    add_child(door)

    # Front windows with dark frames and simple security bars.
    for side in [-1.0, 1.0]:
        var x: float = float(side) * 4.0
        _box(self, "FrontWindowGlass", Vector3(2.0, 1.25, 0.07), Vector3(x, 2.45, 5.62), glass)
        for bar_x in [-0.78, -0.26, 0.26, 0.78]:
            _box(self, "WindowSecurityBar", Vector3(0.045, 1.35, 0.10), Vector3(x + bar_x, 2.45, 5.54), dark)
        _box(self, "WindowSill", Vector3(2.2, 0.14, 0.42), Vector3(x, 1.78, 5.55), trim)

    # Signboard: generic, non-official text and no copied insignia.
    _box(self, "StationSignboard", Vector3(5.6, 0.92, 0.20), Vector3(0, 3.35, 5.55), dark)
    _label(self, "EnglishStationSign", "POLICE STATION", Vector3(0, 3.47, 5.42), 48, Color(0.94, 0.91, 0.78))
    _label(self, "UrduStationSign", "پولیس اسٹیشن", Vector3(0, 3.08, 5.42), 38, Color(0.94, 0.91, 0.78))

    # Public reception counter, waiting benches and information board.
    _box(self, "ReceptionCounterBase", Vector3(4.2, 1.05, 0.85), Vector3(0, 0.53, 1.65), wood, true)
    _box(self, "ReceptionCounterTop", Vector3(4.45, 0.12, 1.0), Vector3(0, 1.10, 1.62), trim)
    _box(self, "ReceptionDeskMonitor", Vector3(0.65, 0.48, 0.10), Vector3(-1.1, 1.40, 1.35), dark)
    _box(self, "PublicInformationBoard", Vector3(2.6, 1.35, 0.10), Vector3(4.9, 2.55, -5.58), trim)
    _label(self, "PublicInformationLabel", "PUBLIC INFORMATION", Vector3(4.9, 2.58, -5.48), 20, Color(0.95, 0.92, 0.82))
    for side in [-1.0, 1.0]:
        _box(self, "WaitingBenchSeat", Vector3(2.3, 0.16, 0.62), Vector3(side * 4.45, 0.58, 3.75), wood, true)
        for leg_x in [-0.9, 0.9]:
            _box(self, "WaitingBenchLeg", Vector3(0.12, 0.55, 0.12), Vector3(side * 4.45 + leg_x, 0.28, 3.75), dark, true)

    # Restricted back-office zone is visually present but not yet enterable.
    _box(self, "BackOfficePartitionLeft", Vector3(6.2, 3.2, 0.18), Vector3(-3.7, 1.6, -2.0), walls, true)
    _box(self, "BackOfficePartitionRight", Vector3(6.2, 3.2, 0.18), Vector3(3.7, 1.6, -2.0), walls, true)
    _box(self, "BackOfficePartitionHeader", Vector3(1.4, 0.65, 0.18), Vector3(0, 2.95, -2.0), walls, true)
    var staff_door := Node3D.new()
    staff_door.name = "RestrictedStaffDoor"
    staff_door.position = Vector3(-0.60, 0.0, -2.12)
    staff_door.set_script(load("res://scripts/door_interactable.gd"))
    staff_door.set("building_id", "police_station_prototype_unmapped")
    staff_door.set("door_id", "staff_area_door")
    staff_door.set("access_state", "staff_only")
    staff_door.set("is_locked", true)
    staff_door.set("door_width", 1.20)
    staff_door.set("door_height", 2.50)
    staff_door.set("interaction_distance", 2.0)
    add_child(staff_door)
    _box(self, "BackOfficeDesk", Vector3(2.8, 0.85, 0.85), Vector3(0, 0.43, -3.9), wood, true)
    _box(self, "BackOfficeDeskTop", Vector3(3.0, 0.12, 0.95), Vector3(0, 0.91, -3.9), trim)
    _label(self, "BackOfficeLabel", "STAFF AREA", Vector3(0, 2.65, -2.12), 22, Color(0.93, 0.89, 0.78))

    # Exterior step, modest service-side utility cabinet and wall-mounted lights.
    _box(self, "EntranceStep", Vector3(3.4, 0.18, 0.75), Vector3(0, 0.02, 6.55), floor_mat, true)
    for side in [-1.0, 1.0]:
        _box(self, "FacadeLight", Vector3(0.28, 0.36, 0.14), Vector3(side * 5.9, 3.35, 5.58), _mat(Color(0.88, 0.76, 0.48), 0.4))
    _box(self, "UtilityCabinet", Vector3(0.75, 1.2, 0.45), Vector3(6.0, 0.72, -4.6), dark, true)

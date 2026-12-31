extends Node3D
## RAVEN CITY — Honda CB500X dimensioned blockout.
## This is a scale/silhouette prototype, NOT a finished or verified production model.
## Coordinate convention: +Y up, bike faces -Z, axle centres 1.420 m apart.

const WHEELBASE := 1.420
const FRONT_AXLE_Z := -WHEELBASE * 0.5
const REAR_AXLE_Z := WHEELBASE * 0.5
const WHEEL_RADIUS := 0.335
const WHEEL_WIDTH := 0.125

@export var police_livery_preview := false

var frame_mat: StandardMaterial3D
var body_mat: StandardMaterial3D
var dark_mat: StandardMaterial3D
var rubber_mat: StandardMaterial3D
var metal_mat: StandardMaterial3D
var glass_mat: StandardMaterial3D
var police_mat: StandardMaterial3D

func _ready() -> void:
    _make_materials()
    _build_wheels()
    _build_frame_and_suspension()
    _build_bodywork()
    _build_controls_and_lights()
    _build_exhaust_and_details()
    _build_police_preview()
    print("RAVEN CITY: CB500X dimensioned blockout loaded; not a production mesh.")

func _make_materials() -> void:
    frame_mat = _mat(Color(0.075, 0.085, 0.09), 0.72, 0.15, 0.0)
    body_mat = _mat(Color(0.78, 0.045, 0.035), 0.32, 0.0, 0.0)
    dark_mat = _mat(Color(0.035, 0.042, 0.048), 0.78, 0.0, 0.0)
    rubber_mat = _mat(Color(0.018, 0.021, 0.023), 0.96, 0.0, 0.0)
    metal_mat = _mat(Color(0.48, 0.52, 0.55), 0.28, 0.7, 0.0)
    glass_mat = _mat(Color(0.16, 0.23, 0.27, 0.72), 0.16, 0.0, 0.0)
    police_mat = _mat(Color(0.88, 0.89, 0.84), 0.48, 0.0, 0.0)

func _mat(color: Color, rough: float, metallic_value: float, _unused: float) -> StandardMaterial3D:
    var m := StandardMaterial3D.new()
    m.albedo_color = color
    m.roughness = rough
    m.metallic = metallic_value
    return m

func _mesh(node_name: String, mesh_value: Mesh, material: Material, parent: Node3D = null) -> MeshInstance3D:
    if parent == null:
        parent = self
    var instance := MeshInstance3D.new()
    instance.name = node_name
    instance.mesh = mesh_value
    instance.material_override = material
    parent.add_child(instance)
    return instance

func _box(node_name: String, size: Vector3, at: Vector3, material: Material, parent: Node3D = self) -> MeshInstance3D:
    if parent == null:
        parent = self
    var mesh := BoxMesh.new()
    mesh.size = size
    var instance := _mesh(node_name, mesh, material, parent)
    instance.position = at
    return instance

func _sphere(node_name: String, radius: float, at: Vector3, scale_value: Vector3, material: Material, parent: Node3D = self) -> MeshInstance3D:
    if parent == null:
        parent = self
    var mesh := SphereMesh.new()
    mesh.radius = radius
    mesh.height = radius * 2.0
    var instance := _mesh(node_name, mesh, material, parent)
    instance.position = at
    instance.scale = scale_value
    return instance

func _cylinder(node_name: String, radius: float, height: float, at: Vector3, material: Material, parent: Node3D = self, rotate_for_axle: bool = false) -> MeshInstance3D:
    if parent == null:
        parent = self
    var mesh := CylinderMesh.new()
    mesh.top_radius = radius
    mesh.bottom_radius = radius
    mesh.height = height
    mesh.radial_segments = 20
    var instance := _mesh(node_name, mesh, material, parent)
    instance.position = at
    if rotate_for_axle:
        instance.rotation.z = PI * 0.5
    return instance

func _beam(node_name: String, a: Vector3, b: Vector3, radius: float, material: Material, parent: Node3D = self) -> MeshInstance3D:
    if parent == null:
        parent = self
    var direction := b - a
    var mesh := CylinderMesh.new()
    mesh.top_radius = radius
    mesh.bottom_radius = radius
    mesh.height = direction.length()
    mesh.radial_segments = 10
    var instance := _mesh(node_name, mesh, material, parent)
    instance.position = (a + b) * 0.5
    instance.quaternion = Quaternion(Vector3.UP, direction.normalized())
    return instance

func _build_wheels() -> void:
    _build_wheel("Front", FRONT_AXLE_Z)
    _build_wheel("Rear", REAR_AXLE_Z)

func _build_wheel(label: String, z_pos: float) -> void:
    var wheel := Node3D.new()
    wheel.name = label + "WheelAssembly"
    wheel.position = Vector3(0.0, WHEEL_RADIUS, z_pos)
    add_child(wheel)
    _cylinder(label + "Tyre", WHEEL_RADIUS, WHEEL_WIDTH, Vector3.ZERO, rubber_mat, wheel, true)
    _cylinder(label + "Rim", WHEEL_RADIUS * 0.67, WHEEL_WIDTH + 0.012, Vector3.ZERO, metal_mat, wheel, true)
    _cylinder(label + "Hub", 0.075, WHEEL_WIDTH + 0.045, Vector3.ZERO, dark_mat, wheel, true)
    _cylinder(label + "BrakeDisc", 0.145, 0.012, Vector3(0.0, 0.0, -WHEEL_WIDTH * 0.52), metal_mat, wheel, true)
    _cylinder(label + "BrakeDiscInner", 0.075, 0.016, Vector3(0.0, 0.0, -WHEEL_WIDTH * 0.55), dark_mat, wheel, true)
    for spoke_index in range(10):
        var angle := TAU * float(spoke_index) / 10.0
        var rim_point := Vector3(cos(angle) * 0.205, sin(angle) * 0.205, 0.0)
        _beam(label + "Spoke" + str(spoke_index), Vector3.ZERO, rim_point, 0.009, metal_mat, wheel)

func _build_frame_and_suspension() -> void:
    var front_axle := Vector3(0.0, WHEEL_RADIUS, FRONT_AXLE_Z)
    var rear_axle := Vector3(0.0, WHEEL_RADIUS, REAR_AXLE_Z)
    var steering_head := Vector3(0.0, 1.13, -0.43)
    var swing_pivot := Vector3(0.0, 0.78, 0.39)
    var engine_top := Vector3(0.0, 0.91, 0.03)
    _beam("MainFrameUpper", steering_head, swing_pivot, 0.045, frame_mat)
    _beam("MainFrameLower", Vector3(0.0, 0.72, -0.27), swing_pivot, 0.05, frame_mat)
    _beam("FrameDownTube", steering_head, Vector3(0.0, 0.69, 0.06), 0.04, frame_mat)
    _beam("FrameCradleLeft", Vector3(-0.19, 0.69, -0.05), Vector3(-0.19, 0.53, 0.30), 0.026, metal_mat)
    _beam("FrameCradleRight", Vector3(0.19, 0.69, -0.05), Vector3(0.19, 0.53, 0.30), 0.026, metal_mat)
    _beam("RearSwingarmLeft", Vector3(-0.16, 0.72, 0.37), Vector3(-0.16, WHEEL_RADIUS, REAR_AXLE_Z), 0.035, metal_mat)
    _beam("RearSwingarmRight", Vector3(0.16, 0.72, 0.37), Vector3(0.16, WHEEL_RADIUS, REAR_AXLE_Z), 0.035, metal_mat)
    _beam("RearShock", Vector3(0.0, 1.02, 0.32), Vector3(0.0, 0.61, 0.53), 0.045, dark_mat)
    _beam("FrontForkLeft", Vector3(-0.115, 1.16, -0.49), Vector3(-0.115, WHEEL_RADIUS, FRONT_AXLE_Z), 0.038, metal_mat)
    _beam("FrontForkRight", Vector3(0.115, 1.16, -0.49), Vector3(0.115, WHEEL_RADIUS, FRONT_AXLE_Z), 0.038, metal_mat)
    _beam("ForkLowerLeft", Vector3(-0.115, 0.77, -0.79), Vector3(-0.115, 0.43, -0.71), 0.055, dark_mat)
    _beam("ForkLowerRight", Vector3(0.115, 0.77, -0.79), Vector3(0.115, 0.43, -0.71), 0.055, dark_mat)
    _box("EngineBlock", Vector3(0.40, 0.43, 0.42), engine_top, metal_mat)
    _box("EngineLowerSump", Vector3(0.31, 0.13, 0.30), Vector3(0.0, 0.65, 0.08), dark_mat)
    _box("Radiator", Vector3(0.42, 0.36, 0.12), Vector3(0.0, 0.91, -0.25), dark_mat)

func _build_bodywork() -> void:
    _sphere("FuelTankCore", 0.40, Vector3(0.0, 1.32, -0.02), Vector3(0.82, 0.75, 1.16), body_mat)
    _box("LeftTankShroud", Vector3(0.10, 0.35, 0.43), Vector3(-0.31, 1.19, -0.16), body_mat)
    _box("RightTankShroud", Vector3(0.10, 0.35, 0.43), Vector3(0.31, 1.19, -0.16), body_mat)
    _box("FrontBeak", Vector3(0.35, 0.11, 0.47), Vector3(0.0, 1.28, -0.78), body_mat)
    _box("FrontFairing", Vector3(0.48, 0.42, 0.22), Vector3(0.0, 1.35, -0.57), dark_mat)
    _box("SeatRider", Vector3(0.43, 0.14, 0.52), Vector3(0.0, 1.19, 0.43), dark_mat)
    _box("SeatPillion", Vector3(0.39, 0.13, 0.34), Vector3(0.0, 1.25, 0.78), dark_mat)
    _box("RearSidePanelLeft", Vector3(0.09, 0.24, 0.46), Vector3(-0.24, 1.08, 0.77), body_mat)
    _box("RearSidePanelRight", Vector3(0.09, 0.24, 0.46), Vector3(0.24, 1.08, 0.77), body_mat)
    _box("RearMudguard", Vector3(0.34, 0.08, 0.60), Vector3(0.0, 0.82, 0.91), dark_mat)

func _build_controls_and_lights() -> void:
    _beam("Handlebar", Vector3(-0.40, 1.43, -0.49), Vector3(0.40, 1.43, -0.49), 0.022, metal_mat)
    _beam("LeftMirrorStem", Vector3(-0.27, 1.44, -0.49), Vector3(-0.43, 1.68, -0.43), 0.012, metal_mat)
    _beam("RightMirrorStem", Vector3(0.27, 1.44, -0.49), Vector3(0.43, 1.68, -0.43), 0.012, metal_mat)
    _sphere("LeftMirror", 0.07, Vector3(-0.43, 1.70, -0.43), Vector3(1.2, 0.55, 0.75), dark_mat)
    _sphere("RightMirror", 0.07, Vector3(0.43, 1.70, -0.43), Vector3(1.2, 0.55, 0.75), dark_mat)
    _box("Windshield", Vector3(0.36, 0.30, 0.035), Vector3(0.0, 1.62, -0.62), glass_mat)
    _box("Headlamp", Vector3(0.24, 0.15, 0.08), Vector3(0.0, 1.34, -0.70), metal_mat)
    _box("TailLamp", Vector3(0.18, 0.09, 0.06), Vector3(0.0, 1.22, 1.00), body_mat)
    _box("InstrumentCluster", Vector3(0.25, 0.12, 0.15), Vector3(0.0, 1.48, -0.43), dark_mat)

func _build_exhaust_and_details() -> void:
    _beam("ExhaustHeader", Vector3(0.20, 0.66, 0.00), Vector3(0.24, 0.46, 0.62), 0.035, metal_mat)
    _beam("ExhaustSilencer", Vector3(0.24, 0.46, 0.62), Vector3(0.28, 0.77, 1.00), 0.065, metal_mat)
    _box("ChainGuard", Vector3(0.08, 0.07, 0.63), Vector3(-0.19, 0.63, 0.55), dark_mat)
    _box("FootPegLeft", Vector3(0.16, 0.045, 0.08), Vector3(-0.30, 0.67, 0.26), metal_mat)
    _box("FootPegRight", Vector3(0.16, 0.045, 0.08), Vector3(0.30, 0.67, 0.26), metal_mat)

func _build_police_preview() -> void:
    if not police_livery_preview:
        return
    _box("PoliceSidePanelLeft", Vector3(0.015, 0.19, 0.30), Vector3(-0.365, 1.18, -0.16), police_mat)
    _box("PoliceSidePanelRight", Vector3(0.015, 0.19, 0.30), Vector3(0.365, 1.18, -0.16), police_mat)
    _box("PoliceRearBox", Vector3(0.42, 0.28, 0.34), Vector3(0.0, 1.25, 0.91), dark_mat)
    # No police crest, text or emergency light package is assigned without local photo evidence.

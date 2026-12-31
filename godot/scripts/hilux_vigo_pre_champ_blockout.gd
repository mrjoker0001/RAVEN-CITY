extends Node3D
## RAVEN CITY — Toyota Hilux Vigo pre-Champ (AN10/AN20/AN30) visual blockout.
## Independent pre-Champ fascia; never reuse the 2012 Champ front package.
## Proportions below are visual placeholders pending Pakistan-market trim/VIN
## dimensions. +Y up, forward -Z, 1 unit = 1 metre.

const VISUAL_LENGTH := 5.20
const VISUAL_WIDTH := 1.84
const VISUAL_HEIGHT := 1.82
const VISUAL_WHEELBASE := 3.085
const VISUAL_WHEEL_RADIUS := 0.385

@export_enum("Vigo pre-Champ Double Cab", "Vigo pre-Champ Single Cab") var body_style := 0
@export var police_preview := false

var body: StandardMaterial3D
var dark: StandardMaterial3D
var glass: StandardMaterial3D
var rubber: StandardMaterial3D
var chrome: StandardMaterial3D
var lamp: StandardMaterial3D

func _ready() -> void:
    _materials()
    _wheels()
    _chassis()
    _body_shell()
    _cab()
    _pre_champ_front()
    _rear_trim()
    if police_preview:
        _police_preview()
    print("RAVEN CITY: Vigo pre-Champ independent blockout loaded; all dimensions provisional.")

func _mat(c: Color, roughness: float, metallic_value: float = 0.0) -> StandardMaterial3D:
    var m := StandardMaterial3D.new()
    m.albedo_color = c
    m.roughness = roughness
    m.metallic = metallic_value
    return m

func _materials() -> void:
    body = _mat(Color(0.78, 0.79, 0.76), 0.4, 0.04)
    dark = _mat(Color(0.035, 0.04, 0.042), 0.8)
    glass = _mat(Color(0.06, 0.115, 0.14), 0.22)
    rubber = _mat(Color(0.018, 0.019, 0.02), 0.95)
    chrome = _mat(Color(0.58, 0.60, 0.61), 0.3, 0.68)
    lamp = _mat(Color(0.88, 0.86, 0.74), 0.24)

func _box(n: String, s: Vector3, p: Vector3, material: Material) -> void:
    var mesh := BoxMesh.new()
    mesh.size = s
    var node := MeshInstance3D.new()
    node.name = n
    node.mesh = mesh
    node.material_override = material
    node.position = p
    add_child(node)

func _cylinder(n: String, radius: float, depth: float, material: Material, parent: Node3D) -> void:
    var mesh := CylinderMesh.new()
    mesh.top_radius = radius
    mesh.bottom_radius = radius
    mesh.height = depth
    mesh.radial_segments = 24
    var node := MeshInstance3D.new()
    node.name = n
    node.mesh = mesh
    node.material_override = material
    node.rotation.z = PI * 0.5
    parent.add_child(node)

func _wheels() -> void:
    for axle in ["Front", "Rear"]:
        var z := -VISUAL_WHEELBASE * 0.5 if axle == "Front" else VISUAL_WHEELBASE * 0.5
        for side in [-1.0, 1.0]:
            var wheel := Node3D.new()
            wheel.name = axle + ("Left" if side < 0.0 else "Right") + "Wheel"
            wheel.position = Vector3(side * 0.73, VISUAL_WHEEL_RADIUS, z)
            add_child(wheel)
            _cylinder("Tyre", VISUAL_WHEEL_RADIUS, 0.23, rubber, wheel)
            _cylinder("SteelRim", VISUAL_WHEEL_RADIUS * 0.62, 0.245, chrome, wheel)
            _cylinder("Hub", 0.09, 0.26, dark, wheel)

func _chassis() -> void:
    _box("LadderFrame", Vector3(0.16, 0.17, 3.65), Vector3(0, 0.54, 0), dark)
    for z in [-1.05, 0.95, 1.35]:
        _box("FrameCrossMember", Vector3(1.35, 0.12, 0.13), Vector3(0, 0.55, z), chrome)

func _body_shell() -> void:
    var bed_len := 1.58 if body_style == 0 else 2.18
    var bed_center := 1.47 if body_style == 0 else 1.28
    _box("VigoLowerBody", Vector3(VISUAL_WIDTH, 0.38, 4.24), Vector3(0, 0.84, 0.05), body)
    _box("PreChampBonnet", Vector3(1.70, 0.17, 1.03), Vector3(0, 1.15, -1.72), body)
    _box("CargoBedFloor", Vector3(1.40, 0.08, bed_len), Vector3(0, 1.04, bed_center), dark)
    for side in [-1.0, 1.0]:
        _box("BedSideWall", Vector3(0.11, 0.33, bed_len), Vector3(side * 0.73, 1.21, bed_center), body)
        _box("WheelArchFender", Vector3(0.14, 0.26, 0.78), Vector3(side * 0.79, 1.01, 1.50), body)
    _box("BedFrontWall", Vector3(1.40, 0.31, 0.10), Vector3(0, 1.19, bed_center - bed_len * 0.5), body)
    _box("Tailgate", Vector3(1.42, 0.33, 0.10), Vector3(0, 1.19, bed_center + bed_len * 0.5), body)

func _cab() -> void:
    var cab_len := 1.58 if body_style == 0 else 1.46
    var cab_z := -0.38 if body_style == 0 else -0.47
    _box("VigoCabShell", Vector3(1.63, 0.78, cab_len), Vector3(0, 1.33, cab_z), body)
    _box("CabRoof", Vector3(1.62, 0.09, cab_len - 0.06), Vector3(0, 1.755, cab_z), body)
    _box("Windshield", Vector3(1.44, 0.43, 0.035), Vector3(0, 1.47, cab_z - cab_len * 0.5 - 0.02), glass)
    _box("RearGlass", Vector3(1.29, 0.33, 0.035), Vector3(0, 1.41, cab_z + cab_len * 0.5), glass)
    for side in [-1.0, 1.0]:
        _box("FrontSideGlass", Vector3(0.035, 0.38, 0.72), Vector3(side * 0.825, 1.43, cab_z - 0.14), glass)
        if body_style == 0:
            _box("RearSideGlass", Vector3(0.035, 0.36, 0.47), Vector3(side * 0.825, 1.42, cab_z + 0.48), glass)
        _box("SideStep", Vector3(0.14, 0.08, 1.18), Vector3(side * 0.86, 0.65, cab_z), dark)
        _box("DoorMirror", Vector3(0.13, 0.10, 0.17), Vector3(side * 0.90, 1.53, -1.02), dark)

func _pre_champ_front() -> void:
    # Earlier Vigo fascia: broad grille/headlamp layout distinct from Champ's
    # revised three-bar fascia and body panels. Geometry remains schematic.
    _box("PreChampGrille", Vector3(0.82, 0.25, 0.055), Vector3(0, 1.11, -2.28), dark)
    for y in [1.04, 1.11, 1.18]:
        _box("HorizontalGrilleBar", Vector3(0.78, 0.025, 0.025), Vector3(0, y, -2.32), chrome)
    for side in [-1.0, 1.0]:
        _box("PreChampHeadlampHousing", Vector3(0.40, 0.25, 0.09), Vector3(side * 0.67, 1.18, -2.27), chrome)
        _box("PreChampHeadlampLens", Vector3(0.32, 0.17, 0.04), Vector3(side * 0.67, 1.18, -2.32), lamp)
        _box("AmberIndicator", Vector3(0.12, 0.11, 0.04), Vector3(side * 0.53, 1.04, -2.32), lamp)
    _box("FrontBumper", Vector3(1.82, 0.18, 0.20), Vector3(0, 0.66, -2.54), chrome)
    _box("LowerIntake", Vector3(0.76, 0.10, 0.035), Vector3(0, 0.78, -2.47), dark)

func _rear_trim() -> void:
    _box("RearBumper", Vector3(1.78, 0.16, 0.18), Vector3(0, 0.66, 2.54), chrome)
    for side in [-1.0, 1.0]:
        _box("RearLamp", Vector3(0.12, 0.40, 0.07), Vector3(side * 0.78, 1.16, 2.29), lamp)
    _box("DashboardProxy", Vector3(1.24, 0.12, 0.24), Vector3(0, 1.13, -0.72), dark)
    _box("FrontSeatProxy", Vector3(1.28, 0.18, 0.44), Vector3(0, 0.94, -0.12), dark)

func _police_preview() -> void:
    var blue := _mat(Color(0.025, 0.12, 0.42), 0.45)
    var beacon := _mat(Color(0.015, 0.08, 0.82), 0.24)
    beacon.emission_enabled = true
    beacon.emission = Color(0.01, 0.05, 0.5)
    _box("PoliceBeaconPlaceholder", Vector3(0.48, 0.06, 0.12), Vector3(0, 1.82, -0.38), beacon)
    for side in [-1.0, 1.0]:
        _box("PoliceDoorStripePlaceholder", Vector3(0.02, 0.10, 0.68), Vector3(side * 0.83, 0.96, -0.24), blue)

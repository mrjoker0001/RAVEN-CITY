extends Node3D
## RAVEN CITY — Pakistan-market Suzuki Mehran SB308 (1988-2019) dimension blockout.
## Fleet evidence: Punjab Police transport inventory (30 June 2024) lists four Mehran cars.
## VX/VXR are selectable trim cues; year-specific grille/bumpers still require photo validation.
## +Y up, forward -Z, origin at ground-plane centre between axles, 1 unit = 1 metre.
## Original schematic geometry only; not a final production mesh.

@export_enum("VXR Euro II", "VX Euro II") var trim_variant := 0
@export var police_equipment_preview := false

const LENGTH := 3.300
const WIDTH := 1.405
const HEIGHT := 1.410
const WHEELBASE := 2.175
const FRONT_TREAD := 1.215
const REAR_TREAD := 1.200
const WHEEL_RADIUS := 0.245

var paint: StandardMaterial3D
var black: StandardMaterial3D
var glass: StandardMaterial3D
var rubber: StandardMaterial3D
var steel: StandardMaterial3D
var chrome: StandardMaterial3D
var headlamp: StandardMaterial3D
var tail_lamp: StandardMaterial3D
var beacon_red: StandardMaterial3D
var beacon_blue: StandardMaterial3D

func _ready() -> void:
    _make_materials()
    _build_chassis()
    _build_wheels()
    _build_body()
    _build_glazing()
    _build_front_and_rear()
    _build_cabin()
    if police_equipment_preview:
        _build_optional_police_preview()
    print("RAVEN CITY: Pakistan Mehran SB308 blockout loaded; local police trim/livery not confirmed.")

func _mat(c: Color, rough: float, metal: float = 0.0, emission: Color = Color.BLACK) -> StandardMaterial3D:
    var m := StandardMaterial3D.new()
    m.albedo_color = c
    m.roughness = rough
    m.metallic = metal
    if emission != Color.BLACK:
        m.emission_enabled = true
        m.emission = emission
    return m

func _make_materials() -> void:
    paint = _mat(Color(0.78, 0.79, 0.77), 0.4, 0.04)
    black = _mat(Color(0.025, 0.03, 0.032), 0.82)
    glass = _mat(Color(0.035, 0.075, 0.09), 0.2)
    rubber = _mat(Color(0.012, 0.014, 0.016), 0.96)
    steel = _mat(Color(0.55, 0.57, 0.59), 0.32, 0.6)
    chrome = _mat(Color(0.72, 0.73, 0.74), 0.22, 0.8)
    headlamp = _mat(Color(0.92, 0.89, 0.75), 0.22)
    tail_lamp = _mat(Color(0.48, 0.025, 0.02), 0.24)
    beacon_red = _mat(Color(0.55, 0.01, 0.005), 0.2, 0.0, Color(0.42, 0.003, 0.0))
    beacon_blue = _mat(Color(0.01, 0.035, 0.55), 0.2, 0.0, Color(0.004, 0.015, 0.42))

func _box(n: String, s: Vector3, p: Vector3, mat: Material) -> void:
    var mesh := BoxMesh.new()
    mesh.size = s
    var node := MeshInstance3D.new()
    node.name = n
    node.mesh = mesh
    node.material_override = mat
    node.position = p
    add_child(node)

func _cylinder(n: String, radius: float, depth: float, mat: Material, parent: Node3D) -> void:
    var mesh := CylinderMesh.new()
    mesh.top_radius = radius
    mesh.bottom_radius = radius
    mesh.height = depth
    mesh.radial_segments = 28
    var node := MeshInstance3D.new()
    node.name = n
    node.mesh = mesh
    node.material_override = mat
    node.rotation.z = PI * 0.5
    parent.add_child(node)

func _build_chassis() -> void:
    _box("FloorPan", Vector3(1.08, 0.13, 1.95), Vector3(0, 0.36, 0), black)
    _box("FrontCrossmember", Vector3(1.12, 0.09, 0.16), Vector3(0, 0.30, -WHEELBASE * 0.5), steel)
    _box("RearAxleProxy", Vector3(1.08, 0.09, 0.15), Vector3(0, 0.30, WHEELBASE * 0.5), steel)

func _build_wheels() -> void:
    for axle in ["Front", "Rear"]:
        var z := -WHEELBASE * 0.5 if axle == "Front" else WHEELBASE * 0.5
        var track := FRONT_TREAD if axle == "Front" else REAR_TREAD
        for side in [-1.0, 1.0]:
            var root := Node3D.new()
            root.name = axle + ("Left" if side < 0.0 else "Right") + "Wheel"
            root.position = Vector3(side * track * 0.5, WHEEL_RADIUS, z)
            add_child(root)
            _cylinder("145_70_R12_Tyre_Proxy", WHEEL_RADIUS, 0.13, rubber, root)
            _cylinder("12in_Steel_Rim", 0.165, 0.14, steel, root)
            if trim_variant == 0:
                _cylinder("VXR_Wheel_Cap", 0.145, 0.145, chrome, root)
            _cylinder("Hub", 0.045, 0.15, black, root)

func _build_body() -> void:
    _box("Lower_Hatchback_Body", Vector3(1.34, 0.43, 2.92), Vector3(0, 0.69, 0.02), paint)
    _box("Front_Hood", Vector3(1.28, 0.13, 0.63), Vector3(0, 0.98, -1.10), paint)
    _box("Rear_Hatch", Vector3(1.28, 0.39, 0.20), Vector3(0, 0.91, 1.36), paint)
    _box("Roof", Vector3(1.18, 0.09, 1.60), Vector3(0, 1.27, 0.10), paint)
    _box("Front_Bumper", Vector3(1.39, 0.15, 0.14), Vector3(0, 0.49, -1.64), paint if trim_variant == 0 else black)
    _box("Rear_Bumper", Vector3(1.38, 0.15, 0.14), Vector3(0, 0.49, 1.59), paint if trim_variant == 0 else black)
    for side in [-1.0, 1.0]:
        _box("Wheel_Arch_Outline_Front", Vector3(0.055, 0.22, 0.62), Vector3(side * 0.68, 0.62, -1.08), black)
        _box("Wheel_Arch_Outline_Rear", Vector3(0.055, 0.22, 0.62), Vector3(side * 0.68, 0.62, 1.10), black)
        _box("Side_Moulding", Vector3(0.045, 0.09, 1.75), Vector3(side * 0.69, 0.64, 0.02), black if trim_variant == 0 else paint)

func _build_glazing() -> void:
    _box("Front_Windscreen", Vector3(1.14, 0.37, 0.035), Vector3(0, 1.12, -0.77), glass)
    _box("Rear_Glass", Vector3(1.12, 0.34, 0.035), Vector3(0, 1.11, 1.15), glass)
    for side in [-1.0, 1.0]:
        _box("Front_Side_Window", Vector3(0.035, 0.34, 0.57), Vector3(side * 0.68, 1.12, -0.38), glass)
        _box("Rear_Side_Window", Vector3(0.035, 0.33, 0.56), Vector3(side * 0.68, 1.11, 0.48), glass)
        _box("Quarter_Window", Vector3(0.035, 0.30, 0.25), Vector3(side * 0.68, 1.10, 0.88), glass)
        _box("Door_Handle", Vector3(0.025, 0.035, 0.11), Vector3(side * 0.70, 0.83, -0.33), chrome)
        _box("Mirror", Vector3(0.12, 0.09, 0.13), Vector3(side * 0.74, 1.12, -0.76), black)
    _box("B_Pillar_Left", Vector3(0.045, 0.40, 0.06), Vector3(-0.70, 1.12, 0.05), black)
    _box("B_Pillar_Right", Vector3(0.045, 0.40, 0.06), Vector3(0.70, 1.12, 0.05), black)

func _build_front_and_rear() -> void:
    _box("Front_Grille", Vector3(0.50, 0.14, 0.035), Vector3(0, 0.91, -1.66), black)
    if trim_variant == 0:
        _box("VXR_Grille_Chrome_Accent", Vector3(0.52, 0.035, 0.025), Vector3(0, 0.94, -1.69), chrome)
    for side in [-1.0, 1.0]:
        _box("Rectangular_Headlamp", Vector3(0.25, 0.15, 0.06), Vector3(side * 0.49, 0.95, -1.66), headlamp)
        _box("Rear_Tail_Lamp", Vector3(0.12, 0.34, 0.06), Vector3(side * 0.60, 0.92, 1.49), tail_lamp)
        _box("Front_Indicator", Vector3(0.12, 0.055, 0.04), Vector3(side * 0.49, 0.83, -1.68), headlamp)
    _box("Rear_Number_Plate", Vector3(0.30, 0.09, 0.025), Vector3(0, 0.73, 1.68), black)

func _build_cabin() -> void:
    _box("Dashboard", Vector3(1.10, 0.12, 0.22), Vector3(0, 0.91, -0.67), black)
    for row in range(2):
        var z := -0.40 + float(row) * 0.83
        _box("Seat_Row_%d_Base" % row, Vector3(1.0, 0.14, 0.35), Vector3(0, 0.69, z), black)
        _box("Seat_Row_%d_Back" % row, Vector3(1.0, 0.30, 0.10), Vector3(0, 0.87, z + 0.14), black)

func _build_optional_police_preview() -> void:
    _box("Roof_Lightbar_Base", Vector3(0.54, 0.035, 0.11), Vector3(0, HEIGHT + 0.01, 0.03), black)
    _box("Red_Emergency_Module", Vector3(0.20, 0.07, 0.09), Vector3(-0.15, HEIGHT + 0.065, 0.03), beacon_red)
    _box("Blue_Emergency_Module", Vector3(0.20, 0.07, 0.09), Vector3(0.15, HEIGHT + 0.065, 0.03), beacon_blue)
    _box("Front_Speaker_Proxy", Vector3(0.16, 0.07, 0.07), Vector3(0, 0.35, -1.66), black)

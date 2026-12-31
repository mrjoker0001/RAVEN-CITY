extends Node3D
## RAVEN CITY — Toyota Hilux N140 (1997–2005) independent visual blockout.
## Not a Vigo or Revo reskin. Pakistan-used/import generation reference.
## Catalogue dimensions are generation-level only; body/trim-specific envelope
## needs OEM/VIN/photo cross-check before production scale or physics use.
## +Y up, forward -Z, 1 Godot unit = 1 metre.

const REF_LENGTH := 4.730
const REF_WIDTH := 1.690
const REF_HEIGHT := 1.795
const VISUAL_WHEELBASE := 2.85 # provisional: not sourced as exact N140 Pakistan variant
const VISUAL_WHEEL_RADIUS := 0.36

@export_enum("N140 Single Cab", "N140 Double Cab") var body_style := 1
@export var police_preview := false

var paint: StandardMaterial3D
var dark: StandardMaterial3D
var glass: StandardMaterial3D
var rubber: StandardMaterial3D
var metal: StandardMaterial3D
var lamp: StandardMaterial3D

func _ready() -> void:
    _materials()
    _wheels()
    _frame()
    _body()
    _cab()
    _front_fascia()
    _rear_details()
    if police_preview:
        _police_preview()
    print("RAVEN CITY: N140 1997–2005 blockout loaded; wheelbase and body envelope remain provisional.")

func _mat(c: Color, rough: float, metallic_value: float = 0.0) -> StandardMaterial3D:
    var m := StandardMaterial3D.new()
    m.albedo_color = c
    m.roughness = rough
    m.metallic = metallic_value
    return m

func _materials() -> void:
    paint = _mat(Color(0.80, 0.81, 0.78), 0.48, 0.02)
    dark = _mat(Color(0.035, 0.04, 0.042), 0.82)
    glass = _mat(Color(0.075, 0.12, 0.14), 0.24)
    rubber = _mat(Color(0.016, 0.018, 0.019), 0.95)
    metal = _mat(Color(0.55, 0.57, 0.58), 0.32, 0.66)
    lamp = _mat(Color(0.88, 0.86, 0.75), 0.24)

func _box(n: String, s: Vector3, p: Vector3, material: Material) -> void:
    var mesh := BoxMesh.new()
    mesh.size = s
    var node := MeshInstance3D.new()
    node.name = n
    node.mesh = mesh
    node.material_override = material
    node.position = p
    add_child(node)

func _beam(n: String, a: Vector3, b: Vector3, radius: float, material: Material) -> void:
    var d := b - a
    var mesh := CylinderMesh.new()
    mesh.top_radius = radius
    mesh.bottom_radius = radius
    mesh.height = d.length()
    mesh.radial_segments = 8
    var node := MeshInstance3D.new()
    node.name = n
    node.mesh = mesh
    node.material_override = material
    node.position = (a + b) * 0.5
    node.quaternion = Quaternion(Vector3.UP, d.normalized())
    add_child(node)

func _cylinder(n: String, radius: float, depth: float, material: Material, parent: Node3D) -> void:
    var mesh := CylinderMesh.new()
    mesh.top_radius = radius
    mesh.bottom_radius = radius
    mesh.height = depth
    mesh.radial_segments = 20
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
            wheel.position = Vector3(side * 0.69, VISUAL_WHEEL_RADIUS, z)
            add_child(wheel)
            _cylinder("Tyre", VISUAL_WHEEL_RADIUS, 0.22, rubber, wheel)
            _cylinder("SteelRim", VISUAL_WHEEL_RADIUS * 0.64, 0.235, metal, wheel)
            _cylinder("Hub", 0.085, 0.25, dark, wheel)

func _frame() -> void:
    _box("LadderFrame", Vector3(0.15, 0.16, 3.25), Vector3(0, 0.49, 0), dark)
    for z in [-0.92, 0.80, 1.15]:
        _box("FrameCrossmember", Vector3(1.28, 0.11, 0.12), Vector3(0, 0.50, z), metal)

func _body() -> void:
    var bed_length := 1.42 if body_style == 1 else 1.95
    var bed_center := 1.24 if body_style == 1 else 1.18
    _box("N140LowerBody", Vector3(REF_WIDTH, 0.34, 3.95), Vector3(0, 0.78, 0.04), paint)
    _box("FlatBonnet", Vector3(1.58, 0.16, 0.88), Vector3(0, 1.06, -1.57), paint)
    _box("OpenBedFloor", Vector3(1.34, 0.07, bed_length), Vector3(0, 0.98, bed_center), dark)
    for side in [-1.0, 1.0]:
        _box("BedSide", Vector3(0.10, 0.30, bed_length), Vector3(side * 0.70, 1.15, bed_center), paint)
        _box("SquaredWheelArch", Vector3(0.13, 0.24, 0.76), Vector3(side * 0.75, 0.96, 1.40), paint)
    _box("BedFront", Vector3(1.32, 0.29, 0.09), Vector3(0, 1.14, bed_center - bed_length * 0.5), paint)
    _box("Tailgate", Vector3(1.34, 0.30, 0.09), Vector3(0, 1.14, bed_center + bed_length * 0.5), paint)
    _box("FrontBumper", Vector3(1.72, 0.16, 0.17), Vector3(0, 0.61, -2.30), metal)
    _box("RearBumper", Vector3(1.68, 0.15, 0.16), Vector3(0, 0.62, 2.30), metal)

func _cab() -> void:
    var cab_length := 1.48 if body_style == 1 else 1.38
    var cab_z := -0.34 if body_style == 1 else -0.44
    _box("BoxyCabShell", Vector3(1.54, 0.72, cab_length), Vector3(0, 1.25, cab_z), paint)
    _box("FlatCabRoof", Vector3(1.55, 0.09, cab_length), Vector3(0, 1.655, cab_z), paint)
    _box("Windshield", Vector3(1.36, 0.40, 0.035), Vector3(0, 1.37, cab_z - cab_length * 0.5 - 0.02), glass)
    _box("RearCabWindow", Vector3(1.20, 0.29, 0.035), Vector3(0, 1.34, cab_z + cab_length * 0.5), glass)
    for side in [-1.0, 1.0]:
        _box("FrontDoorWindow", Vector3(0.035, 0.34, 0.68), Vector3(side * 0.78, 1.34, cab_z - 0.12), glass)
        if body_style == 1:
            _box("RearDoorWindow", Vector3(0.035, 0.32, 0.42), Vector3(side * 0.78, 1.33, cab_z + 0.40), glass)
        _box("SquareMirror", Vector3(0.12, 0.12, 0.15), Vector3(side * 0.84, 1.45, -1.02), dark)
        _box("DoorHandle", Vector3(0.025, 0.04, 0.11), Vector3(side * 0.79, 1.20, cab_z), metal)

func _front_fascia() -> void:
    # N140 cues: swept trapezoid lamp blocks and simple trapezoid/chrome grille.
    _box("TrapezoidGrilleProxy", Vector3(0.70, 0.25, 0.045), Vector3(0, 1.02, -2.10), dark)
    _box("ChromeGrilleBar", Vector3(0.76, 0.045, 0.035), Vector3(0, 1.07, -2.13), metal)
    for side in [-1.0, 1.0]:
        _box("SweptHeadlampHousing", Vector3(0.34, 0.21, 0.075), Vector3(side * 0.60, 1.07, -2.09), metal)
        _box("HeadlampLens", Vector3(0.28, 0.15, 0.035), Vector3(side * 0.60, 1.07, -2.14), lamp)
        _box("FrontIndicator", Vector3(0.22, 0.07, 0.035), Vector3(side * 0.60, 0.94, -2.13), lamp)
        _box("VerticalRearLamp", Vector3(0.11, 0.38, 0.07), Vector3(side * 0.73, 1.08, 2.17), lamp)

func _rear_details() -> void:
    _box("FrontPlate", Vector3(0.32, 0.09, 0.025), Vector3(0, 0.68, -2.40), lamp)
    _box("RearPlate", Vector3(0.32, 0.09, 0.025), Vector3(0, 0.73, 2.40), lamp)
    _box("DashboardProxy", Vector3(1.25, 0.12, 0.24), Vector3(0, 1.13, -0.72), dark)
    _box("SeatBenchProxy", Vector3(1.28, 0.18, 0.45), Vector3(0, 0.92, -0.15), dark)

func _police_preview() -> void:
    var blue := _mat(Color(0.02, 0.12, 0.42), 0.42)
    var beacon := _mat(Color(0.015, 0.10, 0.82), 0.25)
    beacon.emission_enabled = true
    beacon.emission = Color(0.01, 0.06, 0.5)
    _box("PoliceBeaconPlaceholder", Vector3(0.50, 0.06, 0.12), Vector3(0, 1.75, -0.34), beacon)
    for side in [-1.0, 1.0]:
        _box("PoliceDoorStripePlaceholder", Vector3(0.02, 0.10, 0.68), Vector3(side * 0.79, 0.96, -0.25), blue)

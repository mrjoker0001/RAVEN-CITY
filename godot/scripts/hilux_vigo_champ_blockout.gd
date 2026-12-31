extends Node3D
## RAVEN CITY — Toyota Hilux Vigo Champ visual blockout.
## Independent AN10/AN20/AN30 generation shell; NOT a Revo derivative.
## All dimensions/track/wheel size below are visual-envelope placeholders pending
## exact Pakistan trim/year brochure or VIN-matched reference reconciliation.
## +Y up, forward -Z, 1 unit = 1 metre.

const ENV_LENGTH := 5.25
const ENV_WIDTH := 1.835
const ENV_HEIGHT := 1.86
const VISUAL_WHEELBASE := 3.085
const VISUAL_WHEEL_RADIUS := 0.385

@export_enum("Vigo Champ Double Cab", "Vigo Champ Single Cab") var body_style := 0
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
    _champ_front()
    _rear_and_trim()
    if police_preview:
        _police_module()
    print("RAVEN CITY: Vigo Champ independent generation blockout loaded; dimensions provisional.")

func _mat(c: Color, roughness: float, metallic_value: float = 0.0) -> StandardMaterial3D:
    var m := StandardMaterial3D.new()
    m.albedo_color = c
    m.roughness = roughness
    m.metallic = metallic_value
    return m

func _materials() -> void:
    body = _mat(Color(0.78, 0.79, 0.76), 0.38, 0.06)
    dark = _mat(Color(0.035, 0.04, 0.042), 0.78)
    glass = _mat(Color(0.065, 0.12, 0.15), 0.2)
    rubber = _mat(Color(0.018, 0.019, 0.02), 0.94)
    chrome = _mat(Color(0.58, 0.60, 0.61), 0.28, 0.72)
    lamp = _mat(Color(0.88, 0.86, 0.73), 0.22)

func _box(n: String, s: Vector3, p: Vector3, material: Material) -> void:
    var mesh := BoxMesh.new()
    mesh.size = s
    var node := MeshInstance3D.new()
    node.name = n
    node.mesh = mesh
    node.material_override = material
    node.position = p
    add_child(node)

func _beam(n: String, a: Vector3, b: Vector3, r: float, material: Material) -> void:
    var d := b - a
    var mesh := CylinderMesh.new()
    mesh.top_radius = r
    mesh.bottom_radius = r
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
            _cylinder("SteelRim", VISUAL_WHEEL_RADIUS * 0.63, 0.245, chrome, wheel)
            _cylinder("Hub", 0.095, 0.26, dark, wheel)

func _chassis() -> void:
    _box("LadderFrame", Vector3(0.16, 0.17, 3.65), Vector3(0, 0.54, 0), dark)
    for z in [-1.05, 0.95, 1.35]:
        _box("FrameCrossMember", Vector3(1.35, 0.12, 0.13), Vector3(0, 0.55, z), chrome)

func _body_shell() -> void:
    var bed_len := 1.55 if body_style == 0 else 2.15
    var bed_center := 1.48 if body_style == 0 else 1.28
    _box("VigoLowerBody", Vector3(ENV_WIDTH, 0.38, 4.25), Vector3(0, 0.84, 0.05), body)
    _box("VigoChampBonnet", Vector3(1.72, 0.18, 1.05), Vector3(0, 1.16, -1.72), body)
    _box("CargoBedFloor", Vector3(1.40, 0.08, bed_len), Vector3(0, 1.04, bed_center), dark)
    for side in [-1.0, 1.0]:
        _box("BedSideWall", Vector3(0.11, 0.34, bed_len), Vector3(side * 0.73, 1.22, bed_center), body)
        _box("WheelArchFender", Vector3(0.14, 0.27, 0.78), Vector3(side * 0.79, 1.02, 1.50), body)
    _box("BedFrontWall", Vector3(1.40, 0.32, 0.10), Vector3(0, 1.20, bed_center - bed_len * 0.5), body)
    _box("Tailgate", Vector3(1.42, 0.34, 0.10), Vector3(0, 1.20, bed_center + bed_len * 0.5), body)

func _cab() -> void:
    var cab_len := 1.58 if body_style == 0 else 1.48
    var cab_z := -0.38 if body_style == 0 else -0.48
    _box("VigoCabShell", Vector3(1.64, 0.79, cab_len), Vector3(0, 1.34, cab_z), body)
    _box("ChampRoof", Vector3(1.62, 0.09, cab_len - 0.06), Vector3(0, 1.775, cab_z), body)
    _box("Windshield", Vector3(1.45, 0.44, 0.035), Vector3(0, 1.48, cab_z - cab_len * 0.5 - 0.02), glass)
    _box("RearGlass", Vector3(1.30, 0.34, 0.035), Vector3(0, 1.42, cab_z + cab_len * 0.5), glass)
    for side in [-1.0, 1.0]:
        _box("FrontSideGlass", Vector3(0.035, 0.39, 0.74), Vector3(side * 0.83, 1.44, cab_z - 0.15), glass)
        if body_style == 0:
            _box("RearSideGlass", Vector3(0.035, 0.37, 0.48), Vector3(side * 0.83, 1.43, cab_z + 0.48), glass)
        _box("SideStep", Vector3(0.14, 0.08, 1.20), Vector3(side * 0.86, 0.65, cab_z), dark)

func _champ_front() -> void:
    # Champ-era fascia is kept separate from pre-Champ and Revo geometry.
    _box("ChampGrilleChromeSurround", Vector3(0.92, 0.34, 0.06), Vector3(0, 1.12, -2.28), chrome)
    _box("ChampGrilleDarkInsert", Vector3(0.78, 0.23, 0.035), Vector3(0, 1.12, -2.32), dark)
    for side in [-1.0, 1.0]:
        _box("ChampHeadlampOuter", Vector3(0.38, 0.24, 0.09), Vector3(side * 0.65, 1.19, -2.27), chrome)
        _box("ChampHeadlampLens", Vector3(0.31, 0.16, 0.04), Vector3(side * 0.65, 1.19, -2.32), lamp)
        _box("FrontFogLamp", Vector3(0.14, 0.09, 0.04), Vector3(side * 0.66, 0.78, -2.43), lamp)
    _box("ChampFrontBumper", Vector3(1.82, 0.19, 0.20), Vector3(0, 0.66, -2.55), chrome)
    _box("ChampLowerAirIntake", Vector3(0.76, 0.10, 0.035), Vector3(0, 0.78, -2.47), dark)

func _rear_and_trim() -> void:
    _box("RearBumper", Vector3(1.78, 0.16, 0.18), Vector3(0, 0.66, 2.55), chrome)
    for side in [-1.0, 1.0]:
        _box("VerticalRearLamp", Vector3(0.12, 0.42, 0.07), Vector3(side * 0.78, 1.17, 2.29), lamp)
        _box("DoorMirror", Vector3(0.13, 0.09, 0.18), Vector3(side * 0.90, 1.57, -1.05), dark)
        _box("DoorHandle", Vector3(0.025, 0.045, 0.12), Vector3(side * 0.84, 1.30, -0.28), chrome)
    _box("FrontPlate", Vector3(0.35, 0.10, 0.025), Vector3(0, 0.73, -2.66), lamp)
    _box("RearPlate", Vector3(0.35, 0.10, 0.025), Vector3(0, 0.77, 2.65), lamp)

func _police_module() -> void:
    var blue := _mat(Color(0.025, 0.13, 0.48), 0.4)
    var beacon := _mat(Color(0.02, 0.10, 0.85), 0.24)
    beacon.emission_enabled = true
    beacon.emission = Color(0.01, 0.06, 0.55)
    _box("PoliceRoofBeaconPlaceholder", Vector3(0.55, 0.07, 0.14), Vector3(0, 1.88, -0.35), beacon)
    for side in [-1.0, 1.0]:
        _box("PoliceBlueDoorStripe", Vector3(0.02, 0.12, 0.72), Vector3(side * 0.84, 1.02, -0.32), blue)

extends Node3D
## RAVEN CITY — Pakistan-market Toyota Corolla Altis E170 (2014-era) patrol sedan blockout.
## Base dimensions from Pakistan-market Corolla brochure. NHMP appearance module is
## informed by 2014 Motorway Police induction reporting; it is NOT a Punjab District
## Police livery. This is a primitive visual blockout, not a final vehicle.
## +Y up, forward -Z, 1 unit = 1 metre.

const BODY_LENGTH := 4.620
const BODY_WIDTH := 1.775
const BODY_HEIGHT := 1.475
const WHEELBASE := 2.700
const WHEEL_RADIUS := 0.315

@export var motorway_police_preview := true
@export var generic_police_preview := false

var body: StandardMaterial3D
var dark: StandardMaterial3D
var glass: StandardMaterial3D
var rubber: StandardMaterial3D
var alloy: StandardMaterial3D
var lamp: StandardMaterial3D
var red_lamp: StandardMaterial3D
var navy: StandardMaterial3D
var reflective: StandardMaterial3D
var beacon_red: StandardMaterial3D
var beacon_blue: StandardMaterial3D

func _ready() -> void:
    _materials()
    _wheels()
    _chassis()
    _body_shell()
    _greenhouse()
    _front_fascia()
    _rear_fascia()
    _interior()
    if motorway_police_preview:
        _motorway_police_package()
    elif generic_police_preview:
        _generic_police_package()
    print("RAVEN CITY: Corolla Altis E170 2014-era blockout loaded; verify exact fleet year/trim before final asset.")

func _mat(c: Color, roughness: float, metallic_value: float = 0.0, emission_color: Color = Color.BLACK) -> StandardMaterial3D:
    var m := StandardMaterial3D.new()
    m.albedo_color = c
    m.roughness = roughness
    m.metallic = metallic_value
    if emission_color != Color.BLACK:
        m.emission_enabled = true
        m.emission = emission_color
    return m

func _materials() -> void:
    body = _mat(Color(0.84, 0.85, 0.82), 0.36, 0.05)
    dark = _mat(Color(0.025, 0.03, 0.035), 0.82)
    glass = _mat(Color(0.045, 0.09, 0.12), 0.2)
    rubber = _mat(Color(0.015, 0.017, 0.018), 0.96)
    alloy = _mat(Color(0.62, 0.64, 0.66), 0.29, 0.72)
    lamp = _mat(Color(0.92, 0.88, 0.72), 0.22)
    red_lamp = _mat(Color(0.55, 0.025, 0.018), 0.24)
    navy = _mat(Color(0.025, 0.065, 0.19), 0.38, 0.03)
    reflective = _mat(Color(0.82, 0.88, 0.90), 0.26, 0.05)
    beacon_red = _mat(Color(0.55, 0.015, 0.01), 0.22, 0.0, Color(0.45, 0.005, 0.0))
    beacon_blue = _mat(Color(0.015, 0.05, 0.55), 0.22, 0.0, Color(0.005, 0.025, 0.45))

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
    mesh.radial_segments = 28
    var node := MeshInstance3D.new()
    node.name = n
    node.mesh = mesh
    node.material_override = material
    node.rotation.z = PI * 0.5
    parent.add_child(node)

func _wheels() -> void:
    for axle in ["Front", "Rear"]:
        var z := -WHEELBASE * 0.5 if axle == "Front" else WHEELBASE * 0.5
        for side in [-1.0, 1.0]:
            var wheel := Node3D.new()
            wheel.name = axle + ("Left" if side < 0.0 else "Right") + "Wheel"
            wheel.position = Vector3(side * 0.76, WHEEL_RADIUS, z)
            add_child(wheel)
            _cylinder("Tyre", WHEEL_RADIUS, 0.19, rubber, wheel)
            _cylinder("AlloyRim", WHEEL_RADIUS * 0.64, 0.205, alloy, wheel)
            _cylinder("Hub", 0.075, 0.22, dark, wheel)

func _chassis() -> void:
    _box("Underbody", Vector3(1.38, 0.16, 3.55), Vector3(0, 0.42, 0), dark)
    _box("FrontAxleProxy", Vector3(1.30, 0.09, 0.12), Vector3(0, 0.36, -WHEELBASE * 0.5), alloy)
    _box("RearAxleProxy", Vector3(1.30, 0.09, 0.12), Vector3(0, 0.36, WHEELBASE * 0.5), alloy)

func _body_shell() -> void:
    _box("LowerUnibody", Vector3(BODY_WIDTH, 0.34, 4.12), Vector3(0, 0.68, 0.02), body)
    _box("Hood", Vector3(1.70, 0.12, 0.91), Vector3(0, 0.94, -1.46), body)
    _box("FrontBumper", Vector3(1.80, 0.17, 0.18), Vector3(0, 0.49, -2.12), body)
    _box("RearBumper", Vector3(1.78, 0.16, 0.17), Vector3(0, 0.50, 2.10), body)
    _box("TrunkLid", Vector3(1.50, 0.12, 0.62), Vector3(0, 0.94, 1.64), body)
    _box("FrontGrille", Vector3(0.70, 0.22, 0.055), Vector3(0, 0.86, -2.08), dark)

func _greenhouse() -> void:
    _box("CabinCore", Vector3(1.53, 0.66, 2.16), Vector3(0, 1.15, 0.02), body)
    _box("Roof", Vector3(1.49, 0.09, 1.48), Vector3(0, 1.49, 0.02), body)
    _box("Windshield", Vector3(1.40, 0.42, 0.035), Vector3(0, 1.22, -1.08), glass)
    _box("RearWindow", Vector3(1.38, 0.36, 0.035), Vector3(0, 1.21, 1.12), glass)
    for side in [-1.0, 1.0]:
        _box("FrontDoorGlass", Vector3(0.035, 0.38, 0.73), Vector3(side * 0.78, 1.22, -0.48), glass)
        _box("RearDoorGlass", Vector3(0.035, 0.35, 0.65), Vector3(side * 0.78, 1.20, 0.38), glass)
        _box("SideMirror", Vector3(0.13, 0.10, 0.18), Vector3(side * 0.87, 1.25, -0.93), dark)
        _box("DoorHandleFront", Vector3(0.025, 0.035, 0.12), Vector3(side * 0.79, 0.91, -0.35), alloy)
        _box("DoorHandleRear", Vector3(0.025, 0.035, 0.12), Vector3(side * 0.79, 0.91, 0.55), alloy)
        _box("SideSkirt", Vector3(0.08, 0.10, 1.55), Vector3(side * 0.83, 0.49, 0.02), dark)

func _front_fascia() -> void:
    for side in [-1.0, 1.0]:
        _box("HeadlampHousing", Vector3(0.39, 0.22, 0.08), Vector3(side * 0.62, 0.91, -2.08), alloy)
        _box("HeadlampLens", Vector3(0.32, 0.15, 0.035), Vector3(side * 0.62, 0.91, -2.13), lamp)
        _box("FogLamp", Vector3(0.14, 0.09, 0.035), Vector3(side * 0.67, 0.57, -2.20), lamp)
        _box("FrontIndicator", Vector3(0.13, 0.07, 0.035), Vector3(side * 0.81, 0.79, -2.12), lamp)

func _rear_fascia() -> void:
    for side in [-1.0, 1.0]:
        _box("TailLampHousing", Vector3(0.18, 0.42, 0.08), Vector3(side * 0.78, 0.90, 2.08), red_lamp)
        _box("ReverseLamp", Vector3(0.11, 0.10, 0.035), Vector3(side * 0.78, 0.83, 2.13), lamp)
    _box("RearPlate", Vector3(0.34, 0.10, 0.03), Vector3(0, 0.68, 2.20), dark)

func _interior() -> void:
    _box("Dashboard", Vector3(1.28, 0.14, 0.25), Vector3(0, 0.99, -0.83), dark)
    _box("FrontSeatBase", Vector3(1.22, 0.18, 0.48), Vector3(0, 0.77, -0.35), dark)
    _box("RearSeatBase", Vector3(1.22, 0.18, 0.46), Vector3(0, 0.77, 0.66), dark)

func _motorway_police_package() -> void:
    # Visual interpretation of documented 2014 NHMP induction: navy body panels,
    # reflective markings, roof lightbar and siren/speaker placeholders.
    _box("NHMP_Navy_Hood", Vector3(1.70, 0.018, 0.91), Vector3(0, 1.005, -1.46), navy)
    _box("NHMP_Navy_LeftFrontDoor", Vector3(0.018, 0.35, 0.82), Vector3(-0.79, 0.70, -0.43), navy)
    _box("NHMP_Navy_RightFrontDoor", Vector3(0.018, 0.35, 0.82), Vector3(0.79, 0.70, -0.43), navy)
    _box("NHMP_Navy_Trunk", Vector3(1.50, 0.018, 0.62), Vector3(0, 1.005, 1.64), navy)
    for side in [-1.0, 1.0]:
        _box("ReflectiveSideStripe", Vector3(0.025, 0.075, 1.55), Vector3(side * 0.805, 0.73, 0.02), reflective)
    _box("ReflectiveRearMarking", Vector3(1.12, 0.06, 0.025), Vector3(0, 0.78, 2.20), reflective)
    _box("NHMP_LightbarBase", Vector3(0.72, 0.045, 0.16), Vector3(0, 1.56, 0.02), dark)
    _box("LightbarRed", Vector3(0.31, 0.09, 0.14), Vector3(-0.19, 1.63, 0.02), beacon_red)
    _box("LightbarBlue", Vector3(0.31, 0.09, 0.14), Vector3(0.19, 1.63, 0.02), beacon_blue)
    _box("SirenSpeaker", Vector3(0.22, 0.10, 0.12), Vector3(0, 0.40, -2.12), dark)
    _box("NHMP_DoorTextPlaceholder", Vector3(0.015, 0.12, 0.42), Vector3(-0.815, 0.83, -0.43), reflective)

func _generic_police_package() -> void:
    var blue := _mat(Color(0.02, 0.12, 0.42), 0.42)
    _box("GenericPoliceLightbarBase", Vector3(0.68, 0.04, 0.14), Vector3(0, 1.56, 0.02), dark)
    _box("GenericPoliceBlueBeacon", Vector3(0.25, 0.09, 0.12), Vector3(0, 1.62, 0.02), beacon_blue)
    for side in [-1.0, 1.0]:
        _box("GenericPoliceDoorStripe", Vector3(0.02, 0.09, 0.72), Vector3(side * 0.80, 0.74, -0.25), blue)

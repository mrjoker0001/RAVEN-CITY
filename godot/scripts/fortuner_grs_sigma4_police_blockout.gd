extends Node3D
## RAVEN CITY — Pakistan-market Toyota Fortuner 2nd-gen facelift police-fleet blockout.
## Punjab Police procurement records Fortuner GR-S 2.8 diesel and Sigma4 2.8 diesel.
## Exact Gujranwala vehicle trim, year, livery and equipment are not established.
## +Y up, forward -Z, 1 unit = 1 metre. Original schematic geometry only.

const LENGTH := 4.795
const WIDTH := 1.855
const HEIGHT := 1.835
const WHEELBASE := 2.745
const WHEEL_RADIUS := 0.387
const FRONT_TRACK := 1.545
const REAR_TRACK := 1.555

@export_enum("GR-S 2.8 Diesel", "Sigma4 2.8 Diesel") var trim := 0
@export var police_equipment_preview := false

var body: StandardMaterial3D
var dark: StandardMaterial3D
var glass: StandardMaterial3D
var rubber: StandardMaterial3D
var alloy: StandardMaterial3D
var chrome: StandardMaterial3D
var headlamp: StandardMaterial3D
var tail_lamp: StandardMaterial3D
var grille: StandardMaterial3D
var beacon_red: StandardMaterial3D
var beacon_blue: StandardMaterial3D

func _ready() -> void:
    _materials()
    _wheels()
    _chassis()
    _lower_body()
    _greenhouse()
    _front_fascia()
    _rear_fascia()
    _interior()
    if police_equipment_preview:
        _police_equipment()
    print("RAVEN CITY: Fortuner GR-S/Sigma4 blockout loaded; police trim/livery assignment remains unverified.")

func _mat(c: Color, rough: float, metallic_value: float = 0.0, emission_color: Color = Color.BLACK) -> StandardMaterial3D:
    var m := StandardMaterial3D.new()
    m.albedo_color = c
    m.roughness = rough
    m.metallic = metallic_value
    if emission_color != Color.BLACK:
        m.emission_enabled = true
        m.emission = emission_color
    return m

func _materials() -> void:
    body = _mat(Color(0.78, 0.79, 0.77), 0.38, 0.04)
    dark = _mat(Color(0.025, 0.03, 0.035), 0.82)
    glass = _mat(Color(0.045, 0.085, 0.11), 0.2)
    rubber = _mat(Color(0.014, 0.016, 0.018), 0.96)
    alloy = _mat(Color(0.60, 0.62, 0.64), 0.27, 0.72)
    chrome = _mat(Color(0.68, 0.69, 0.70), 0.25, 0.78)
    headlamp = _mat(Color(0.91, 0.89, 0.79), 0.22)
    tail_lamp = _mat(Color(0.48, 0.025, 0.02), 0.25)
    grille = _mat(Color(0.035, 0.04, 0.045), 0.52, 0.28)
    beacon_red = _mat(Color(0.55, 0.015, 0.01), 0.2, 0.0, Color(0.42, 0.004, 0.0))
    beacon_blue = _mat(Color(0.01, 0.045, 0.58), 0.2, 0.0, Color(0.005, 0.02, 0.48))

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
    mesh.radial_segments = 32
    var node := MeshInstance3D.new()
    node.name = n
    node.mesh = mesh
    node.material_override = material
    node.rotation.z = PI * 0.5
    parent.add_child(node)

func _wheels() -> void:
    for axle in ["Front", "Rear"]:
        var z := -WHEELBASE * 0.5 if axle == "Front" else WHEELBASE * 0.5
        var track := FRONT_TRACK if axle == "Front" else REAR_TRACK
        for side in [-1.0, 1.0]:
            var wheel := Node3D.new()
            wheel.name = axle + ("Left" if side < 0.0 else "Right") + "Wheel"
            wheel.position = Vector3(side * track * 0.5, WHEEL_RADIUS, z)
            add_child(wheel)
            _cylinder("265_60R18_Tyre_Proxy", WHEEL_RADIUS, 0.245, rubber, wheel)
            _cylinder("18in_Alloy_Rim_Proxy", 0.285, 0.26, alloy, wheel)
            _cylinder("Hub", 0.085, 0.275, dark, wheel)

func _chassis() -> void:
    _box("LadderFrameProxy", Vector3(1.25, 0.19, 3.65), Vector3(0, 0.48, 0), dark)
    _box("FrontAxleProxy", Vector3(1.42, 0.11, 0.14), Vector3(0, 0.40, -WHEELBASE * 0.5), alloy)
    _box("RearAxleProxy", Vector3(1.42, 0.11, 0.14), Vector3(0, 0.40, WHEELBASE * 0.5), alloy)

func _lower_body() -> void:
    _box("SUV_LowerBody", Vector3(WIDTH, 0.54, 4.48), Vector3(0, 0.83, 0.02), body)
    _box("Hood", Vector3(1.72, 0.15, 1.05), Vector3(0, 1.15, -1.55), body)
    _box("FrontBumper", Vector3(1.92, 0.22, 0.24), Vector3(0, 0.63, -2.40), body)
    _box("RearBumper", Vector3(1.90, 0.20, 0.22), Vector3(0, 0.63, 2.28), body)
    _box("RearTailgate", Vector3(1.60, 0.64, 0.12), Vector3(0, 1.03, 2.18), body)
    _box("RoofRailsLeft", Vector3(0.07, 0.08, 2.60), Vector3(-0.68, 1.76, 0.15), dark)
    _box("RoofRailsRight", Vector3(0.07, 0.08, 2.60), Vector3(0.68, 1.76, 0.15), dark)
    for side in [-1.0, 1.0]:
        _box("WheelArchCladdingFront", Vector3(0.11, 0.28, 0.88), Vector3(side * 0.91, 0.91, -1.37), dark)
        _box("WheelArchCladdingRear", Vector3(0.11, 0.28, 0.88), Vector3(side * 0.91, 0.91, 1.38), dark)
        _box("RunningBoard", Vector3(0.16, 0.09, 1.55), Vector3(side * 0.91, 0.57, 0.05), dark)

func _greenhouse() -> void:
    _box("CabinCore", Vector3(1.63, 0.82, 2.75), Vector3(0, 1.39, 0.05), body)
    _box("Roof", Vector3(1.62, 0.10, 2.42), Vector3(0, 1.80, 0.12), body)
    _box("Windshield", Vector3(1.47, 0.49, 0.04), Vector3(0, 1.48, -1.31), glass)
    _box("RearWindow", Vector3(1.43, 0.43, 0.04), Vector3(0, 1.44, 1.43), glass)
    for side in [-1.0, 1.0]:
        _box("FrontDoorGlass", Vector3(0.04, 0.43, 0.76), Vector3(side * 0.83, 1.48, -0.78), glass)
        _box("RearDoorGlass", Vector3(0.04, 0.42, 0.68), Vector3(side * 0.83, 1.47, 0.10), glass)
        _box("QuarterGlass", Vector3(0.04, 0.40, 0.40), Vector3(side * 0.83, 1.46, 0.69), glass)
        _box("SideMirror", Vector3(0.15, 0.12, 0.18), Vector3(side * 0.94, 1.50, -1.12), dark)
        _box("DoorHandleFront", Vector3(0.025, 0.04, 0.13), Vector3(side * 0.85, 1.06, -0.62), chrome)
        _box("DoorHandleRear", Vector3(0.025, 0.04, 0.13), Vector3(side * 0.85, 1.06, 0.32), chrome)

func _front_fascia() -> void:
    if trim == 0:
        _box("GRS_UpperGrille", Vector3(1.05, 0.30, 0.06), Vector3(0, 1.15, -2.42), grille)
        _box("GRS_Grille_Accent", Vector3(0.96, 0.055, 0.035), Vector3(0, 1.18, -2.46), chrome)
        _box("GRS_LowerIntake", Vector3(0.94, 0.15, 0.05), Vector3(0, 0.78, -2.49), dark)
    else:
        _box("Sigma4_UpperGrille", Vector3(0.94, 0.28, 0.06), Vector3(0, 1.15, -2.42), chrome)
        _box("Sigma4_GrilleMesh", Vector3(0.78, 0.19, 0.035), Vector3(0, 1.15, -2.46), grille)
        _box("Sigma4_LowerIntake", Vector3(0.88, 0.14, 0.05), Vector3(0, 0.78, -2.49), dark)
    for side in [-1.0, 1.0]:
        _box("HeadlampHousing", Vector3(0.40, 0.24, 0.09), Vector3(side * 0.70, 1.18, -2.41), chrome)
        _box("HeadlampLens", Vector3(0.33, 0.17, 0.04), Vector3(side * 0.70, 1.18, -2.46), headlamp)
        _box("FogLamp", Vector3(0.15, 0.10, 0.04), Vector3(side * 0.70, 0.78, -2.50), headlamp)

func _rear_fascia() -> void:
    for side in [-1.0, 1.0]:
        _box("VerticalTailLamp", Vector3(0.15, 0.56, 0.08), Vector3(side * 0.83, 1.18, 2.26), tail_lamp)
        _box("ReverseLens", Vector3(0.10, 0.12, 0.035), Vector3(side * 0.83, 1.08, 2.31), headlamp)
    _box("RearPlate", Vector3(0.36, 0.11, 0.035), Vector3(0, 0.88, 2.36), dark)

func _interior() -> void:
    _box("Dashboard", Vector3(1.40, 0.16, 0.28), Vector3(0, 1.12, -1.02), dark)
    for row in range(3):
        var z := -0.72 + float(row) * 0.90
        _box("SeatRow%d_Base" % row, Vector3(1.34, 0.19, 0.48), Vector3(0, 0.84, z), dark)
        _box("SeatRow%d_Back" % row, Vector3(1.34, 0.48, 0.13), Vector3(0, 1.10, z + 0.18), dark)

func _police_equipment() -> void:
    _box("RoofLightbarBase", Vector3(0.82, 0.045, 0.16), Vector3(0, 1.87, 0.04), dark)
    _box("RedEmergencyModule", Vector3(0.32, 0.09, 0.14), Vector3(-0.22, 1.94, 0.04), beacon_red)
    _box("BlueEmergencyModule", Vector3(0.32, 0.09, 0.14), Vector3(0.22, 1.94, 0.04), beacon_blue)
    _box("FrontSirenSpeakerProxy", Vector3(0.28, 0.12, 0.14), Vector3(0, 0.50, -2.36), dark)

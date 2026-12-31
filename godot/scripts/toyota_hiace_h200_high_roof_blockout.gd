extends Node3D
## RAVEN CITY — Toyota Hiace H200 KDH222R high-roof 3.0 reference blockout.
## Pakistan-market high-roof envelope based on Toyota distributor brochure.
## Provincial Punjab Police purchase plan records 3.0L Japan-made Hiace high-roof vans
## for Dolphin Lahore and one Hiace high-roof van/ambulance for SPU; exact batch
## chassis/year and Gujranwala allocation are not identified by that procurement table.
## 1 unit = 1 metre; +Y up; forward -Z; origin at ground-plane centre.

@export_enum("Plain high-roof van", "Ambulance conversion preview", "Police support preview") var configuration := 0
@export var show_interior_placeholders := true

const LENGTH := 5.380
const WIDTH := 1.880
const HEIGHT := 2.285
const WHEELBASE := 3.110
const FRONT_TRACK := 1.655
const REAR_TRACK := 1.650
const WHEEL_RADIUS := 0.365

var body: StandardMaterial3D
var dark: StandardMaterial3D
var glass: StandardMaterial3D
var rubber: StandardMaterial3D
var steel: StandardMaterial3D
var chrome: StandardMaterial3D
var lamp: StandardMaterial3D
var red: StandardMaterial3D
var blue: StandardMaterial3D
var amber: StandardMaterial3D

func _ready() -> void:
    _materials()
    _chassis()
    _wheels()
    _body_shell()
    _windows()
    _front_rear()
    _doors_and_details()
    if show_interior_placeholders:
        _interior()
    if configuration == 1:
        _ambulance_fitout()
    elif configuration == 2:
        _police_fitout()
    print("RAVEN CITY: Hiace H200 high-roof reference blockout loaded; police local allocation not confirmed.")

func _material(c: Color, rough: float = 0.55, metal: float = 0.0, emission: Color = Color.BLACK) -> StandardMaterial3D:
    var m := StandardMaterial3D.new()
    m.albedo_color = c
    m.roughness = rough
    m.metallic = metal
    if emission != Color.BLACK:
        m.emission_enabled = true
        m.emission = emission
    return m

func _materials() -> void:
    body = _material(Color(0.88, 0.89, 0.87), 0.38, 0.03)
    dark = _material(Color(0.035, 0.04, 0.045), 0.8)
    glass = _material(Color(0.025, 0.065, 0.085), 0.18)
    rubber = _material(Color(0.012, 0.014, 0.016), 0.96)
    steel = _material(Color(0.48, 0.50, 0.52), 0.4, 0.55)
    chrome = _material(Color(0.72, 0.74, 0.75), 0.22, 0.8)
    lamp = _material(Color(0.88, 0.84, 0.68), 0.2)
    red = _material(Color(0.62, 0.015, 0.01), 0.22, 0.0, Color(0.35, 0.005, 0.002))
    blue = _material(Color(0.015, 0.045, 0.62), 0.22, 0.0, Color(0.005, 0.025, 0.4))
    amber = _material(Color(0.85, 0.28, 0.005), 0.24, 0.0, Color(0.4, 0.08, 0.0))

func _box(n: String, size: Vector3, pos: Vector3, mat: Material, parent: Node3D = null) -> void:
    var target: Node3D = self if parent == null else parent
    var mesh := BoxMesh.new()
    mesh.size = size
    var node := MeshInstance3D.new()
    node.name = n
    node.mesh = mesh
    node.material_override = mat
    node.position = pos
    target.add_child(node)

func _wheel(n: String, radius: float, depth: float, mat: Material, parent: Node3D) -> void:
    var mesh := CylinderMesh.new()
    mesh.top_radius = radius
    mesh.bottom_radius = radius
    mesh.height = depth
    mesh.radial_segments = 32
    var node := MeshInstance3D.new()
    node.name = n
    node.mesh = mesh
    node.material_override = mat
    node.rotation.z = PI * 0.5
    parent.add_child(node)

func _chassis() -> void:
    _box("Main_Ladder_Chassis_Proxy", Vector3(0.16, 0.18, 3.35), Vector3(0, 0.48, 0), steel)
    _box("Cabin_Floor", Vector3(1.62, 0.12, 4.10), Vector3(0, 0.70, 0.05), dark)
    _box("Front_Crossmember", Vector3(1.65, 0.10, 0.18), Vector3(0, 0.43, -WHEELBASE * 0.5), steel)
    _box("Rear_Axle_Proxy", Vector3(1.70, 0.12, 0.18), Vector3(0, 0.43, WHEELBASE * 0.5), steel)

func _wheels() -> void:
    for axle in ["Front", "Rear"]:
        var z := -WHEELBASE * 0.5 if axle == "Front" else WHEELBASE * 0.5
        var track := FRONT_TRACK if axle == "Front" else REAR_TRACK
        for side in [-1.0, 1.0]:
            var root := Node3D.new()
            root.name = axle + ("Left" if side < 0.0 else "Right") + "_Wheel"
            root.position = Vector3(side * track * 0.5, WHEEL_RADIUS, z)
            add_child(root)
            _wheel("195R15C_Tyre_Proxy", WHEEL_RADIUS, 0.19, rubber, root)
            _wheel("Steel_Rim_Proxy", 0.235, 0.20, steel, root)
            _wheel("Hub_Cap", 0.075, 0.205, chrome, root)

func _body_shell() -> void:
    _box("Lower_Van_Body", Vector3(1.82, 1.02, 4.85), Vector3(0, 1.02, 0.12), body)
    _box("High_Roof_Cabin", Vector3(1.78, 0.74, 3.55), Vector3(0, 1.90, 0.42), body)
    _box("Front_Cab_Upper", Vector3(1.78, 0.62, 0.86), Vector3(0, 1.79, -1.70), body)
    _box("Roof_Crown", Vector3(1.78, 0.08, 3.55), Vector3(0, 2.27, 0.42), body)
    _box("Front_Bumper", Vector3(1.91, 0.19, 0.16), Vector3(0, 0.57, -2.49), dark)
    _box("Rear_Bumper", Vector3(1.90, 0.18, 0.16), Vector3(0, 0.56, 2.55), dark)
    _box("Front_Valance", Vector3(1.82, 0.28, 0.12), Vector3(0, 0.76, -2.43), body)
    _box("Rear_Valance", Vector3(1.82, 0.28, 0.12), Vector3(0, 0.75, 2.47), body)

func _windows() -> void:
    _box("Wide_Front_Windscreen", Vector3(1.54, 0.55, 0.035), Vector3(0, 1.78, -2.16), glass)
    _box("Front_Left_Side_Glass", Vector3(0.035, 0.48, 0.67), Vector3(-0.91, 1.77, -1.62), glass)
    _box("Front_Right_Side_Glass", Vector3(0.035, 0.48, 0.67), Vector3(0.91, 1.77, -1.62), glass)
    for i in range(3):
        var z := -0.82 + float(i) * 1.05
        for side in [-1.0, 1.0]:
            _box("Passenger_Window_%d" % i, Vector3(0.035, 0.50, 0.82), Vector3(side * 0.916, 1.78, z), glass)
    _box("Rear_Window_Left", Vector3(0.68, 0.62, 0.035), Vector3(-0.43, 1.73, 2.56), glass)
    _box("Rear_Window_Right", Vector3(0.68, 0.62, 0.035), Vector3(0.43, 1.73, 2.56), glass)

func _front_rear() -> void:
    _box("Front_Grille", Vector3(0.78, 0.25, 0.045), Vector3(0, 1.10, -2.48), dark)
    _box("Grille_Chrome_Bar", Vector3(0.78, 0.035, 0.025), Vector3(0, 1.13, -2.51), chrome)
    for side in [-1.0, 1.0]:
        _box("Headlamp", Vector3(0.30, 0.20, 0.06), Vector3(side * 0.68, 1.13, -2.48), lamp)
        _box("Front_Indicator", Vector3(0.15, 0.08, 0.05), Vector3(side * 0.79, 0.91, -2.48), amber)
        _box("Rear_Tail_Lamp", Vector3(0.16, 0.58, 0.06), Vector3(side * 0.78, 1.23, 2.57), red)
        _box("Mirror_Arm", Vector3(0.07, 0.08, 0.27), Vector3(side * 0.98, 1.68, -1.91), dark)
        _box("Side_Mirror", Vector3(0.18, 0.25, 0.12), Vector3(side * 1.02, 1.68, -1.82), dark)
    _box("Front_Number_Plate", Vector3(0.38, 0.11, 0.025), Vector3(0, 0.78, -2.51), dark)

func _doors_and_details() -> void:
    for side in [-1.0, 1.0]:
        _box("Sliding_Door_Seam", Vector3(0.018, 0.96, 1.30), Vector3(side * 0.923, 1.04, 0.38), dark)
        _box("Sliding_Door_Handle", Vector3(0.035, 0.045, 0.20), Vector3(side * 0.94, 1.22, 0.77), chrome)
        _box("Front_Door_Handle", Vector3(0.035, 0.045, 0.18), Vector3(side * 0.94, 1.23, -1.05), chrome)
        _box("Rear_Wheel_Arch_Proxy", Vector3(0.045, 0.48, 0.76), Vector3(side * 0.925, 0.70, 1.55), dark)
    _box("Rear_Double_Door_Seam", Vector3(0.018, 1.15, 0.035), Vector3(0, 1.05, 2.58), dark)
    _box("Side_Step_Left", Vector3(0.10, 0.09, 1.65), Vector3(-0.94, 0.46, -0.30), steel)
    _box("Side_Step_Right", Vector3(0.10, 0.09, 1.65), Vector3(0.94, 0.46, -0.30), steel)

func _interior() -> void:
    _box("Dashboard_Proxy", Vector3(1.48, 0.16, 0.38), Vector3(0, 1.27, -1.70), dark)
    _box("Driver_Seat_Base", Vector3(0.48, 0.18, 0.48), Vector3(-0.43, 0.99, -1.52), dark)
    _box("Passenger_Seat_Base", Vector3(0.48, 0.18, 0.48), Vector3(0.43, 0.99, -1.52), dark)
    for row in range(3):
        _box("Passenger_Bench_%d" % row, Vector3(1.46, 0.16, 0.40), Vector3(0, 0.99, -0.20 + float(row) * 0.92), dark)

func _ambulance_fitout() -> void:
    var stripe := _material(Color(0.72, 0.025, 0.02), 0.45)
    _box("Ambulance_Left_Red_Belt", Vector3(0.035, 0.20, 3.70), Vector3(-0.934, 1.05, 0.35), stripe)
    _box("Ambulance_Right_Red_Belt", Vector3(0.035, 0.20, 3.70), Vector3(0.934, 1.05, 0.35), stripe)
    _box("Ambulance_Roof_Lightbar", Vector3(0.62, 0.12, 0.18), Vector3(0, HEIGHT + 0.06, -0.25), blue)
    _box("Rear_Medical_Compartment_Proxy", Vector3(1.20, 0.70, 1.05), Vector3(0, 1.08, 1.35), dark)
    _box("Medical_Cross_Panel", Vector3(0.34, 0.34, 0.035), Vector3(0, 1.40, 2.61), red)

func _police_fitout() -> void:
    var navy := _material(Color(0.015, 0.06, 0.20), 0.4)
    _box("Police_Left_Side_Stripe", Vector3(0.035, 0.18, 3.80), Vector3(-0.934, 1.02, 0.25), navy)
    _box("Police_Right_Side_Stripe", Vector3(0.035, 0.18, 3.80), Vector3(0.934, 1.02, 0.25), navy)
    _box("Police_Roof_Lightbar_Base", Vector3(0.70, 0.07, 0.16), Vector3(0, HEIGHT + 0.04, -0.22), dark)
    _box("Police_Red_Lamp", Vector3(0.24, 0.12, 0.15), Vector3(-0.20, HEIGHT + 0.12, -0.22), red)
    _box("Police_Blue_Lamp", Vector3(0.24, 0.12, 0.15), Vector3(0.20, HEIGHT + 0.12, -0.22), blue)
    _box("Radio_Antenna", Vector3(0.025, 0.55, 0.025), Vector3(0.68, HEIGHT + 0.31, 0.72), dark)

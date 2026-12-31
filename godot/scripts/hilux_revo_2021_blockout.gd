extends Node3D
## RAVEN CITY — Toyota Hilux Revo 2021-refresh dimensioned blockout.
## Temporary scale/silhouette study, NOT a finished or playable vehicle.
## 2022 Indus brochure baseline: 5325 L x 1855 W (wide body) x 1815 H,
## wheelbase 3085 mm. Exact tyre size/ride height are not inferred here.
## +Y up; vehicle forward is -Z; 1 Godot unit = 1 metre.

const LENGTH := 5.325
const WIDTH := 1.855
const HEIGHT := 1.815
const WHEELBASE := 3.085
const AXLE_Z := WHEELBASE * 0.5
const WHEEL_RADIUS := 0.39 # visual placeholder, not an OEM tyre specification

@export_enum("Revo G/V wide body", "Hilux E standard body") var body_variant := 0
@export var police_preview := false

var paint: StandardMaterial3D
var dark: StandardMaterial3D
var glass: StandardMaterial3D
var rubber: StandardMaterial3D
var metal: StandardMaterial3D
var lamp: StandardMaterial3D
var trim: StandardMaterial3D

func _ready() -> void:
    _make_materials()
    _build_wheels()
    _build_chassis()
    _build_body()
    _build_cabin_glass()
    _build_front_and_rear()
    _build_details()
    if police_preview:
        _build_police_preview()
    print("RAVEN CITY: Revo 2021-refresh dimensioned blockout loaded; not a production vehicle.")

func _make_materials() -> void:
    paint = _mat(Color(0.72, 0.075, 0.035), 0.34, 0.08)
    dark = _mat(Color(0.035, 0.043, 0.048), 0.76, 0.0)
    glass = _mat(Color(0.075, 0.13, 0.16), 0.2, 0.0)
    rubber = _mat(Color(0.018, 0.02, 0.021), 0.94, 0.0)
    metal = _mat(Color(0.48, 0.51, 0.53), 0.32, 0.68)
    lamp = _mat(Color(0.82, 0.88, 0.86), 0.22, 0.0)
    trim = _mat(Color(0.12, 0.13, 0.13), 0.62, 0.08)

func _mat(color: Color, rough: float, metallic_value: float) -> StandardMaterial3D:
    var m := StandardMaterial3D.new()
    m.albedo_color = color
    m.roughness = rough
    m.metallic = metallic_value
    return m

func _add_mesh(node_name: String, mesh_value: Mesh, material: Material, parent: Node3D = null) -> MeshInstance3D:
    if parent == null:
        parent = self
    var instance := MeshInstance3D.new()
    instance.name = node_name
    instance.mesh = mesh_value
    instance.material_override = material
    parent.add_child(instance)
    return instance

func _box(node_name: String, size: Vector3, at: Vector3, material: Material, parent: Node3D = null) -> MeshInstance3D:
    var mesh := BoxMesh.new()
    mesh.size = size
    var instance := _add_mesh(node_name, mesh, material, parent)
    instance.position = at
    return instance

func _beam(node_name: String, a: Vector3, b: Vector3, radius: float, material: Material) -> void:
    var direction := b - a
    var mesh := CylinderMesh.new()
    mesh.top_radius = radius
    mesh.bottom_radius = radius
    mesh.height = direction.length()
    mesh.radial_segments = 10
    var instance := _add_mesh(node_name, mesh, material)
    instance.position = (a + b) * 0.5
    instance.quaternion = Quaternion(Vector3.UP, direction.normalized())

func _build_wheels() -> void:
    var half_track := 0.76 if body_variant == 0 else 0.72
    for axle_name in ["Front", "Rear"]:
        var z := -AXLE_Z if axle_name == "Front" else AXLE_Z
        for side in [-1.0, 1.0]:
            var wheel := Node3D.new()
            wheel.name = axle_name + ("Left" if side < 0.0 else "Right") + "Wheel"
            wheel.position = Vector3(side * half_track, WHEEL_RADIUS, z)
            add_child(wheel)
            _wheel_cylinder("Tyre", WHEEL_RADIUS, 0.24, rubber, wheel)
            _wheel_cylinder("Rim", WHEEL_RADIUS * 0.66, 0.255, metal, wheel)
            _wheel_cylinder("Hub", 0.10, 0.29, dark, wheel)
            for spoke in range(8):
                var angle := TAU * float(spoke) / 8.0
                var point := Vector3(cos(angle) * 0.19, sin(angle) * 0.19, 0.0)
                var spoke_mesh := CylinderMesh.new()
                spoke_mesh.top_radius = 0.012
                spoke_mesh.bottom_radius = 0.012
                spoke_mesh.height = point.length()
                var spoke_instance := _add_mesh("RimSpoke" + str(spoke), spoke_mesh, dark, wheel)
                spoke_instance.position = point * 0.5
                spoke_instance.rotation.z = atan2(point.y, point.x) - PI * 0.5

func _wheel_cylinder(label: String, radius: float, depth: float, material: Material, parent: Node3D) -> void:
    var mesh := CylinderMesh.new()
    mesh.top_radius = radius
    mesh.bottom_radius = radius
    mesh.height = depth
    mesh.radial_segments = 24
    var instance := _add_mesh(label, mesh, material, parent)
    instance.rotation.z = PI * 0.5

func _build_chassis() -> void:
    _box("ChassisMainRail", Vector3(0.16, 0.18, 3.55), Vector3(0.0, 0.57, 0.0), dark)
    _box("ChassisCrossmemberFront", Vector3(1.42, 0.14, 0.16), Vector3(0.0, 0.58, -1.0), metal)
    _box("ChassisCrossmemberRear", Vector3(1.42, 0.14, 0.16), Vector3(0.0, 0.58, 1.18), metal)
    _box("FrontDifferentialProxy", Vector3(0.34, 0.22, 0.32), Vector3(0.0, 0.49, -1.43), dark)
    _box("RearDifferentialProxy", Vector3(0.34, 0.22, 0.32), Vector3(0.0, 0.49, 1.43), dark)

func _build_body() -> void:
    var body_width := 1.855 if body_variant == 0 else 1.80
    _box("LowerBody", Vector3(body_width, 0.38, 4.25), Vector3(0.0, 0.86, 0.02), paint)
    _box("Bonnet", Vector3(body_width - 0.08, 0.18, 1.05), Vector3(0.0, 1.19, -1.72), paint)
    _box("FrontFenderLeft", Vector3(0.16, 0.27, 0.83), Vector3(-body_width * 0.48, 1.03, -1.52), paint)
    _box("FrontFenderRight", Vector3(0.16, 0.27, 0.83), Vector3(body_width * 0.48, 1.03, -1.52), paint)
    _box("RearFenderLeft", Vector3(0.16, 0.27, 0.83), Vector3(-body_width * 0.48, 1.03, 1.52), paint)
    _box("RearFenderRight", Vector3(0.16, 0.27, 0.83), Vector3(body_width * 0.48, 1.03, 1.52), paint)
    _box("PickupBedFloor", Vector3(1.42, 0.09, 1.48), Vector3(0.0, 1.10, 1.48), dark)
    _box("BedLeftWall", Vector3(0.12, 0.38, 1.55), Vector3(-0.75, 1.28, 1.48), paint)
    _box("BedRightWall", Vector3(0.12, 0.38, 1.55), Vector3(0.75, 1.28, 1.48), paint)
    _box("BedFrontWall", Vector3(1.40, 0.36, 0.10), Vector3(0.0, 1.27, 0.70), paint)
    _box("Tailgate", Vector3(1.48, 0.38, 0.10), Vector3(0.0, 1.27, 2.22), paint)
    _box("FrontBumperCore", Vector3(1.84, 0.18, 0.18), Vector3(0.0, 0.66, -2.52), dark)
    _box("RearBumperCore", Vector3(1.82, 0.17, 0.18), Vector3(0.0, 0.67, 2.52), metal)

func _build_cabin_glass() -> void:
    _box("CabinMainShell", Vector3(1.67, 0.80, 1.56), Vector3(0.0, 1.34, -0.32), paint)
    _box("Windshield", Vector3(1.48, 0.45, 0.035), Vector3(0.0, 1.48, -1.12), glass)
    _box("RearCabGlass", Vector3(1.30, 0.38, 0.035), Vector3(0.0, 1.40, 0.48), glass)
    for side in [-1.0, 1.0]:
        _box("FrontDoorGlass", Vector3(0.035, 0.38, 0.68), Vector3(side * 0.84, 1.43, -0.42), glass)
        _box("RearDoorGlass", Vector3(0.035, 0.36, 0.53), Vector3(side * 0.84, 1.42, 0.20), glass)
        _box("SideStep", Vector3(0.16, 0.09, 1.30), Vector3(side * 0.87, 0.66, -0.12), dark)

func _build_front_and_rear() -> void:
    _box("FrontGrille", Vector3(0.74, 0.30, 0.045), Vector3(0.0, 1.13, -2.27), dark)
    for side in [-1.0, 1.0]:
        _box("HeadlampHousing", Vector3(0.34, 0.22, 0.08), Vector3(side * 0.65, 1.20, -2.25), metal)
        _box("HeadlampLens", Vector3(0.28, 0.15, 0.035), Vector3(side * 0.65, 1.20, -2.30), lamp)
        _box("TailLamp", Vector3(0.12, 0.43, 0.07), Vector3(side * 0.77, 1.20, 2.30), lamp)
        _box("FogLamp", Vector3(0.13, 0.09, 0.04), Vector3(side * 0.68, 0.77, -2.42), lamp)

func _build_details() -> void:
    _box("RoofPanel", Vector3(1.65, 0.10, 1.45), Vector3(0.0, 1.765, -0.30), paint)
    _box("FrontNumberPlate", Vector3(0.34, 0.11, 0.025), Vector3(0.0, 0.75, -2.62), lamp)
    _box("RearNumberPlate", Vector3(0.34, 0.11, 0.025), Vector3(0.0, 0.82, 2.61), lamp)
    _box("FuelTankProxy", Vector3(0.20, 0.22, 0.30), Vector3(0.0, 0.72, 0.90), dark)
    for side in [-1.0, 1.0]:
        _box("MirrorHousing", Vector3(0.12, 0.08, 0.16), Vector3(side * 0.88, 1.68, -0.98), dark)
        _box("DoorHandle", Vector3(0.025, 0.045, 0.12), Vector3(side * 0.86, 1.33, -0.10), metal)

func _build_police_preview() -> void:
    _box("PoliceRoofEquipmentPlaceholder", Vector3(0.88, 0.08, 0.18), Vector3(0.0, 1.92, -0.28), dark)
    _box("PoliceDoorPanelLeft", Vector3(0.025, 0.30, 0.55), Vector3(-0.86, 1.08, -0.16), lamp)
    _box("PoliceDoorPanelRight", Vector3(0.025, 0.30, 0.55), Vector3(0.86, 1.08, -0.16), lamp)
    # No department logo, text, lightbar colours or siren assigned without local evidence.

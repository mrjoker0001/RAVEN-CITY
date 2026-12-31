extends Node3D
## RAVEN CITY — Pakistan-market Suzuki Cultus (2017+) / Wagon R (2014+) blockout.
## Fleet records confirm both vehicle types in Punjab Police inventory.
## Cultus VXR procurement is documented in 2023-24; Wagon-R is older fleet inventory.
## This is a dimensioned primitive visual study, not a production mesh or local-livery claim.

@export_enum("Cultus 2017+ VXR", "Wagon R PKDM") var vehicle_variant := 0
@export var police_equipment_preview := false

var length_m := 3.6
var width_m := 1.6
var height_m := 1.54
var wheelbase_m := 2.425
var wheel_radius := 0.285
var front_track := 1.42
var rear_track := 1.41

var paint: StandardMaterial3D
var trim: StandardMaterial3D
var glass: StandardMaterial3D
var rubber: StandardMaterial3D
var wheel_mat: StandardMaterial3D
var lamp: StandardMaterial3D
var red_lamp: StandardMaterial3D
var chrome: StandardMaterial3D
var beacon_red: StandardMaterial3D
var beacon_blue: StandardMaterial3D

func _ready() -> void:
    _set_dimensions()
    _make_materials()
    _build_underbody()
    _build_wheels()
    if vehicle_variant == 0:
        _build_cultus_body()
    else:
        _build_wagonr_body()
    _build_glass_and_cabin()
    _build_lights_and_trim()
    if police_equipment_preview:
        _build_generic_police_preview()
    print("RAVEN CITY: ", "Cultus VXR" if vehicle_variant == 0 else "Wagon R PKDM", " blockout loaded; local police livery/equipment unverified.")

func _set_dimensions() -> void:
    if vehicle_variant == 0:
        length_m = 3.600
        width_m = 1.600
        height_m = 1.540
        wheelbase_m = 2.425
        front_track = 1.420
        rear_track = 1.410
        wheel_radius = 0.285
    else:
        length_m = 3.600
        width_m = 1.475
        height_m = 1.670
        wheelbase_m = 2.400
        front_track = 1.295
        rear_track = 1.290
        wheel_radius = 0.285

func _material(c: Color, rough: float, metal: float = 0.0, emission: Color = Color.BLACK) -> StandardMaterial3D:
    var m := StandardMaterial3D.new()
    m.albedo_color = c
    m.roughness = rough
    m.metallic = metal
    if emission != Color.BLACK:
        m.emission_enabled = true
        m.emission = emission
    return m

func _make_materials() -> void:
    paint = _material(Color(0.78, 0.79, 0.77), 0.36, 0.05)
    trim = _material(Color(0.025, 0.03, 0.035), 0.8)
    glass = _material(Color(0.035, 0.075, 0.095), 0.18)
    rubber = _material(Color(0.012, 0.014, 0.016), 0.95)
    wheel_mat = _material(Color(0.56, 0.58, 0.60), 0.28, 0.65)
    lamp = _material(Color(0.9, 0.88, 0.75), 0.2)
    red_lamp = _material(Color(0.48, 0.025, 0.018), 0.24)
    chrome = _material(Color(0.7, 0.71, 0.72), 0.22, 0.75)
    beacon_red = _material(Color(0.5, 0.015, 0.01), 0.2, 0.0, Color(0.4, 0.005, 0.0))
    beacon_blue = _material(Color(0.01, 0.04, 0.5), 0.2, 0.0, Color(0.005, 0.02, 0.4))

func _box(n: String, size: Vector3, pos: Vector3, mat: Material) -> void:
    var mesh := BoxMesh.new()
    mesh.size = size
    var node := MeshInstance3D.new()
    node.name = n
    node.mesh = mesh
    node.material_override = mat
    node.position = pos
    add_child(node)

func _wheel_cylinder(n: String, radius: float, depth: float, mat: Material, parent: Node3D) -> void:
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

func _build_underbody() -> void:
    _box("FloorPan", Vector3(width_m * 0.78, 0.16, wheelbase_m + 0.45), Vector3(0, 0.43, 0), trim)
    _box("FrontSubframe", Vector3(width_m * 0.82, 0.10, 0.22), Vector3(0, 0.36, -wheelbase_m * 0.5), wheel_mat)
    _box("RearAxleProxy", Vector3(width_m * 0.82, 0.10, 0.20), Vector3(0, 0.36, wheelbase_m * 0.5), wheel_mat)

func _build_wheels() -> void:
    for axle in ["Front", "Rear"]:
        var z := -wheelbase_m * 0.5 if axle == "Front" else wheelbase_m * 0.5
        var track_width := front_track if axle == "Front" else rear_track
        for side in [-1.0, 1.0]:
            var root := Node3D.new()
            root.name = axle + ("Left" if side < 0.0 else "Right") + "Wheel"
            root.position = Vector3(side * track_width * 0.5, wheel_radius, z)
            add_child(root)
            _wheel_cylinder("Tyre_Proxy", wheel_radius, 0.17, rubber, root)
            _wheel_cylinder("Steel_Alloy_Rim_Proxy", 0.205, 0.18, wheel_mat, root)
            _wheel_cylinder("Hub", 0.055, 0.19, trim, root)

func _build_cultus_body() -> void:
    # Low, rounded five-door hatchback proportions; body panels remain schematic.
    _box("Cultus_Main_Body", Vector3(1.54, 0.48, 3.15), Vector3(0, 0.78, 0.02), paint)
    _box("Cultus_Hood", Vector3(1.48, 0.13, 0.82), Vector3(0, 1.04, -1.17), paint)
    _box("Cultus_Rear_Hatch", Vector3(1.48, 0.42, 0.28), Vector3(0, 0.96, 1.39), paint)
    _box("Cultus_Roof", Vector3(1.34, 0.10, 1.55), Vector3(0, 1.43, 0.08), paint)
    _box("Cultus_Front_Bumper", Vector3(1.58, 0.18, 0.16), Vector3(0, 0.57, -1.78), trim)
    _box("Cultus_Rear_Bumper", Vector3(1.55, 0.16, 0.15), Vector3(0, 0.57, 1.70), trim)
    for side in [-1.0, 1.0]:
        _box("Cultus_Sill", Vector3(0.09, 0.16, 1.65), Vector3(side * 0.77, 0.59, 0.02), trim)

func _build_wagonr_body() -> void:
    # Tall, upright K10C-era PKDM Wagon R silhouette; distinct from Japanese FA model.
    _box("WagonR_Main_Body", Vector3(1.42, 0.57, 3.10), Vector3(0, 0.82, 0.02), paint)
    _box("WagonR_Front_Hood", Vector3(1.38, 0.16, 0.62), Vector3(0, 1.08, -1.35), paint)
    _box("WagonR_Tall_Roof", Vector3(1.30, 0.10, 1.90), Vector3(0, 1.57, 0.10), paint)
    _box("WagonR_Rear_Hatch", Vector3(1.38, 0.52, 0.18), Vector3(0, 1.02, 1.56), paint)
    _box("WagonR_Front_Bumper", Vector3(1.48, 0.18, 0.16), Vector3(0, 0.59, -1.78), trim)
    _box("WagonR_Rear_Bumper", Vector3(1.47, 0.16, 0.15), Vector3(0, 0.59, 1.72), trim)
    for side in [-1.0, 1.0]:
        _box("WagonR_Sill", Vector3(0.08, 0.15, 1.62), Vector3(side * 0.72, 0.61, 0.03), trim)

func _build_glass_and_cabin() -> void:
    if vehicle_variant == 0:
        _box("Front_Windscreen", Vector3(1.34, 0.42, 0.045), Vector3(0, 1.22, -0.92), glass)
        _box("Rear_Glass", Vector3(1.30, 0.38, 0.045), Vector3(0, 1.21, 1.23), glass)
        for side in [-1.0, 1.0]:
            _box("Front_Side_Glass", Vector3(0.04, 0.37, 0.68), Vector3(side * 0.78, 1.22, -0.45), glass)
            _box("Rear_Side_Glass", Vector3(0.04, 0.36, 0.65), Vector3(side * 0.78, 1.22, 0.43), glass)
            _box("Rear_Quarter_Glass", Vector3(0.04, 0.33, 0.27), Vector3(side * 0.78, 1.20, 0.92), glass)
    else:
        _box("Front_Windscreen", Vector3(1.26, 0.50, 0.045), Vector3(0, 1.35, -0.99), glass)
        _box("Rear_Glass", Vector3(1.24, 0.48, 0.045), Vector3(0, 1.34, 1.30), glass)
        for side in [-1.0, 1.0]:
            _box("Front_Side_Glass", Vector3(0.04, 0.46, 0.66), Vector3(side * 0.72, 1.35, -0.48), glass)
            _box("Rear_Side_Glass", Vector3(0.04, 0.45, 0.70), Vector3(side * 0.72, 1.34, 0.48), glass)
    for side in [-1.0, 1.0]:
        _box("Side_Mirror", Vector3(0.12, 0.10, 0.15), Vector3(side * width_m * 0.50, 1.20 if vehicle_variant == 0 else 1.32, -0.92), trim)
        _box("Front_Door_Handle", Vector3(0.025, 0.035, 0.12), Vector3(side * width_m * 0.49, 0.93, -0.38), chrome)
        _box("Rear_Door_Handle", Vector3(0.025, 0.035, 0.12), Vector3(side * width_m * 0.49, 0.93, 0.50), chrome)
    _box("Dashboard_Proxy", Vector3(width_m * 0.82, 0.13, 0.24), Vector3(0, 1.02, -0.77), trim)
    for row in range(2):
        var z := -0.47 + float(row) * 0.88
        _box("SeatRow%d_Base" % row, Vector3(1.12, 0.16, 0.38), Vector3(0, 0.77, z), trim)
        _box("SeatRow%d_Back" % row, Vector3(1.12, 0.36, 0.12), Vector3(0, 0.97, z + 0.15), trim)

func _build_lights_and_trim() -> void:
    for side in [-1.0, 1.0]:
        _box("Headlamp_Housing", Vector3(0.27, 0.15, 0.07), Vector3(side * 0.55, 1.02, -1.80), chrome)
        _box("Headlamp_Lens", Vector3(0.22, 0.10, 0.035), Vector3(side * 0.55, 1.02, -1.84), lamp)
        _box("Tail_Lamp", Vector3(0.13, 0.38, 0.07), Vector3(side * 0.66, 1.02, 1.66), red_lamp)
        _box("Fog_Lamp", Vector3(0.11, 0.08, 0.035), Vector3(side * 0.48, 0.69, -1.88), lamp)
    _box("Front_Grille", Vector3(0.58, 0.13, 0.04), Vector3(0, 0.96, -1.86), trim)
    _box("Rear_Plate_Panel", Vector3(0.32, 0.10, 0.035), Vector3(0, 0.82, 1.78), trim)

func _build_generic_police_preview() -> void:
    _box("Roof_Lightbar_Base", Vector3(0.58, 0.035, 0.12), Vector3(0, height_m + 0.015, 0.02), trim)
    _box("Red_Emergency_Module", Vector3(0.22, 0.075, 0.10), Vector3(-0.16, height_m + 0.07, 0.02), beacon_red)
    _box("Blue_Emergency_Module", Vector3(0.22, 0.075, 0.10), Vector3(0.16, height_m + 0.07, 0.02), beacon_blue)
    _box("Front_Speaker_Proxy", Vector3(0.18, 0.08, 0.08), Vector3(0, 0.42, -1.84), trim)

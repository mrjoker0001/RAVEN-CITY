extends "res://scripts/hilux_revo_2021_blockout.gd"
## RAVEN CITY — white single-cabin police Hilux Dala.
## Based on Toyota Indus Hilux single-cabin 4x2 UPSPEC envelope.
## Dimensions: 5.335 x 1.800 x 1.690 m; wheelbase 3.085 m.
## Procedural blockout only; exact police fleet trim/cage/livery requires local photo verification.

const SC_LENGTH := 5.335
const SC_WIDTH := 1.800
const SC_HEIGHT := 1.690
const SC_WHEELBASE := 3.085
const SC_WHEEL_RADIUS := 0.37 # visual placeholder; tyre specification not confirmed

func _ready() -> void:
    body_variant = 1
    police_preview = false
    _make_materials()
    paint.albedo_color = Color(0.91, 0.92, 0.89)
    _build_single_cab_wheels()
    _build_chassis()
    _build_single_cab_body()
    _build_single_cab_glass()
    _build_single_cab_front_rear()
    _build_single_cab_details()
    _build_single_cab_security_cage()
    _build_single_cab_police_markings()
    print("RAVEN CITY: white single-cab police Hilux blockout loaded; not a production vehicle.")

func _build_single_cab_wheels() -> void:
    var half_track := 0.72 # provisional visual placement, not OEM track data
    for axle_name in ["Front", "Rear"]:
        var z := -SC_WHEELBASE * 0.5 if axle_name == "Front" else SC_WHEELBASE * 0.5
        for side in [-1.0, 1.0]:
            var wheel := Node3D.new()
            wheel.name = axle_name + ("Left" if side < 0.0 else "Right") + "Wheel"
            wheel.position = Vector3(side * half_track, SC_WHEEL_RADIUS, z)
            add_child(wheel)
            _wheel_cylinder("Tyre", SC_WHEEL_RADIUS, 0.22, rubber, wheel)
            _wheel_cylinder("SteelRim", SC_WHEEL_RADIUS * 0.66, 0.235, metal, wheel)
            _wheel_cylinder("Hub", 0.095, 0.26, dark, wheel)

func _build_chassis() -> void:
    _box("SingleCabChassisMain", Vector3(0.16, 0.18, 3.75), Vector3(0.0, 0.55, 0.0), dark)
    _box("FrontCrossmember", Vector3(1.38, 0.13, 0.16), Vector3(0.0, 0.56, -1.05), metal)
    _box("RearCrossmember", Vector3(1.38, 0.13, 0.16), Vector3(0.0, 0.56, 1.30), metal)
    _box("FrontDifferentialProxy", Vector3(0.32, 0.20, 0.30), Vector3(0.0, 0.47, -1.42), dark)
    _box("RearDifferentialProxy", Vector3(0.32, 0.20, 0.30), Vector3(0.0, 0.47, 1.42), dark)

func _build_single_cab_body() -> void:
    _box("SingleCabLowerBody", Vector3(1.80, 0.36, 4.30), Vector3(0.0, 0.83, 0.0), paint)
    _box("SingleCabBonnet", Vector3(1.72, 0.17, 1.02), Vector3(0.0, 1.13, -1.78), paint)
    for side in [-1.0, 1.0]:
        _box("FrontFender", Vector3(0.15, 0.25, 0.82), Vector3(side * 0.79, 1.00, -1.52), paint)
        _box("RearFender", Vector3(0.15, 0.25, 0.82), Vector3(side * 0.79, 1.00, 1.53), paint)
    # Open utility cargo bed: no double-cab rear passenger compartment.
    _box("OpenCargoBedFloor", Vector3(1.42, 0.075, 2.08), Vector3(0.0, 1.02, 1.22), dark)
    _box("CargoBedLeftWall", Vector3(0.10, 0.31, 2.14), Vector3(-0.75, 1.19, 1.22), paint)
    _box("CargoBedRightWall", Vector3(0.10, 0.31, 2.14), Vector3(0.75, 1.19, 1.22), paint)
    _box("CargoBedFrontWall", Vector3(1.40, 0.30, 0.09), Vector3(0.0, 1.18, 0.13), paint)
    _box("CargoTailgate", Vector3(1.43, 0.32, 0.09), Vector3(0.0, 1.18, 2.28), paint)
    _box("FrontBumper", Vector3(1.82, 0.17, 0.18), Vector3(0.0, 0.65, -2.57), dark)
    _box("RearBumper", Vector3(1.78, 0.16, 0.18), Vector3(0.0, 0.65, 2.58), metal)

func _build_single_cab_glass() -> void:
    _box("SingleCabShell", Vector3(1.62, 0.73, 1.45), Vector3(0.0, 1.27, -0.62), paint)
    _box("SingleCabWindshield", Vector3(1.43, 0.42, 0.035), Vector3(0.0, 1.40, -1.36), glass)
    _box("SingleCabRearWindow", Vector3(1.24, 0.31, 0.035), Vector3(0.0, 1.34, 0.12), glass)
    for side in [-1.0, 1.0]:
        _box("SingleCabDoorGlass", Vector3(0.035, 0.36, 0.88), Vector3(side * 0.82, 1.36, -0.65), glass)
        _box("SingleCabSideStep", Vector3(0.14, 0.08, 1.02), Vector3(side * 0.85, 0.64, -0.62), dark)

func _build_single_cab_front_rear() -> void:
    _box("PoliceDalaFrontGrille", Vector3(0.72, 0.27, 0.045), Vector3(0.0, 1.08, -2.30), dark)
    for side in [-1.0, 1.0]:
        _box("HeadlampHousing", Vector3(0.32, 0.20, 0.07), Vector3(side * 0.63, 1.14, -2.28), metal)
        _box("HeadlampLens", Vector3(0.26, 0.14, 0.03), Vector3(side * 0.63, 1.14, -2.32), lamp)
        _box("RearLamp", Vector3(0.11, 0.39, 0.06), Vector3(side * 0.77, 1.15, 2.32), lamp)

func _build_single_cab_details() -> void:
    _box("SingleCabRoof", Vector3(1.61, 0.09, 1.36), Vector3(0.0, 1.635, -0.62), paint)
    _box("FrontPlate", Vector3(0.34, 0.10, 0.025), Vector3(0.0, 0.73, -2.65), lamp)
    _box("RearPlate", Vector3(0.34, 0.10, 0.025), Vector3(0.0, 0.78, 2.66), lamp)
    var beacon := _mat(Color(0.025, 0.16, 0.85), 0.22, 0.04)
    beacon.emission_enabled = true
    beacon.emission = Color(0.02, 0.10, 0.65)
    _box("BluePoliceRoofBeacon", Vector3(0.54, 0.065, 0.13), Vector3(0.0, 1.70, -0.62), beacon)

func _build_single_cab_security_cage() -> void:
    var steel := _mat(Color(0.055, 0.065, 0.07), 0.72, 0.52)
    var x := 0.70
    var y0 := 1.28
    var y1 := 1.92
    var z0 := 0.18
    var z1 := 2.27
    for side in [-1.0, 1.0]:
        _beam("DalaCageFrontPost", Vector3(side * x, y0, z0), Vector3(side * x, y1, z0), 0.032, steel)
        _beam("DalaCageRearPost", Vector3(side * x, y0, z1), Vector3(side * x, y1, z1), 0.032, steel)
        _beam("DalaCageUpperSideRail", Vector3(side * x, y1, z0), Vector3(side * x, y1, z1), 0.026, steel)
        _beam("DalaCageLowerSideRail", Vector3(side * x, y0, z0), Vector3(side * x, y0, z1), 0.026, steel)
        for i in range(1, 8):
            var z := lerp(z0, z1, float(i) / 8.0)
            _beam("DalaCageSideBar", Vector3(side * x, y0, z), Vector3(side * x, y1, z), 0.012, steel)
    for y in [y0, y1]:
        _beam("DalaCageFrontRail", Vector3(-x, y, z0), Vector3(x, y, z0), 0.026, steel)
        _beam("DalaCageRearRail", Vector3(-x, y, z1), Vector3(x, y, z1), 0.026, steel)
    for z in [0.85, 1.55]:
        _beam("DalaCageCrossbar", Vector3(-x, y1, z), Vector3(x, y1, z), 0.022, steel)

func _build_single_cab_police_markings() -> void:
    var blue := _mat(Color(0.025, 0.16, 0.48), 0.42, 0.02)
    for side in [-1.0, 1.0]:
        _box("WhiteDalaBlueStripe", Vector3(0.018, 0.12, 0.88), Vector3(side * 0.835, 1.02, -0.68), blue)
        var label := Label3D.new()
        label.name = "PoliceDoorText"
        label.text = "POLICE"
        label.font_size = 44
        label.pixel_size = 0.0024
        label.modulate = Color.WHITE
        label.position = Vector3(side * 0.847, 1.03, -0.66)
        label.rotation.y = PI * 0.5 if side < 0.0 else -PI * 0.5
        add_child(label)

extends "res://scripts/hilux_revo_2021_blockout.gd"
## White Punjab Police-style Hilux patrol pickup conversion.
## Built as a separate scene so the civilian Revo remains unchanged.
## Cage/livery is a generic photo-informed prototype; exact Gujranwala fitment is unverified.

func _ready() -> void:
    police_preview = true
    super._ready()
    paint.albedo_color = Color(0.91, 0.92, 0.89)
    _build_rear_security_cage()
    _build_blue_police_stripe()
    _build_police_text_markings()
    _build_blue_emergency_light()

func _build_rear_security_cage() -> void:
    var cage_dark := _mat(Color(0.055, 0.062, 0.066), 0.68, 0.48)
    var mesh_dark := _mat(Color(0.12, 0.14, 0.15, 0.82), 0.78, 0.22)
    mesh_dark.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
    var x := 0.72
    var y_bottom := 1.48
    var y_top := 2.12
    var z_front := 0.72
    var z_rear := 2.22
    # Four structural corner posts and upper/lower perimeter rails.
    for side in [-1.0, 1.0]:
        _beam("CageCornerPost", Vector3(side * x, y_bottom, z_front), Vector3(side * x, y_top, z_front), 0.035, cage_dark)
        _beam("CageRearPost", Vector3(side * x, y_bottom, z_rear), Vector3(side * x, y_top, z_rear), 0.035, cage_dark)
        _beam("CageSideUpperRail", Vector3(side * x, y_top, z_front), Vector3(side * x, y_top, z_rear), 0.028, cage_dark)
        _beam("CageSideLowerRail", Vector3(side * x, y_bottom, z_front), Vector3(side * x, y_bottom, z_rear), 0.028, cage_dark)
        for i in range(1, 7):
            var z := lerp(z_front, z_rear, float(i) / 7.0)
            _beam("CageSideVertical", Vector3(side * x, y_bottom, z), Vector3(side * x, y_top, z), 0.012, cage_dark)
        for j in range(1, 4):
            var y := lerp(y_bottom, y_top, float(j) / 4.0)
            _beam("CageSideHorizontal", Vector3(side * x, y, z_front), Vector3(side * x, y, z_rear), 0.010, cage_dark)
    for y in [y_bottom, y_top]:
        _beam("CageFrontCrossRail", Vector3(-x, y, z_front), Vector3(x, y, z_front), 0.028, cage_dark)
        _beam("CageRearCrossRail", Vector3(-x, y, z_rear), Vector3(x, y, z_rear), 0.028, cage_dark)
    # Roof perimeter and sparse crossbars.
    _beam("CageRoofLeft", Vector3(-x, y_top, z_front), Vector3(-x, y_top, z_rear), 0.028, cage_dark)
    _beam("CageRoofRight", Vector3(x, y_top, z_front), Vector3(x, y_top, z_rear), 0.028, cage_dark)
    for z in [1.20, 1.72]:
        _beam("CageRoofCrossbar", Vector3(-x, y_top, z), Vector3(x, y_top, z), 0.024, cage_dark)
    # Dark mesh panels are translucent-looking visual surfaces, not collision.
    _box("CageLeftMeshPanel", Vector3(0.012, 0.48, 1.38), Vector3(-x, 1.80, 1.47), mesh_dark)
    _box("CageRightMeshPanel", Vector3(0.012, 0.48, 1.38), Vector3(x, 1.80, 1.47), mesh_dark)
    _box("CageRearMeshGate", Vector3(1.34, 0.48, 0.012), Vector3(0.0, 1.80, z_rear), mesh_dark)
    _box("CageFrontMeshPanel", Vector3(1.34, 0.48, 0.012), Vector3(0.0, 1.80, z_front), mesh_dark)

func _build_blue_police_stripe() -> void:
    var blue := _mat(Color(0.025, 0.16, 0.48), 0.4, 0.02)
    for side in [-1.0, 1.0]:
        _box("PoliceBlueDoorStripe", Vector3(0.018, 0.13, 1.02), Vector3(side * 0.858, 1.05, -0.30), blue)
        _box("PoliceBlueRearQuarterStripe", Vector3(0.018, 0.13, 0.38), Vector3(side * 0.858, 1.05, 0.47), blue)

func _build_police_text_markings() -> void:
    for side in [-1.0, 1.0]:
        var label := Label3D.new()
        label.name = "PoliceDoorText"
        label.text = "POLICE"
        label.font_size = 48
        label.pixel_size = 0.0025
        label.modulate = Color.WHITE
        label.position = Vector3(side * 0.875, 1.05, -0.28)
        label.rotation.y = PI * 0.5 if side < 0.0 else -PI * 0.5
        add_child(label)

func _build_blue_emergency_light() -> void:
    var beacon := _mat(Color(0.025, 0.18, 0.95), 0.22, 0.05)
    beacon.emission_enabled = true
    beacon.emission = Color(0.02, 0.12, 0.8)
    _box("BluePoliceLightbarLens", Vector3(0.72, 0.075, 0.16), Vector3(0.0, 1.985, -0.28), beacon)

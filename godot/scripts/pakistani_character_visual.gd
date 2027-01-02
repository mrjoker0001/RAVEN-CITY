extends Node3D

## First RAVEN CITY Pakistani character visual blockout.
## Built from original procedural meshes; no third-party likeness or paid asset.
@export_enum("hero", "heroine") var character_profile: String = "hero"

func _ready() -> void:
    _build_character()

func _mat(color: Color, roughness_value: float = 0.82, metallic_value: float = 0.0) -> StandardMaterial3D:
    var material := StandardMaterial3D.new()
    material.albedo_color = color
    material.roughness = roughness_value
    material.metallic = metallic_value
    return material

func _mesh(parent: Node3D, node_name: String, mesh_value: Mesh, material: Material, position_value: Vector3, rotation_value: Vector3 = Vector3.ZERO) -> MeshInstance3D:
    var instance := MeshInstance3D.new()
    instance.name = node_name
    instance.mesh = mesh_value
    instance.material_override = material
    instance.position = position_value
    instance.rotation = rotation_value
    parent.add_child(instance)
    return instance

func _capsule(parent: Node3D, node_name: String, radius: float, height: float, position_value: Vector3, material: Material) -> MeshInstance3D:
    var mesh_value := CapsuleMesh.new()
    mesh_value.radius = radius
    mesh_value.height = height
    return _mesh(parent, node_name, mesh_value, material, position_value)

func _sphere(parent: Node3D, node_name: String, radius: float, position_value: Vector3, material: Material, scale_value: Vector3 = Vector3.ONE) -> MeshInstance3D:
    var mesh_value := SphereMesh.new()
    mesh_value.radius = radius
    mesh_value.height = radius * 2.0
    var instance := _mesh(parent, node_name, mesh_value, material, position_value)
    instance.scale = scale_value
    return instance

func _box(parent: Node3D, node_name: String, dimensions: Vector3, position_value: Vector3, material: Material, rotation_value: Vector3 = Vector3.ZERO) -> MeshInstance3D:
    var mesh_value := BoxMesh.new()
    mesh_value.size = dimensions
    return _mesh(parent, node_name, mesh_value, material, position_value, rotation_value)

func _build_character() -> void:
    var is_heroine := character_profile == "heroine"
    var skin := _mat(Color(0.57, 0.36, 0.25) if not is_heroine else Color(0.64, 0.43, 0.32))
    var hair := _mat(Color(0.055, 0.038, 0.028), 0.68)
    var shirt := _mat(Color(0.83, 0.79, 0.69) if not is_heroine else Color(0.12, 0.34, 0.34))
    var lower_cloth := _mat(Color(0.72, 0.70, 0.63) if not is_heroine else Color(0.13, 0.25, 0.28))
    var waistcoat := _mat(Color(0.12, 0.16, 0.20) if not is_heroine else Color(0.77, 0.66, 0.49))
    var shoe := _mat(Color(0.095, 0.075, 0.06), 0.58)
    var eye_white := _mat(Color(0.93, 0.89, 0.82))
    var iris := _mat(Color(0.12, 0.075, 0.045))
    var lip := _mat(Color(0.34, 0.13, 0.12))
    var rig := Node3D.new()
    rig.name = "Rig"
    add_child(rig)

    # Tunic and waist layer give the silhouettes a recognisably local shalwar-kameez base.
    _capsule(rig, "KameezBody", 0.285, 1.02, Vector3(0.0, 1.22, 0.0), shirt)
    _capsule(rig, "ShalwarWaist", 0.235, 0.42, Vector3(0.0, 0.70, 0.0), lower_cloth)
    if not is_heroine:
        _box(rig, "WaistcoatFront", Vector3(0.39, 0.70, 0.055), Vector3(0.0, 1.34, -0.255), waistcoat)
        _box(rig, "WaistcoatLeftPanel", Vector3(0.12, 0.78, 0.07), Vector3(-0.15, 1.31, -0.245), waistcoat)
        _box(rig, "WaistcoatRightPanel", Vector3(0.12, 0.78, 0.07), Vector3(0.15, 1.31, -0.245), waistcoat)
    else:
        # Dupatta panels sit over the shoulders and fall along the front.
        _capsule(rig, "DupattaLeft", 0.065, 0.92, Vector3(-0.245, 1.30, -0.19), waistcoat)
        _capsule(rig, "DupattaRight", 0.065, 0.92, Vector3(0.245, 1.30, -0.19), waistcoat)

    for side in [-1.0, 1.0]:
        var leg_pivot := Node3D.new()
        leg_pivot.name = "LeftLegPivot" if side < 0.0 else "RightLegPivot"
        leg_pivot.position = Vector3(side * 0.145, 0.70, 0.0)
        rig.add_child(leg_pivot)
        _capsule(leg_pivot, "UpperTrouserLeg", 0.125, 0.56, Vector3(0.0, -0.18, 0.0), lower_cloth)

        var knee_pivot := Node3D.new()
        knee_pivot.name = "LeftKneePivot" if side < 0.0 else "RightKneePivot"
        knee_pivot.position = Vector3(0.0, -0.36, 0.0)
        leg_pivot.add_child(knee_pivot)
        _capsule(knee_pivot, "LowerTrouserLeg", 0.105, 0.43, Vector3(0.0, -0.19, 0.0), lower_cloth)
        _box(knee_pivot, "Shoe", Vector3(0.21, 0.13, 0.34), Vector3(0.0, -0.39, -0.075), shoe)

        var arm_pivot := Node3D.new()
        arm_pivot.name = "LeftArmPivot" if side < 0.0 else "RightArmPivot"
        arm_pivot.position = Vector3(side * 0.30, 1.57, 0.0)
        rig.add_child(arm_pivot)
        _capsule(arm_pivot, "UpperSleeve", 0.108, 0.46, Vector3(0.0, -0.19, 0.0), shirt)

        var elbow_pivot := Node3D.new()
        elbow_pivot.name = "LeftElbowPivot" if side < 0.0 else "RightElbowPivot"
        elbow_pivot.position = Vector3(0.0, -0.39, 0.0)
        arm_pivot.add_child(elbow_pivot)
        _capsule(elbow_pivot, "LowerSleeve", 0.092, 0.39, Vector3(0.0, -0.17, 0.0), shirt)
        _sphere(elbow_pivot, "Hand", 0.095, Vector3(0.0, -0.37, -0.005), skin, Vector3(0.82, 1.12, 0.72))

    _capsule(rig, "Neck", 0.095, 0.24, Vector3(0.0, 1.82, 0.0), skin)
    _sphere(rig, "Head", 0.235, Vector3(0.0, 2.04, 0.0), skin, Vector3(0.86, 1.12, 0.90))
    _sphere(rig, "HairCap", 0.238, Vector3(0.0, 2.18, 0.012), hair, Vector3(0.94, 0.58, 0.96))
    if is_heroine:
        _capsule(rig, "LongHairBack", 0.105, 0.82, Vector3(0.0, 1.86, 0.16), hair)
        for side in [-1.0, 1.0]:
            _capsule(rig, "HairSide", 0.075, 0.56, Vector3(side * 0.205, 1.99, 0.04), hair)
    else:
        _capsule(rig, "HairSide", 0.055, 0.22, Vector3(-0.205, 2.08, 0.035), hair)
        _capsule(rig, "HairSide", 0.055, 0.22, Vector3(0.205, 2.08, 0.035), hair)

    # Face is oriented toward local -Z; simple facial landmarks are temporary art blockout.
    for side in [-1.0, 1.0]:
        _sphere(rig, "EyeWhite", 0.035, Vector3(side * 0.082, 2.075, -0.194), eye_white, Vector3(1.0, 0.72, 0.55))
        _sphere(rig, "Iris", 0.017, Vector3(side * 0.082, 2.075, -0.218), iris, Vector3(1.0, 1.0, 0.55))
        _capsule(rig, "Brow", 0.018, 0.12, Vector3(side * 0.082, 2.13, -0.19), hair)
        _sphere(rig, "Ear", 0.052, Vector3(side * 0.205, 2.02, 0.0), skin, Vector3(0.55, 1.0, 0.72))
    _sphere(rig, "Nose", 0.035, Vector3(0.0, 2.025, -0.218), skin, Vector3(0.75, 1.0, 0.72))
    _box(rig, "Mouth", Vector3(0.075, 0.014, 0.012), Vector3(0.0, 1.965, -0.211), lip)

    if not is_heroine:
        _capsule(rig, "Beard", 0.105, 0.19, Vector3(0.0, 1.91, -0.15), hair)
    else:
        _sphere(rig, "HairFront", 0.12, Vector3(0.0, 2.19, -0.12), hair, Vector3(1.4, 0.45, 0.6))

    print("RAVEN CITY: original Pakistani %s character visual blockout created." % character_profile)

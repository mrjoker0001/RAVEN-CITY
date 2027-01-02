extends CharacterBody3D

@export var move_speed: float = 5.0
@export var acceleration: float = 14.0
@export var gravity_strength: float = 18.0
@export var camera_follow_smoothing: float = 8.0
@export_file("*.tscn") var character_scene_path: String = "res://scenes/hero_male.tscn"

var joystick_input: Vector2 = Vector2.ZERO
var camera_yaw: float = 0.0
var camera_pitch: float = -0.12
var camera_pivot: Node3D
var follow_camera: Camera3D
var nearest_door: Node3D
var character_visual: Node3D
var animation_clock: float = 0.0

func _ready() -> void:
    name = "Player"
    add_to_group("player")
    _create_character()
    _create_follow_camera()
    print("RAVEN CITY: third-person player with selectable Pakistani character scene ready")

func _process(delta: float) -> void:
    if camera_pivot != null:
        var follow_target := global_position + Vector3(0.0, 1.45, 0.0)
        var follow_weight := 1.0 - exp(-camera_follow_smoothing * delta)
        camera_pivot.global_position = camera_pivot.global_position.lerp(follow_target, follow_weight)
    _animate_character(delta)

func _physics_process(delta: float) -> void:
    _refresh_nearest_door()
    var input_vector := joystick_input
    if input_vector.length() < 0.08:
        input_vector = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")

    var direction := Vector3.ZERO
    if camera_pivot != null:
        direction = camera_pivot.global_basis * Vector3(input_vector.x, 0.0, input_vector.y)
    direction.y = 0.0
    direction = direction.normalized()

    velocity.x = move_toward(velocity.x, direction.x * move_speed, acceleration * delta)
    velocity.z = move_toward(velocity.z, direction.z * move_speed, acceleration * delta)
    if not is_on_floor():
        velocity.y -= gravity_strength * delta
    else:
        velocity.y = 0.0

    if direction.length() > 0.1:
        rotation.y = lerp_angle(rotation.y, atan2(-direction.x, -direction.z), 10.0 * delta)
    move_and_slide()

func _create_character() -> void:
    var collision := CollisionShape3D.new()
    var capsule_shape := CapsuleShape3D.new()
    capsule_shape.radius = 0.36
    capsule_shape.height = 1.82
    collision.shape = capsule_shape
    collision.position.y = 0.91
    add_child(collision)

    var packed_character := load(character_scene_path) as PackedScene
    if packed_character == null:
        push_error("RAVEN CITY: character scene could not be loaded: " + character_scene_path)
        return
    character_visual = packed_character.instantiate() as Node3D
    if character_visual == null:
        push_error("RAVEN CITY: character scene root must be Node3D.")
        return
    character_visual.name = "CharacterVisual"
    add_child(character_visual)

func _animate_character(delta: float) -> void:
    if character_visual == null:
        return

    var horizontal_speed := Vector2(velocity.x, velocity.z).length()
    var speed_ratio := clamp(horizontal_speed / max(move_speed, 0.1), 0.0, 1.35)
    var gait_weight := clamp(horizontal_speed / 1.15, 0.0, 1.0)
    animation_clock += delta * lerp(1.8, 10.5, clamp(speed_ratio, 0.0, 1.0))

    var phase := animation_clock
    var stride := sin(phase) * 0.58 * gait_weight
    var opposite_stride := sin(phase + PI) * 0.58 * gait_weight
    var left_knee_bend := maxf(0.0, sin(phase + 0.55)) * 0.62 * gait_weight
    var right_knee_bend := maxf(0.0, sin(phase + PI + 0.55)) * 0.62 * gait_weight
    var arm_swing := sin(phase + PI) * 0.42 * gait_weight
    var opposite_arm_swing := sin(phase) * 0.42 * gait_weight

    var rig := character_visual.get_node_or_null("Rig") as Node3D
    if rig != null:
        var breathing := sin(animation_clock * 0.42) * 0.008
        rig.position.y = lerpf(rig.position.y, breathing + absf(sin(phase * 2.0)) * 0.035 * gait_weight, delta * 7.0)
        rig.rotation.z = lerp_angle(rig.rotation.z, sin(phase) * 0.035 * gait_weight, delta * 6.0)

    _blend_joint("Rig/LeftLegPivot", Vector3(stride, 0.0, 0.0), delta)
    _blend_joint("Rig/RightLegPivot", Vector3(opposite_stride, 0.0, 0.0), delta)
    _blend_joint("Rig/LeftKneePivot", Vector3(left_knee_bend, 0.0, 0.0), delta)
    _blend_joint("Rig/RightKneePivot", Vector3(right_knee_bend, 0.0, 0.0), delta)
    _blend_joint("Rig/LeftArmPivot", Vector3(arm_swing, 0.0, -0.025 * gait_weight), delta)
    _blend_joint("Rig/RightArmPivot", Vector3(opposite_arm_swing, 0.0, 0.025 * gait_weight), delta)
    _blend_joint("Rig/LeftElbowPivot", Vector3(0.12 + left_knee_bend * 0.28, 0.0, 0.0), delta)
    _blend_joint("Rig/RightElbowPivot", Vector3(0.12 + right_knee_bend * 0.28, 0.0, 0.0), delta)

    var head := character_visual.get_node_or_null("Rig/Head") as Node3D
    if head != null:
        head.rotation.x = lerp_angle(head.rotation.x, -0.025 * gait_weight, delta * 5.0)


func _blend_joint(node_path: String, target_rotation: Vector3, delta: float) -> void:
    var joint := character_visual.get_node_or_null(node_path) as Node3D
    if joint != null:
        joint.rotation.x = lerp_angle(joint.rotation.x, target_rotation.x, delta * 8.0)
        joint.rotation.y = lerp_angle(joint.rotation.y, target_rotation.y, delta * 8.0)
        joint.rotation.z = lerp_angle(joint.rotation.z, target_rotation.z, delta * 8.0)

func _create_follow_camera() -> void:
    camera_pivot = Node3D.new()
    camera_pivot.name = "FollowCameraPivot"
    get_parent().add_child(camera_pivot)
    camera_pivot.global_position = global_position + Vector3(0.0, 1.45, 0.0)
    camera_pivot.rotation = Vector3(camera_pitch, camera_yaw, 0.0)

    follow_camera = Camera3D.new()
    follow_camera.name = "FollowCamera"
    follow_camera.position = Vector3(0.0, 1.7, 5.2)
    follow_camera.rotation.x = -0.20
    follow_camera.fov = 72.0
    camera_pivot.add_child(follow_camera)
    follow_camera.make_current()

func rotate_camera(delta_pixels: Vector2) -> void:
    camera_yaw -= delta_pixels.x * 0.006
    camera_pitch = clamp(camera_pitch - delta_pixels.y * 0.004, -0.55, 0.20)
    if camera_pivot != null:
        camera_pivot.rotation = Vector3(camera_pitch, camera_yaw, 0.0)

func _unhandled_input(event: InputEvent) -> void:
    if event.is_action_pressed("interact"):
        interact_with_nearest_door()

func _refresh_nearest_door() -> void:
    nearest_door = null
    var best_distance := INF
    for candidate in get_tree().get_nodes_in_group("interactable_door"):
        if not is_instance_valid(candidate):
            continue
        var allowed_distance := float(candidate.get("interaction_distance"))
        var distance := global_position.distance_to(candidate.global_position)
        if distance <= allowed_distance and distance < best_distance:
            best_distance = distance
            nearest_door = candidate

func interact_with_nearest_door() -> void:
    if nearest_door != null and is_instance_valid(nearest_door):
        if nearest_door.has_method("interact"):
            nearest_door.interact(self)

func has_nearby_door() -> bool:
    return nearest_door != null and is_instance_valid(nearest_door)

func get_nearest_door_label() -> String:
    if not has_nearby_door():
        return "INTERACT"
    if nearest_door.has_method("get_interaction_label"):
        return nearest_door.get_interaction_label()
    return "INTERACT"

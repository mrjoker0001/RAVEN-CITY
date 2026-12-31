extends CharacterBody3D

@export var move_speed: float = 5.0
@export var acceleration: float = 14.0
@export var gravity_strength: float = 18.0
@export var camera_follow_smoothing: float = 8.0

var joystick_input: Vector2 = Vector2.ZERO
var camera_yaw: float = 0.0
var camera_pitch: float = -0.12
var camera_pivot: Node3D
var follow_camera: Camera3D
var nearest_door: Node3D

func _ready() -> void:
    name = "Player"
    add_to_group("player")
    _create_character()
    _create_follow_camera()
    print("RAVEN CITY: smooth third-person follow camera ready")

func _process(delta: float) -> void:
    # Smoothly follow the player position without inheriting player rotation.
    if camera_pivot != null:
        var follow_target := global_position + Vector3(0.0, 1.45, 0.0)
        var follow_weight := 1.0 - exp(-camera_follow_smoothing * delta)
        camera_pivot.global_position = camera_pivot.global_position.lerp(follow_target, follow_weight)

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

    # Turn only the character toward travel direction. Camera yaw remains independent.
    if direction.length() > 0.1:
        rotation.y = lerp_angle(rotation.y, atan2(-direction.x, -direction.z), 10.0 * delta)
    move_and_slide()

func _create_character() -> void:
    var collision := CollisionShape3D.new()
    var capsule_shape := CapsuleShape3D.new()
    capsule_shape.radius = 0.38
    capsule_shape.height = 1.8
    collision.shape = capsule_shape
    collision.position.y = 0.9
    add_child(collision)

    var body_mesh := MeshInstance3D.new()
    var capsule_mesh := CapsuleMesh.new()
    capsule_mesh.radius = 0.38
    capsule_mesh.height = 1.8
    body_mesh.mesh = capsule_mesh
    var body_material := StandardMaterial3D.new()
    body_material.albedo_color = Color(0.16, 0.24, 0.34)
    body_material.roughness = 0.85
    body_mesh.material_override = body_material
    body_mesh.position.y = 0.9
    add_child(body_mesh)

    var head := MeshInstance3D.new()
    var head_mesh := SphereMesh.new()
    head_mesh.radius = 0.24
    head_mesh.height = 0.48
    head.mesh = head_mesh
    var skin := StandardMaterial3D.new()
    skin.albedo_color = Color(0.72, 0.49, 0.34)
    head.material_override = skin
    head.position = Vector3(0.0, 1.92, 0.0)
    add_child(head)

func _create_follow_camera() -> void:
    # Keep camera pivot outside Player's transform hierarchy.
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

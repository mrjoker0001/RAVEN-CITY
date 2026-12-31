extends CharacterBody3D

@export var move_speed: float = 5.0
@export var acceleration: float = 14.0
@export var gravity_strength: float = 18.0

var joystick_input: Vector2 = Vector2.ZERO
var camera_yaw: float = 0.0
var camera_pitch: float = -0.12
var camera_pivot: Node3D
var follow_camera: Camera3D

func _ready() -> void:
    name = "Player"
    _create_character()
    _create_follow_camera()
    print("RAVEN CITY: player and third-person camera ready")

func _physics_process(delta: float) -> void:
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
    camera_pivot = Node3D.new()
    camera_pivot.name = "FollowCameraPivot"
    camera_pivot.position = Vector3(0.0, 1.45, 0.0)
    camera_pivot.rotation = Vector3(camera_pitch, camera_yaw, 0.0)
    add_child(camera_pivot)

    follow_camera = Camera3D.new()
    follow_camera.name = "FollowCamera"
    follow_camera.position = Vector3(0.0, 2.1, 6.2)
    follow_camera.rotation.x = -0.30
    follow_camera.fov = 72.0
    camera_pivot.add_child(follow_camera)
    follow_camera.current = true
    get_viewport().set_camera_3d(follow_camera)

func rotate_camera(delta_pixels: Vector2) -> void:
    camera_yaw -= delta_pixels.x * 0.006
    camera_pitch = clamp(camera_pitch - delta_pixels.y * 0.004, -0.55, 0.20)
    if camera_pivot != null:
        camera_pivot.rotation = Vector3(camera_pitch, camera_yaw, 0.0)

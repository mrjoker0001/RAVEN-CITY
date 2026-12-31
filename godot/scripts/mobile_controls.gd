extends Control

@export var player_path: NodePath

var player: CharacterBody3D
var joystick_finger: int = -1
var camera_finger: int = -1
var joystick_vector: Vector2 = Vector2.ZERO
var camera_vector: Vector2 = Vector2.ZERO
var joystick_center: Vector2
var camera_center: Vector2
var joystick_radius: float = 72.0
var camera_radius: float = 72.0
var previous_camera_touch: Vector2 = Vector2.ZERO

func _ready() -> void:
    set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    mouse_filter = Control.MOUSE_FILTER_IGNORE
    player = get_node_or_null(player_path) as CharacterBody3D
    if player == null:
        push_warning("RAVEN CITY: mobile controls could not find Player at " + str(player_path))
    else:
        print("RAVEN CITY: separate movement and camera controls ready")
    queue_redraw()

func _process(_delta: float) -> void:
    if player != null and is_instance_valid(player):
        player.joystick_input = joystick_vector
    queue_redraw()

func _draw() -> void:
    var screen_size := get_viewport_rect().size
    joystick_center = Vector2(112.0, screen_size.y - 125.0)
    camera_center = Vector2(screen_size.x - 112.0, screen_size.y - 125.0)

    draw_circle(joystick_center, joystick_radius, Color(0.08, 0.10, 0.13, 0.42))
    draw_arc(joystick_center, joystick_radius, 0.0, TAU, 48, Color(0.92, 0.94, 0.98, 0.9), 3.0)
    draw_circle(joystick_center + joystick_vector * joystick_radius, 31.0, Color(0.78, 0.84, 0.90, 0.9))

    draw_circle(camera_center, camera_radius, Color(0.08, 0.10, 0.13, 0.42))
    draw_arc(camera_center, camera_radius, 0.0, TAU, 48, Color(0.96, 0.78, 0.42, 0.95), 3.0)
    draw_circle(camera_center + camera_vector * camera_radius, 31.0, Color(0.96, 0.78, 0.42, 0.9))

    draw_string(ThemeDB.fallback_font, Vector2(22.0, 42.0), "RAVEN CITY  |  PLAYER ACTIVE", HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color(1.0, 1.0, 1.0, 0.95))
    draw_string(ThemeDB.fallback_font, joystick_center + Vector2(-40.0, 58.0), "MOVE", HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color(1.0, 1.0, 1.0, 0.9))
    draw_string(ThemeDB.fallback_font, camera_center + Vector2(-40.0, 58.0), "LOOK", HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color(1.0, 1.0, 1.0, 0.9))

func _input(event: InputEvent) -> void:
    var screen_size := get_viewport_rect().size
    if event is InputEventScreenTouch:
        if event.pressed:
            if event.position.x < screen_size.x * 0.5 and joystick_finger == -1:
                joystick_finger = event.index
                _update_joystick(event.position)
            elif event.position.x >= screen_size.x * 0.5 and camera_finger == -1:
                camera_finger = event.index
                previous_camera_touch = event.position
                camera_vector = Vector2.ZERO
        else:
            if event.index == joystick_finger:
                joystick_finger = -1
                joystick_vector = Vector2.ZERO
            if event.index == camera_finger:
                camera_finger = -1
                camera_vector = Vector2.ZERO
    elif event is InputEventScreenDrag:
        if event.index == joystick_finger:
            _update_joystick(event.position)
        elif event.index == camera_finger:
            var camera_delta: Vector2 = event.position - previous_camera_touch
            previous_camera_touch = event.position
            camera_vector = (event.position - camera_center).limit_length(camera_radius) / camera_radius
            if player != null and is_instance_valid(player):
                player.rotate_camera(camera_delta)

func _update_joystick(touch_position: Vector2) -> void:
    var offset := touch_position - joystick_center
    joystick_vector = offset.limit_length(joystick_radius) / joystick_radius

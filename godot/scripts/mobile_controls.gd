extends Control

@export var player_path: NodePath
var player: CharacterBody3D
var joystick_finger: int = -1
var camera_finger: int = -1
var joystick_vector: Vector2 = Vector2.ZERO
var joystick_center: Vector2
var joystick_radius: float = 72.0

func _ready() -> void:
    set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    mouse_filter = Control.MOUSE_FILTER_IGNORE
    player = get_node_or_null(player_path) as CharacterBody3D
    queue_redraw()

func _process(_delta: float) -> void:
    if player:
        player.joystick_input = joystick_vector
    queue_redraw()

func _draw() -> void:
    var screen_size := get_viewport_rect().size
    joystick_center = Vector2(112.0, screen_size.y - 125.0)
    draw_circle(joystick_center, joystick_radius, Color(0.08, 0.10, 0.13, 0.32))
    draw_arc(joystick_center, joystick_radius, 0.0, TAU, 48, Color(0.85, 0.90, 0.95, 0.65), 3.0)
    draw_circle(joystick_center + joystick_vector * joystick_radius, 31.0, Color(0.78, 0.84, 0.90, 0.75))
    draw_string(ThemeDB.fallback_font, Vector2(screen_size.x - 190.0, screen_size.y - 38.0), "DRAG TO LOOK", HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color(1.0, 1.0, 1.0, 0.8))

func _input(event: InputEvent) -> void:
    var screen_size := get_viewport_rect().size
    if event is InputEventScreenTouch:
        if event.pressed:
            if event.position.x < screen_size.x * 0.45 and event.position.y > screen_size.y * 0.52 and joystick_finger == -1:
                joystick_finger = event.index
                _update_joystick(event.position)
            elif event.position.x >= screen_size.x * 0.45 and camera_finger == -1:
                camera_finger = event.index
        else:
            if event.index == joystick_finger:
                joystick_finger = -1
                joystick_vector = Vector2.ZERO
            if event.index == camera_finger:
                camera_finger = -1
    elif event is InputEventScreenDrag:
        if event.index == joystick_finger:
            _update_joystick(event.position)
        elif event.index == camera_finger and player:
            player.rotate_camera(event.relative)

func _update_joystick(touch_position: Vector2) -> void:
    var offset := touch_position - joystick_center
    joystick_vector = offset.limit_length(joystick_radius) / joystick_radius

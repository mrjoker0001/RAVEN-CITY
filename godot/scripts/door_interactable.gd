extends Node3D
class_name RavenDoor

## Reusable hinged door prototype. Attach to a doorway anchor.
## This component handles proximity, access rules and the physical door leaf.
## Interior scene streaming/return anchors are a later, separate milestone.

@export var building_id: String = "demo_building"
@export var door_id: String = "front_door"
@export var access_state: String = "public_access"
@export var is_locked: bool = false
@export var open_angle_degrees: float = 100.0
@export var interaction_distance: float = 2.25
@export var door_width: float = 1.0
@export var door_height: float = 2.15
@export var door_thickness: float = 0.10
@export var prompt_text: String = "TAP TO OPEN"

var _hinge: Node3D
var _door_body: StaticBody3D
var _prompt: Label3D
var _is_open := false
var _nearby_player: CharacterBody3D

func _ready() -> void:
	add_to_group("interactable_door")
	_build_door_leaf()
	_build_proximity_prompt()
	print("RAVEN CITY: door ready | ", building_id, " / ", door_id)

func _process(_delta: float) -> void:
	var player := get_tree().get_first_node_in_group("player") as CharacterBody3D
	var is_near := player != null and player.global_position.distance_to(global_position) <= interaction_distance
	_nearby_player = player if is_near else null
	_prompt.visible = is_near
	if is_near:
		if is_locked or access_state in ["locked", "staff_only", "quest_restricted"]:
			_prompt.text = "LOCKED"
		elif access_state == "business_hours_only":
			_prompt.text = "BUSINESS HOURS"
		else:
			_prompt.text = "TAP TO CLOSE" if _is_open else prompt_text

func interact(actor: Node) -> void:
	if actor == null or _nearby_player != actor:
		return
	if is_locked or access_state in ["locked", "staff_only", "quest_restricted", "business_hours_only"]:
		print("RAVEN CITY: access denied at ", building_id, " / ", door_id)
		return
	_is_open = not _is_open
	var target_angle := deg_to_rad(open_angle_degrees if _is_open else 0.0)
	var tween := create_tween()
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(_hinge, "rotation:y", target_angle, 0.28)
	print("RAVEN CITY: door ", "opened" if _is_open else "closed", " | ", building_id, " / ", door_id)

func _build_door_leaf() -> void:
	_hinge = Node3D.new()
	_hinge.name = "DoorHinge"
	add_child(_hinge)

	_door_body = StaticBody3D.new()
	_door_body.name = "DoorLeaf"
	_hinge.add_child(_door_body)

	var collision := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = Vector3(door_width, door_height, door_thickness)
	collision.shape = shape
	collision.position = Vector3(door_width * 0.5, door_height * 0.5, 0.0)
	_door_body.add_child(collision)

	var panel := MeshInstance3D.new()
	panel.name = "DoorPanel"
	var mesh := BoxMesh.new()
	mesh.size = shape.size
	panel.mesh = mesh
	var material := StandardMaterial3D.new()
	material.albedo_color = Color(0.34, 0.20, 0.12)
	material.roughness = 0.82
	panel.material_override = material
	panel.position = collision.position
	_door_body.add_child(panel)

	var handle := MeshInstance3D.new()
	var handle_mesh := SphereMesh.new()
	handle_mesh.radius = 0.045
	handle_mesh.height = 0.09
	handle.mesh = handle_mesh
	var handle_material := StandardMaterial3D.new()
	handle_material.albedo_color = Color(0.72, 0.60, 0.36)
	handle.material_override = handle_material
	handle.position = Vector3(door_width * 0.82, door_height * 0.48, door_thickness * 0.65)
	_door_body.add_child(handle)

func _build_proximity_prompt() -> void:
	_prompt = Label3D.new()
	_prompt.name = "DoorPrompt"
	_prompt.text = prompt_text
	_prompt.font_size = 32
	_prompt.pixel_size = 0.004
	_prompt.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	_prompt.position = Vector3(door_width * 0.5, door_height + 0.45, 0.0)
	_prompt.visible = false
	add_child(_prompt)

func get_interaction_label() -> String:
    if is_locked or access_state in ["locked", "staff_only", "quest_restricted"]:
        return "LOCKED"
    if access_state == "business_hours_only":
        return "CLOSED"
    return "CLOSE" if _is_open else "OPEN"

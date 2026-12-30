class_name PlayerController
extends CharacterBody3D

signal flashlight_changed(is_on: bool)
signal focus_changed(prompt: String)

const InputSetup = preload("res://scripts/input_setup.gd")

@export var move_speed: float = 4.0
@export var sprint_speed: float = 7.0
@export var jump_velocity: float = 4.5
@export var gravity: float = 20.0
@export var deceleration: float = 18.0
@export var mouse_sensitivity: float = 0.0025

@onready var camera: Camera3D = $Camera3D
@onready var flashlight: SpotLight3D = $Camera3D/Flashlight

var touch_move := Vector2.ZERO
var touch_sprint := false
var active := true
var flashlight_on := true

var _focus_timer := 0.0
var _last_prompt := ""


func _ready() -> void:
	InputSetup.ensure_actions()
	flashlight.visible = flashlight_on
	flashlight_changed.emit(flashlight_on)


func _unhandled_input(event: InputEvent) -> void:
	if not active:
		return
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		_look(event.relative)
	elif event.is_action_pressed("flashlight"):
		toggle_flashlight()
	elif event.is_action_pressed("interact"):
		interact()


func _process(delta: float) -> void:
	if not active:
		return
	_focus_timer -= delta
	if _focus_timer > 0.0:
		return
	_focus_timer = 0.1
	var target := _raycast_focus()
	var prompt := ""
	if target != null and target.has_method("get_prompt"):
		prompt = target.get_prompt()
	if prompt != _last_prompt:
		_last_prompt = prompt
		focus_changed.emit(prompt)


func _physics_process(delta: float) -> void:
	if not active:
		velocity = Vector3.ZERO
		return
	if not is_on_floor():
		velocity.y -= gravity * delta
	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	if touch_move.length_squared() > 0.01:
		input_dir = touch_move.limit_length(1.0)
	var direction := (transform.basis * Vector3(input_dir.x, 0.0, input_dir.y)).normalized()
	var current_speed := sprint_speed if Input.is_action_pressed("sprint") or touch_sprint else move_speed
	if direction.length_squared() > 0.0:
		velocity.x = direction.x * current_speed
		velocity.z = direction.z * current_speed
	else:
		velocity.x = move_toward(velocity.x, 0.0, deceleration * delta)
		velocity.z = move_toward(velocity.z, 0.0, deceleration * delta)
	if Input.is_action_just_pressed("jump") and is_on_floor():
		_jump()
	move_and_slide()


func set_touch_move(value: Vector2) -> void:
	touch_move = value


func apply_touch_look(relative: Vector2) -> void:
	if active:
		_look(relative * 1.35)


func handle_touch_action(action: StringName) -> void:
	match action:
		&"jump":
			_jump()
		&"interact":
			interact()
		&"flashlight":
			toggle_flashlight()
		&"sprint":
			touch_sprint = not touch_sprint


func set_active(value: bool) -> void:
	active = value
	touch_move = Vector2.ZERO
	if not active:
		velocity = Vector3.ZERO


func toggle_flashlight() -> void:
	flashlight_on = not flashlight_on
	flashlight.visible = flashlight_on
	flashlight_changed.emit(flashlight_on)


func _jump() -> void:
	if active and is_on_floor():
		velocity.y = jump_velocity


func _look(relative: Vector2) -> void:
	rotate_y(-relative.x * mouse_sensitivity)
	camera.rotate_x(-relative.y * mouse_sensitivity)
	camera.rotation.x = clampf(camera.rotation.x, -1.45, 1.45)


func interact() -> void:
	var target := _raycast_focus()
	if target != null and target.has_method("interact"):
		target.interact(self)


func _raycast_focus() -> Object:
	if not is_inside_tree() or camera == null:
		return null
	var from := camera.global_position
	var to := from - camera.global_transform.basis.z * 3.0
	var query := PhysicsRayQueryParameters3D.create(from, to)
	query.exclude = [get_rid()]
	var result := get_world_3d().direct_space_state.intersect_ray(query)
	if result.is_empty():
		return null
	return result.get("collider")

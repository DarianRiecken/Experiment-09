class_name TouchControls
extends Control

signal move_vector_changed(vector: Vector2)
signal look_delta(relative: Vector2)
signal action_pressed(action: StringName)

var enabled := true

var _joystick_touch := -1
var _look_touch := -1
var _joystick_origin := Vector2.ZERO
var _joystick_vector := Vector2.ZERO
var _last_look := Vector2.ZERO
var _buttons: Array[Button] = []


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	_make_button("SPRINT", &"sprint")
	_make_button("SPRINGEN", &"jump")
	_make_button("INTERAGIEREN", &"interact")
	_make_button("LICHT", &"flashlight")


func _process(_delta: float) -> void:
	if not visible:
		return
	_layout_buttons()
	queue_redraw()


func _input(event: InputEvent) -> void:
	if not visible or not enabled:
		return
	if event is InputEventScreenTouch:
		var touch := event as InputEventScreenTouch
		if touch.pressed:
			if _is_over_button(touch.position):
				return
			if touch.position.x < size.x * 0.45 and _joystick_touch == -1:
				_joystick_touch = touch.index
				_joystick_origin = touch.position
				_joystick_vector = Vector2.ZERO
				move_vector_changed.emit(_joystick_vector)
				get_viewport().set_input_as_handled()
			elif touch.position.x >= size.x * 0.45 and _look_touch == -1:
				_look_touch = touch.index
				_last_look = touch.position
				get_viewport().set_input_as_handled()
		else:
			if touch.index == _joystick_touch:
				_joystick_touch = -1
				_joystick_vector = Vector2.ZERO
				move_vector_changed.emit(_joystick_vector)
				get_viewport().set_input_as_handled()
			elif touch.index == _look_touch:
				_look_touch = -1
				get_viewport().set_input_as_handled()
	elif event is InputEventScreenDrag:
		var drag := event as InputEventScreenDrag
		if drag.index == _joystick_touch:
			_joystick_vector = ((drag.position - _joystick_origin) / 72.0).limit_length(1.0)
			move_vector_changed.emit(_joystick_vector)
			get_viewport().set_input_as_handled()
		elif drag.index == _look_touch:
			look_delta.emit((drag.position - _last_look) * 1.4)
			_last_look = drag.position
			get_viewport().set_input_as_handled()


func _make_button(text: String, action: StringName) -> void:
	var button := Button.new()
	button.text = text
	button.focus_mode = Control.FOCUS_NONE
	button.custom_minimum_size = Vector2(92, 48)
	button.pressed.connect(_on_button_pressed.bind(action))
	add_child(button)
	_buttons.append(button)


func _on_button_pressed(action: StringName) -> void:
	action_pressed.emit(action)


func _layout_buttons() -> void:
	if _buttons.size() < 4 or size.x <= 0.0 or size.y <= 0.0:
		return
	var right := size.x - 116.0
	var bottom := size.y - 116.0
	_buttons[0].position = Vector2(right - 104.0, bottom - 112.0)
	_buttons[1].position = Vector2(right, bottom - 112.0)
	_buttons[2].position = Vector2(right - 104.0, bottom)
	_buttons[3].position = Vector2(right, bottom)
	for button in _buttons:
		button.size = Vector2(104, 52)


func _is_over_button(point: Vector2) -> bool:
	for button in _buttons:
		if button.get_global_rect().has_point(point):
			return true
	return false


func _draw() -> void:
	if not visible or size.x <= 0.0 or size.y <= 0.0:
		return
	var center := Vector2(116.0, size.y - 116.0)
	draw_circle(center, 78.0, Color(0.03, 0.08, 0.11, 0.42))
	draw_arc(center, 78.0, 0.0, TAU, 48, Color(0.35, 0.75, 0.82, 0.65), 2.0)
	draw_circle(center, 52.0, Color(0.20, 0.55, 0.62, 0.32))
	if _joystick_touch != -1:
		draw_circle(center + _joystick_vector * 58.0, 24.0, Color(0.45, 0.90, 1.0, 0.75))

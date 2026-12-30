extends Node3D

const InputSetup = preload("res://scripts/input_setup.gd")
const LabBuilderScript = preload("res://scripts/lab_builder.gd")
const HUDScript = preload("res://scripts/hud.gd")
const PlayerScene = preload("res://scenes/player.tscn")

var player: PlayerController
var hud: GameHUD
var lab: LabBuilder
var audio: AudioManager

var _document_open := false


func _ready() -> void:
	InputSetup.ensure_actions()
	_setup_environment()
	audio = AudioManager.new()
	audio.name = "Audio"
	add_child(audio)
	lab = LabBuilderScript.new()
	lab.name = "Labor"
	add_child(lab)
	lab.build()
	lab.interactable_activated.connect(_on_interactable_activated)
	player = PlayerScene.instantiate()
	player.name = "Player"
	add_child(player)
	player.position = Vector3(0, 0.05, 7)
	hud = HUDScript.new()
	hud.name = "HUD"
	add_child(hud)
	hud.setup(player)
	hud.settings_applied.connect(_on_settings_applied)
	hud.settings_opened.connect(_on_settings_opened)
	hud.settings_closed.connect(_on_settings_closed)
	hud.document_closed.connect(_on_document_closed)
	_on_settings_applied(1, 0.8, 1.0, hud.get_touch_preference())
	if DisplayServer.get_name() != "headless":
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _unhandled_input(event: InputEvent) -> void:
	if not event.is_action_pressed("pause"):
		return
	if hud.is_document_visible():
		hud.hide_document()
	elif hud.is_settings_visible():
		hud.close_settings()
	else:
		hud.open_settings()
	get_viewport().set_input_as_handled()


func _setup_environment() -> void:
	var environment := Environment.new()
	environment.background_mode = Environment.BG_COLOR
	environment.background_color = Color(0.004, 0.008, 0.015)
	environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	environment.ambient_light_color = Color(0.20, 0.27, 0.36)
	environment.ambient_light_energy = 0.38
	environment.fog_enabled = true
	environment.fog_light_color = Color(0.10, 0.17, 0.23)
	environment.fog_density = 0.018
	var world_environment := WorldEnvironment.new()
	world_environment.name = "WorldEnvironment"
	world_environment.environment = environment
	add_child(world_environment)
	var fill := DirectionalLight3D.new()
	fill.name = "AmbientFill"
	fill.light_color = Color(0.30, 0.42, 0.58)
	fill.light_energy = 0.10
	fill.rotation = Vector3(-0.7, -0.4, 0.0)
	add_child(fill)


func _on_interactable_activated(title: String, body: String) -> void:
	audio.play_click()
	_document_open = true
	player.set_active(false)
	if DisplayServer.get_name() != "headless":
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	hud.show_document(title, body)


func _on_settings_opened() -> void:
	player.set_active(false)
	if DisplayServer.get_name() != "headless":
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func _on_settings_closed() -> void:
	if not _document_open:
		player.set_active(true)
		if DisplayServer.get_name() != "headless":
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _on_document_closed() -> void:
	_document_open = false
	player.set_active(true)
	if DisplayServer.get_name() != "headless":
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _on_settings_applied(graphics: int, volume: float, sensitivity: float, touch: bool) -> void:
	var scales := [0.65, 0.85, 1.0]
	get_viewport().scaling_3d_scale = scales[clampi(graphics, 0, 2)]
	AudioServer.set_bus_volume_db(0, linear_to_db(maxf(volume, 0.001)))
	player.mouse_sensitivity = 0.0025 * sensitivity
	hud.touch_controls.visible = touch

class_name GameHUD
extends CanvasLayer

signal settings_applied(graphics: int, volume: float, sensitivity: float, touch: bool)
signal settings_opened
signal settings_closed
signal document_closed

var player: PlayerController
var touch_controls: TouchControls

var _root: Control
var _status_label: Label
var _prompt_label: Label
var _settings_panel: PanelContainer
var _document_panel: PanelContainer
var _document_title: Label
var _document_body: Label
var _graphics_option: OptionButton
var _volume_slider: HSlider
var _sensitivity_slider: HSlider
var _touch_check: CheckBox


func _ready() -> void:
	layer = 10
	process_mode = Node.PROCESS_MODE_ALWAYS
	_build_interface()


func setup(controller: PlayerController) -> void:
	player = controller
	player.flashlight_changed.connect(set_flashlight)
	player.focus_changed.connect(set_prompt)
	touch_controls.move_vector_changed.connect(player.set_touch_move)
	touch_controls.look_delta.connect(player.apply_touch_look)
	touch_controls.action_pressed.connect(player.handle_touch_action)
	var touch_available := DisplayServer.is_touchscreen_available() or OS.has_feature("mobile")
	_touch_check.button_pressed = touch_available
	touch_controls.visible = touch_available
	set_flashlight(player.flashlight_on)


func set_prompt(text: String) -> void:
	_prompt_label.text = text


func set_flashlight(is_on: bool) -> void:
	_status_label.text = "TASCHENLAMPE: %s\nWASD BEWEGEN  |  MAUS UMSEHEN  |  E INTERAGIEREN  |  ESC OPTIONEN" % ("AN" if is_on else "AUS")


func show_document(title: String, body: String) -> void:
	_document_title.text = title
	_document_body.text = body
	_settings_panel.visible = false
	_document_panel.visible = true
	touch_controls.visible = false


func hide_document() -> void:
	_document_panel.visible = false
	touch_controls.visible = _touch_check.button_pressed
	document_closed.emit()


func open_settings() -> void:
	if _document_panel.visible:
		return
	_settings_panel.visible = true
	touch_controls.visible = false
	settings_opened.emit()


func close_settings() -> void:
	_settings_panel.visible = false
	touch_controls.visible = _touch_check.button_pressed
	settings_applied.emit(_graphics_option.selected, _volume_slider.value, _sensitivity_slider.value, _touch_check.button_pressed)
	settings_closed.emit()


func is_settings_visible() -> bool:
	return _settings_panel.visible


func is_document_visible() -> bool:
	return _document_panel.visible


func get_touch_preference() -> bool:
	return _touch_check.button_pressed


func _build_interface() -> void:
	_root = Control.new()
	_root.name = "HUDRoot"
	_root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(_root)

	var title := _make_label("EXPERIMENT 09  //  SEKTOR A", Vector2(24, 20), Vector2(620, 32))
	title.add_theme_font_size_override("font_size", 22)
	title.add_theme_color_override("font_color", Color(0.60, 0.90, 1.0))
	var objective := _make_label("ZIEL: Forschen Sie das Labor 09 und finden Sie den Ausgang.", Vector2(24, 58), Vector2(720, 30))
	objective.add_theme_font_size_override("font_size", 16)

	var crosshair := _make_label("+", Vector2.ZERO, Vector2(40, 40))
	crosshair.anchor_left = 0.5
	crosshair.anchor_right = 0.5
	crosshair.anchor_top = 0.5
	crosshair.anchor_bottom = 0.5
	crosshair.offset_left = -20
	crosshair.offset_top = -20
	crosshair.offset_right = 20
	crosshair.offset_bottom = 20
	crosshair.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	crosshair.add_theme_font_size_override("font_size", 26)

	_prompt_label = _make_label("", Vector2.ZERO, Vector2(600, 44))
	_prompt_label.anchor_left = 0.5
	_prompt_label.anchor_right = 0.5
	_prompt_label.anchor_top = 1.0
	_prompt_label.anchor_bottom = 1.0
	_prompt_label.offset_left = -300
	_prompt_label.offset_right = 300
	_prompt_label.offset_top = -190
	_prompt_label.offset_bottom = -146
	_prompt_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_prompt_label.add_theme_color_override("font_color", Color(0.75, 0.95, 1.0))

	_status_label = _make_label("", Vector2(24, 0), Vector2(850, 62))
	_status_label.anchor_top = 1.0
	_status_label.anchor_bottom = 1.0
	_status_label.offset_top = -82
	_status_label.offset_bottom = -20
	_status_label.add_theme_font_size_override("font_size", 14)

	var settings_button := Button.new()
	settings_button.text = "OPTIONEN  [ESC]"
	settings_button.focus_mode = Control.FOCUS_NONE
	settings_button.anchor_left = 1.0
	settings_button.anchor_right = 1.0
	settings_button.offset_left = -190
	settings_button.offset_right = -24
	settings_button.offset_top = 20
	settings_button.offset_bottom = 66
	settings_button.pressed.connect(open_settings)
	_root.add_child(settings_button)

	touch_controls = TouchControls.new()
	touch_controls.name = "TouchControls"
	_root.add_child(touch_controls)
	_build_settings_panel()
	_build_document_panel()


func _build_settings_panel() -> void:
	_settings_panel = PanelContainer.new()
	_settings_panel.name = "SettingsPanel"
	_center_panel(_settings_panel, 540, 500)
	_settings_panel.visible = false
	_root.add_child(_settings_panel)
	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 16)
	_settings_panel.add_child(column)
	var heading := Label.new()
	heading.text = "EXPERIMENT 09 // OPTIONEN"
	heading.add_theme_font_size_override("font_size", 24)
	column.add_child(heading)
	_add_setting_label(column, "Grafikprofil")
	_graphics_option = OptionButton.new()
	_graphics_option.add_item("Niedrig")
	_graphics_option.add_item("Mittel")
	_graphics_option.add_item("Hoch")
	_graphics_option.select(1)
	column.add_child(_graphics_option)
	_add_setting_label(column, "Lautstärke")
	_volume_slider = HSlider.new()
	_volume_slider.min_value = 0.0
	_volume_slider.max_value = 1.0
	_volume_slider.step = 0.05
	_volume_slider.value = 0.8
	column.add_child(_volume_slider)
	_add_setting_label(column, "Mausempfindlichkeit")
	_sensitivity_slider = HSlider.new()
	_sensitivity_slider.min_value = 0.5
	_sensitivity_slider.max_value = 2.0
	_sensitivity_slider.step = 0.1
	_sensitivity_slider.value = 1.0
	column.add_child(_sensitivity_slider)
	_touch_check = CheckBox.new()
	_touch_check.text = "Touch-Steuerung anzeigen"
	column.add_child(_touch_check)
	var resume := Button.new()
	resume.text = "SPIEL FORTSETZEN"
	resume.pressed.connect(close_settings)
	column.add_child(resume)


func _add_setting_label(column: VBoxContainer, text: String) -> void:
	var label := Label.new()
	label.text = text
	column.add_child(label)


func _build_document_panel() -> void:
	_document_panel = PanelContainer.new()
	_document_panel.name = "DocumentPanel"
	_center_panel(_document_panel, 640, 420)
	_document_panel.visible = false
	_root.add_child(_document_panel)
	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 18)
	_document_panel.add_child(column)
	_document_title = Label.new()
	_document_title.add_theme_font_size_override("font_size", 24)
	column.add_child(_document_title)
	_document_body = Label.new()
	_document_body.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_document_body.size_flags_vertical = Control.SIZE_EXPAND_FILL
	_document_body.add_theme_font_size_override("font_size", 18)
	column.add_child(_document_body)
	var close := Button.new()
	close.text = "SCHLIESSEN"
	close.pressed.connect(hide_document)
	column.add_child(close)


func _make_label(text: String, position: Vector2, label_size: Vector2) -> Label:
	var label := Label.new()
	label.text = text
	label.position = position
	label.size = label_size
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_root.add_child(label)
	return label


func _center_panel(panel: PanelContainer, panel_width: float, panel_height: float) -> void:
	panel.anchor_left = 0.5
	panel.anchor_right = 0.5
	panel.anchor_top = 0.5
	panel.anchor_bottom = 0.5
	panel.offset_left = -panel_width * 0.5
	panel.offset_right = panel_width * 0.5
	panel.offset_top = -panel_height * 0.5
	panel.offset_bottom = panel_height * 0.5

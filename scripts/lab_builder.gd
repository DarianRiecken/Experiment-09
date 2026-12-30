class_name LabBuilder
extends Node3D

signal interactable_activated(title: String, body: String)

var _wall_material: StandardMaterial3D
var _floor_material: StandardMaterial3D
var _metal_material: StandardMaterial3D
var _dark_material: StandardMaterial3D
var _warning_material: StandardMaterial3D
var _glass_material: StandardMaterial3D
var _blood_material: StandardMaterial3D


func build() -> void:
	_make_materials()
	_build_corridor()
	_build_laboratory()
	_build_props()
	_build_lighting()


func _make_materials() -> void:
	_wall_material = _material(Color(0.16, 0.20, 0.23), 0.65, 0.72)
	_floor_material = _material(Color(0.075, 0.10, 0.12), 0.45, 0.82)
	_metal_material = _material(Color(0.25, 0.31, 0.34), 0.82, 0.38)
	_dark_material = _material(Color(0.035, 0.055, 0.065), 0.35, 0.88)
	_warning_material = _material(Color(0.65, 0.28, 0.055), 0.25, 0.65)
	_blood_material = _material(Color(0.20, 0.012, 0.018), 0.0, 0.95)
	_glass_material = _material(Color(0.20, 0.65, 0.72, 0.24), 0.15, 0.12)
	_glass_material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	_glass_material.cull_mode = BaseMaterial3D.CULL_DISABLED


func _build_corridor() -> void:
	_box("CorridorFloor", Vector3(0, -0.15, -4), Vector3(6, 0.3, 28), _floor_material)
	_box("CorridorCeiling", Vector3(0, 4.15, -4), Vector3(6, 0.3, 28), _dark_material)
	_box("CorridorLeftWall", Vector3(-3.1, 2, -4), Vector3(0.2, 4, 28), _wall_material)
	_box("CorridorRightWall", Vector3(3.1, 2, -4), Vector3(0.2, 4, 28), _wall_material)
	_box("EntranceWall", Vector3(0, 2, 10.1), Vector3(6, 4, 0.2), _wall_material)
	for z in [6.0, 0.0, -6.0, -12.0]:
		_box("RibLeft_%s" % z, Vector3(-2.92, 2, z), Vector3(0.18, 4, 0.22), _metal_material, false)
		_box("RibRight_%s" % z, Vector3(2.92, 2, z), Vector3(0.18, 4, 0.22), _metal_material, false)
		_box("RibTop_%s" % z, Vector3(0, 3.92, z), Vector3(6, 0.16, 0.22), _metal_material, false)
	_box("WarningStripeLeft", Vector3(-2.97, 0.55, -4), Vector3(0.03, 0.18, 25), _warning_material, false)
	_box("WarningStripeRight", Vector3(2.97, 0.55, -4), Vector3(0.03, 0.18, 25), _warning_material, false)
	_label("SectorLabel", "SEKTOR A // FORSCHUNG", Vector3(0, 3.25, 9.95), Vector3(0, PI, 0), Color(0.55, 0.85, 0.92))


func _build_laboratory() -> void:
	_box("LabFloor", Vector3(0, -0.15, -25), Vector3(14, 0.3, 14), _floor_material)
	_box("LabCeiling", Vector3(0, 4.15, -25), Vector3(14, 0.3, 14), _dark_material)
	_box("LabLeftWall", Vector3(-7.1, 2, -25), Vector3(0.2, 4, 14), _wall_material)
	_box("LabRightWall", Vector3(7.1, 2, -25), Vector3(0.2, 4, 14), _wall_material)
	_box("LabBackWall", Vector3(0, 2, -32.1), Vector3(14, 4, 0.2), _wall_material)
	_box("LabFrontLeft", Vector3(-4.75, 2, -18), Vector3(4.5, 4, 0.2), _wall_material)
	_box("LabFrontRight", Vector3(4.75, 2, -18), Vector3(4.5, 4, 0.2), _wall_material)
	_box("DoorHeader", Vector3(0, 3.65, -18), Vector3(5, 0.7, 0.25), _metal_material, false)
	_label("LabLabel", "LABOR 09 // EXPERIMENT", Vector3(0, 3.1, -31.95), Vector3.ZERO, Color(0.8, 0.32, 0.25))
	_interactable(
		"ResearchTerminal",
		Vector3(0, 1.0, -30.8),
		Vector3(1.5, 2.0, 0.65),
		"E  //  Forschungsprotokoll lesen",
		"PROTOKOLL 09-A",
		"Das Experiment 09 wurde nicht als Waffe entwickelt. Es sollte ein menschliches Bewusstsein mit übernatürlichen Fähigkeiten gekoppelt werden.\n\nDie Aufzeichnung bricht bei der phrase 'Kontrollverlust' ab."
	)
	_interactable(
		"ContainmentNote",
		Vector3(-5.6, 1.0, -21.0),
		Vector3(0.8, 1.4, 0.5),
		"E  //  Notiz vom Sicherheitspersonal",
		"SICHERHEITSNOTIZ",
		"Die Kreaturen reagieren auf Licht und Geräusche. Bleibt ruhig, sichert die Türen und vermeidet unnötige Bewegung."
	)


func _build_props() -> void:
	for z in [4.0, -2.0, -9.0, -14.0]:
		_box("CeilingFixture_%s" % z, Vector3(0, 3.82, z), Vector3(1.8, 0.12, 0.35), _metal_material, false)
	_box("CrateA", Vector3(2.1, 0.55, 3.0), Vector3(1.0, 1.1, 1.0), _warning_material)
	_box("CrateB", Vector3(-2.1, 0.45, -10.0), Vector3(0.9, 0.9, 0.9), _metal_material)
	_box("BloodTrailA", Vector3(0.8, 0.015, -5.0), Vector3(0.65, 0.025, 2.8), _blood_material, false)
	_box("BloodTrailB", Vector3(-1.4, 0.016, -13.0), Vector3(1.1, 0.025, 1.4), _blood_material, false)
	_box("LabTableTop", Vector3(-3.3, 0.95, -24.0), Vector3(3.0, 0.18, 1.4), _metal_material)
	_box("LabTableLegA", Vector3(-4.5, 0.45, -24.0), Vector3(0.15, 0.9, 1.1), _dark_material)
	_box("LabTableLegB", Vector3(-2.1, 0.45, -24.0), Vector3(0.15, 0.9, 1.1), _dark_material)
	_box("SampleTray", Vector3(-3.3, 1.10, -24.0), Vector3(1.1, 0.12, 0.65), _dark_material, false)
	_tank(Vector3(-5.0, 1.65, -28.5))
	_tank(Vector3(5.0, 1.65, -22.5))
	_cylinder("PipeLeft", Vector3(-2.72, 2.85, -4), 0.09, 23.0, _metal_material, Vector3(PI * 0.5, 0, 0), false)
	_cylinder("PipeRight", Vector3(2.72, 3.15, -4), 0.07, 23.0, _warning_material, Vector3(PI * 0.5, 0, 0), false)
	_cylinder("ContainmentPipe", Vector3(5.0, 3.5, -28.5), 0.13, 5.0, _metal_material, Vector3.ZERO, false)


func _build_lighting() -> void:
	for z in [6.0, -2.0, -10.0]:
		_omni(Vector3(0, 3.45, z), Color(0.48, 0.75, 1.0), 1.8, 10.0, true)
	_omni(Vector3(-4.5, 3.2, -24.0), Color(0.25, 0.65, 1.0), 2.3, 13.0, false)
	_omni(Vector3(4.5, 3.2, -27.0), Color(0.75, 0.18, 0.12), 1.8, 11.0, true)
	_omni(Vector3(0, 2.8, -30.5), Color(0.35, 0.85, 0.95), 1.4, 8.0, false)


func _tank(position: Vector3) -> void:
	_box("TankGlass_%s" % position, position, Vector3(2.0, 3.0, 2.0), _glass_material, false)
	for x in [-1.0, 1.0]:
		for z in [-1.0, 1.0]:
			_box("TankFrame_%s_%s_%s" % [position, x, z], position + Vector3(x, 0, z), Vector3(0.10, 3.2, 0.10), _metal_material, false)
	_box("TankBase_%s" % position, position + Vector3(0, -1.6, 0), Vector3(2.3, 0.25, 2.3), _dark_material)
	_box("TankCap_%s" % position, position + Vector3(0, 1.6, 0), Vector3(2.3, 0.25, 2.3), _dark_material)


func _interactable(node_name: String, position: Vector3, box_size: Vector3, prompt: String, title: String, document: String) -> void:
	var body := LabInteractable.new()
	body.name = node_name
	body.position = position
	body.prompt_text = prompt
	body.document_title = title
	body.document_body = document
	add_child(body)
	body.activated.connect(_on_interactable_activated)
	var mesh_instance := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = box_size
	mesh.material = _metal_material
	mesh_instance.mesh = mesh
	body.add_child(mesh_instance)
	var collision := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = box_size
	collision.shape = shape
	body.add_child(collision)
	var screen := _box("Screen_%s" % node_name, Vector3(0, 0.35, 0.34), Vector3(1.0, 0.55, 0.03), _warning_material, false, body)
	screen.name = "Screen"


func _on_interactable_activated(title: String, document: String) -> void:
	interactable_activated.emit(title, document)


func _box(node_name: String, position: Vector3, box_size: Vector3, material: Material, solid: bool = true, parent: Node = null) -> Node3D:
	if parent == null:
		parent = self
	var root: Node3D
	if solid:
		root = StaticBody3D.new()
	else:
		root = Node3D.new()
	root.name = _safe_name(node_name)
	root.position = position
	parent.add_child(root)
	var mesh_instance := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = box_size
	mesh.material = material
	mesh_instance.mesh = mesh
	root.add_child(mesh_instance)
	if solid:
		var collision := CollisionShape3D.new()
		var shape := BoxShape3D.new()
		shape.size = box_size
		collision.shape = shape
		root.add_child(collision)
	return root


func _cylinder(node_name: String, position: Vector3, radius: float, height: float, material: Material, rotation: Vector3, solid: bool = true) -> void:
	var root: Node3D
	if solid:
		root = StaticBody3D.new()
	else:
		root = Node3D.new()
	root.name = _safe_name(node_name)
	root.position = position
	root.rotation = rotation
	add_child(root)
	var mesh_instance := MeshInstance3D.new()
	var mesh := CylinderMesh.new()
	mesh.top_radius = radius
	mesh.bottom_radius = radius
	mesh.height = height
	mesh.material = material
	mesh_instance.mesh = mesh
	root.add_child(mesh_instance)
	if solid:
		var collision := CollisionShape3D.new()
		var shape := CylinderShape3D.new()
		shape.radius = radius
		shape.height = height
		collision.shape = shape
		root.add_child(collision)


func _label(node_name: String, text: String, position: Vector3, rotation: Vector3, color: Color) -> void:
	var label := Label3D.new()
	label.name = _safe_name(node_name)
	label.text = text
	label.position = position
	label.rotation = rotation
	label.font_size = 48
	label.pixel_size = 0.005
	label.modulate = color
	label.outline_size = 8
	label.outline_modulate = Color(0.01, 0.02, 0.03)
	add_child(label)


func _omni(position: Vector3, color: Color, energy: float, range: float, flicker: bool) -> void:
	var light: OmniLight3D
	if flicker:
		var flickering := FlickerLight.new()
		flickering.base_energy = energy
		flickering.flicker_amount = 0.42
		light = flickering
	else:
		light = OmniLight3D.new()
		light.light_energy = energy
	light.name = "LabLight"
	light.position = position
	light.light_color = color
	light.omni_range = range
	add_child(light)


func _safe_name(value: String) -> String:
	return value.replace(".", "_").replace(":", "_").replace("@", "_").replace("/", "_").replace("\"", "_").replace("%", "_").replace(" ", "_")


func _material(color: Color, metallic: float, roughness: float) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.metallic = metallic
	material.roughness = roughness
	return material

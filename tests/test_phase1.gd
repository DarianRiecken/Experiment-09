extends SceneTree

var _failures := 0


func _initialize() -> void:
	call_deferred("_run")


func _run() -> void:
	var packed := load("res://scenes/main.tscn") as PackedScene
	_check(packed != null, "Hauptszene konnte nicht geladen werden")
	if packed == null:
		_finish()
		return
	var game := packed.instantiate()
	root.add_child(game)
	await process_frame
	await process_frame
	_check(game.get_node_or_null("Player") != null, "Spieler fehlt")
	_check(game.get_node_or_null("Labor") != null, "Labor fehlt")
	_check(game.get_node_or_null("HUD") != null, "HUD fehlt")
	if game.player != null:
		_check(InputMap.has_action("move_forward"), "Bewegungsaction fehlt")
		_check(InputMap.has_action("flashlight"), "Taschenlampenaction fehlt")
		var start_position: Vector3 = game.player.global_position
		Input.action_press("move_forward")
		for _frame in range(20):
			await physics_frame
		Input.action_release("move_forward")
		_check(game.player.global_position.z < start_position.z - 0.1, "Spieler bewegt sich nicht vorwärts")
		var initial_light: bool = game.player.flashlight_on
		game.player.toggle_flashlight()
		_check(game.player.flashlight_on != initial_light, "Taschenlampe schaltet nicht um")
		game.player.set_touch_move(Vector2(0.5, -0.5))
		_check(game.player.touch_move == Vector2(0.5, -0.5), "Touch-Bewegung wird nicht übernommen")
		game.player.set_touch_move(Vector2.ZERO)
	var terminal: Node = game.lab.get_node_or_null("ResearchTerminal")
	_check(terminal != null, "Interaktives Terminal fehlt")
	if terminal != null:
		terminal.interact(game.player)
		await process_frame
		_check(game.hud.is_document_visible(), "Dokument wird nicht angezeigt")
		game.hud.hide_document()
	game.hud.open_settings()
	_check(game.hud.is_settings_visible(), "Einstellungsmenü öffnet nicht")
	_check(not game.player.active, "Spieler bleibt aktiv im Optionsmenü")
	game.hud.close_settings()
	_check(not game.hud.is_settings_visible(), "Einstellungsmenü schließt nicht")
	_check(game.player.active, "Spieler bleibt nach dem Optionsmenü deaktiviert")
	game.queue_free()
	await process_frame
	await process_frame
	print("PHASE1_TEST_FAILURES=%d" % _failures)
	_finish()


func _check(condition: bool, message: String) -> void:
	if not condition:
		_failures += 1
		push_error(message)


func _finish() -> void:
	if _failures == 0:
		print("PHASE1_TEST_OK")
		quit(0)
	else:
		quit(1)

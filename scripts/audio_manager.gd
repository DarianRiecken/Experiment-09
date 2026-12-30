class_name AudioManager
extends Node

var _ambient: AudioStreamPlayer
var _click: AudioStreamPlayer
var _headless := false


func _ready() -> void:
	_headless = DisplayServer.get_name() == "headless"
	_ambient = _make_player("res://assets/audio/ambient_hum.wav", -20.0)
	_click = _make_player("res://assets/audio/ui_click.wav", -12.0)
	if not _headless:
		_ambient.play()


func play_click() -> void:
	if not _headless:
		_click.play()


func _exit_tree() -> void:
	if _ambient != null:
		_ambient.stop()
	if _click != null:
		_click.stop()


func _make_player(path: String, volume: float) -> AudioStreamPlayer:
	var player := AudioStreamPlayer.new()
	player.stream = load(path) as AudioStream
	player.volume_db = volume
	add_child(player)
	return player

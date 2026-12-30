class_name FlickerLight
extends OmniLight3D

@export var base_energy: float = 1.5
@export var flicker_amount: float = 0.35

var _time: float = 0.0


func _ready() -> void:
	_time = float(get_instance_id() % 997) * 0.01
	light_energy = base_energy


func _process(delta: float) -> void:
	_time += delta
	var wave := sin(_time * 19.0) + sin(_time * 37.0) * 0.45
	light_energy = maxf(0.05, base_energy * (1.0 - flicker_amount * 0.5 + wave * flicker_amount * 0.25))

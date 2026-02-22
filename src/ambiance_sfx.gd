extends Node2D

@export var first_level := false
@export var volume := 1.0

var idx := -1

var is_tweening = false

var curr = 0.0

func _enter_tree() -> void:
	idx = AudioServer.get_bus_index("Ambiance")
	
	if first_level && get_tree().root.get_child(0).first_time_in_cave:
		AudioServer.set_bus_volume_linear(idx, 0.0)
		is_tweening = true
		var tween = get_tree().create_tween()
		tween.tween_property(self, "curr", volume, 1.0)
		tween.tween_callback(func(): is_tweening = false)
	else:
		AudioServer.set_bus_volume_linear(idx, volume)

func _process(_delta: float) -> void:
	if is_tweening:
		AudioServer.set_bus_volume_linear(idx, curr)

extends Marker2D

@export var target: Marker2D
var step_distance := 30.0

@export var adjacent: Marker2D

var is_stepping := false

func _physics_process(_delta: float) -> void:
	if is_stepping || (adjacent && adjacent.is_stepping):
		return

	if abs(global_position.distance_to(target.global_position)) > step_distance:
		step()

func step():
	is_stepping = true
	var target_pos = target.global_position
	var half_way = (global_position + target_pos) * 0.5
	
	var tween = get_tree().create_tween()
	tween.tween_property(self, "global_position", half_way, 0.025)
	tween.tween_property(self, "global_position", target_pos, 0.025)
	tween.tween_callback(func(): is_stepping = false)

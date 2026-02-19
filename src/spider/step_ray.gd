extends RayCast2D

var step_target: Marker2D

func _ready() -> void:
	step_target = get_child(0)	

func _physics_process(_delta: float) -> void:
	var hit_point = get_collision_point()
	if hit_point:
		step_target.global_position = hit_point

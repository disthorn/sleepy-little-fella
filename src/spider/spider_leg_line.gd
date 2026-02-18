@tool
extends Line2D

@export var path: Path2D

func _process(_delta: float) -> void:
	if not path:
		return
	if not path.curve:
		points = []
		return
	points = path.curve.get_baked_points()
	pass

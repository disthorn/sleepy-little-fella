@tool
extends Node2D

@export var root: Bone2D
@export var path: Path2D

func _process(_delta: float) -> void:
	var children = get_all_children(root)
	for i in range (0, children.size()):
		var point: Vector2 = children[i].global_position
		path.curve.set_point_position(i, to_local(point))

func get_all_children(node, array := []) -> Array:
	if node is not Bone2D:
		return array
	array.push_back(node)
	for child in node.get_children():
		array = get_all_children(child, array)
	return array

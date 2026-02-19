extends Node2D

@export var offset: float = 2.0
var parent: Node2D
var prev_pos: Vector2

func _ready() -> void:
	parent = get_parent()
	prev_pos = parent.global_position

func _physics_process(_delta: float) -> void:
	var vel = parent.global_position - prev_pos
	global_position = parent.global_position + vel * offset
	prev_pos = parent.global_position

extends Node2D

@export var offset: float = 20.0
var parent: Node2D
var prev_pos: Vector2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	parent = get_parent()
	prev_pos = parent.global_position

func _physics_process(delta: float) -> void:
	var vel = parent.global_position - prev_pos
	global_position = parent.global_position + vel * offset
	prev_pos = parent.global_position

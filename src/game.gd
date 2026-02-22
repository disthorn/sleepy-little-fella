extends Node2D
class_name Game

@onready var viewport: SubViewport = $SubViewportContainer/SubViewport
@onready var scene_manager: SceneManager = $SceneManager

var first_time_in_cave := true

func _ready() -> void:
	for child in get_tree().get_root().get_children():
		if child == self:
			continue

		child.reparent.call_deferred(viewport)
		if typeof(child) == typeof(Node2D):
			scene_manager.current_scene = child

	var tween = get_tree().create_tween()
	tween.tween_property(get_child(0), "color", Color(0.0, 0.0, 0.0, 0.0), 4.0)

	if !get_tree().get_first_node_in_group("player"):
		var node: PackedScene = preload("res://scenes/player/player.tscn")
		var inst = node.instantiate()
		viewport.add_child(inst)

		var spawn = get_tree().get_first_node_in_group("player_spawn")
		if spawn:
			inst.global_position = spawn.global_position
		scene_manager.player = inst

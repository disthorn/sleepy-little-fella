extends Area2D

@export var connection: String
@export var id := 0
@export var dir := Vector2(1.0, 0.0)

func _on_area_entered(body: Node2D) -> void:
	set_deferred("monitoring", false)
	set_deferred("monitorable", false)

	Global.get_node("SceneManager").change_scene(connection, id)

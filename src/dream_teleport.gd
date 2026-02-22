extends Area2D

func _on_body_entered(body: Node2D) -> void:
	print("ahh")
	set_deferred("monitoring", false)
	set_deferred("monitorable", false)

	var player = body as Player
	player.sm.change_state(player.sm.sleep)
	player.sm.prevent_change = true
	var overlay: ColorRect = get_tree().get_first_node_in_group("black_overlay")
	var full_color: Color = Color.BLACK
	var tween = get_tree().create_tween()
	tween.tween_property(overlay, "color", full_color, 4.0)

	tween.tween_callback(func(): Global.get_node("SceneManager").go_to_dream("res://scenes/levels/dream3.tscn"))

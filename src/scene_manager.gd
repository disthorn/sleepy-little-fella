extends Node
class_name SceneManager

signal scene_changed

var current_scene: Node2D
var player: Player

var changing_scene := false

func _ready() -> void:
	player = get_tree().get_first_node_in_group("player")

func change_scene(scene_path: StringName, id: int):
	if changing_scene:
		return

	changing_scene = true
	var game: Game = get_parent()
	game.first_time_in_cave = false

	player.sm.prevent_change = true
	player.clear_particles()
	player.reparent.call_deferred(game)
	player.global_position = Vector2(80000.0, player.global_position.y)
	get_tree().change_scene_to_file(scene_path)
	current_scene.queue_free()
	
	await get_tree().scene_changed
	var curr = get_tree().current_scene
	curr.reparent.call_deferred(game.viewport)
	player.reparent.call_deferred(curr)
	print(id)
	for passage in get_tree().get_first_node_in_group("passages").get_children():
		if passage.id == id:
			if player.sm.current_state.name == "InAir":
				player.global_position = Vector2(passage.global_position.x, player.global_position.y) + passage.dir * Vector2(16.0, 24.0)
			else:
				player.global_position = passage.global_position + passage.dir * Vector2(16.0, 24.0) - Vector2(0.0, 12.0)
			break
	current_scene = curr
	await get_tree().create_timer(0.1).timeout
	changing_scene = false
	player.sm.prevent_change = false

func go_to_dream(scene_path: StringName):
	if changing_scene:
		return

	changing_scene = true
	var game: Game = get_parent()

	player.clear_particles()
	player.reparent.call_deferred(game)
	await get_tree().create_timer(0.05).timeout
	player.global_position = Vector2(80000.0, player.global_position.y)
	get_tree().change_scene_to_file(scene_path)
	current_scene.queue_free()
	
	await get_tree().scene_changed
	var curr = get_tree().current_scene
	curr.reparent.call_deferred(game.viewport)
	player.reparent.call_deferred(curr)

	var spawn = get_tree().get_first_node_in_group("player_spawn")
	if spawn:
		player.global_position = spawn.global_position

	current_scene = curr

	var overlay: ColorRect = get_tree().get_first_node_in_group("black_overlay")
	var transparent: Color = Color(0, 0, 0, 0)
	var tween = get_tree().create_tween()
	tween.tween_property(overlay, "color", transparent, 4.0)
	tween.tween_callback(func(): player.sm.prevent_change = false)
	
	await get_tree().create_timer(0.1).timeout
	changing_scene = false

func end_game():

	if changing_scene:
		return

	changing_scene = true

	var spider = get_tree().get_first_node_in_group("spider")
	if spider:
		spider.set_deferred("process_mode", Node.PROCESS_MODE_DISABLED)
	await get_tree().create_timer(0.5).timeout

	var game: Game = get_parent()

	player.sm.change_state(player.sm.sleep)
	player.sm.prevent_change = true
	var overlay: ColorRect = get_tree().get_first_node_in_group("black_overlay")
	overlay.color = Color.BLACK

	player.clear_particles()
	player.reparent.call_deferred(game)
	if spider:
		spider.reparent.call_deferred(game)
		spider.global_position = Vector2(8000.0, 8000.0)

	await get_tree().create_timer(0.05).timeout
	player.global_position = Vector2(80000.0, player.global_position.y)
	get_tree().change_scene_to_file("res://scenes/levels/thankyou.tscn")
	current_scene.queue_free()
	
	await get_tree().scene_changed
	var curr = get_tree().current_scene
	curr.reparent.call_deferred(game.viewport)
	player.reparent.call_deferred(curr)

	var spawn = get_tree().get_first_node_in_group("player_spawn")
	if spawn:
		player.global_position = spawn.global_position

	current_scene = curr

	var transparent: Color = Color(0, 0, 0, 0)
	var tween = get_tree().create_tween()
	tween.tween_property(overlay, "color", transparent, 4.0)
	
	await get_tree().create_timer(0.1).timeout
	changing_scene = false

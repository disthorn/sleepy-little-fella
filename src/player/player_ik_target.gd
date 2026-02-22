class_name PlayerIkTarget
extends AnimatableBody2D

@export var target: Node2D
@onready var ray: RayCast2D = $RayCast2D
var time := 0.2

@onready var tile_map: TileMapLayer = get_tree().get_first_node_in_group("background_tiles")

signal stepped

var is_stepping := false
var can_step := true

var is_climbing := false

func step():
	is_stepping = true
	can_step = false
	stepped.emit()
	var target_pos = target.global_position
	var half_way = (global_position + target_pos) * 0.5
	await move([half_way, target_pos])
	is_stepping = false
	await get_tree().create_timer(0.5).timeout
	can_step = true

func move(waypoints: Array) -> void:
	if !is_climbing:
		return

	for wp in waypoints:
		var elapsed = 0.0
		var start_pos = global_position
		while elapsed < time:
			if !is_climbing:
				return

			await get_tree().physics_frame
			var delta = get_physics_process_delta_time()
			elapsed += delta
			var t = clamp(elapsed / time, 0.0, 1.0)
			var desired_pos = start_pos.lerp(wp, t)
			var velocity = desired_pos - global_position
			var prev_pos = global_position

			if is_climbing:
				move_and_collide(velocity)
				if !is_on_wall(global_position):
					global_position = prev_pos
					var moved = false
					move_and_collide(Vector2(velocity.x, 0))
					if is_on_wall(global_position):
						moved = true
					else:
						global_position = prev_pos
						move_and_collide(Vector2(0, velocity.y))
						if is_on_wall(global_position):
							moved = true
						else:
							global_position = prev_pos
					if !moved:
						return
func slide(_delta: float) -> void:
	if !is_climbing:
		return

	var velocity = target.global_position - global_position
	var prev_pos = global_position

	move_and_collide(velocity)
	if !is_on_wall(global_position):
		global_position = prev_pos
		var moved = false
		move_and_collide(Vector2(velocity.x, 0))
		if is_on_wall(global_position):
			moved = true
		else:
			global_position = prev_pos
			move_and_collide(Vector2(0, velocity.y))
			if is_on_wall(global_position):
				moved = true
			else:
				global_position = prev_pos
		if !moved:
			return

func is_on_wall(pos: Vector2) -> bool:
	if !tile_map:
		tile_map = get_tree().get_first_node_in_group("background_tiles")
	var map_pos = tile_map.local_to_map(tile_map.to_local(pos))
	var data = tile_map.get_cell_tile_data(map_pos)
	if data:
		return data.get_custom_data("climbable")

	return false

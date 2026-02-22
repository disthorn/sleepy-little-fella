extends Node2D
class_name PlayerAudio

@onready var tile_map: TileMapLayer = get_tree().get_first_node_in_group("midground_tiles")

@export var foot_step_player: AudioStreamPlayer
@export var jump_player: AudioStreamPlayer
@export var land_player: AudioStreamPlayer

@onready var foot_pos: Node2D = $'../FootPos'
@onready var foot_ray: RayCast2D = $'../FootPos/RayCast2D'

func play_footstep():
	#var index := 0
	#if foot_ray.is_colliding():
		#var pos = foot_ray.get_collision_point()
#
		#if !tile_map:
			#tile_map = get_tree().get_first_node_in_group("midground_tiles")
		#var map_pos = tile_map.local_to_map(tile_map.to_local(pos))
		#var data = tile_map.get_cell_tile_data(map_pos)
		#if data:
			#index = data.get_custom_data("material")
#
	#var stream: AudioStreamRandomizer = foot_step_player.stream
	#stream.set_stream_probability_weight(index, 1.0)
	foot_step_player.play()
	#stream.set_stream_probability_weight(index, 0.0)

func play_jump():
	jump_player.play()

func play_land():
	land_player.play()

enum Surfaces {
	STONE,
	SNOW
	}

extends PlayerState
class_name PlayerJump

func _init() -> void:
	name = 'InAir'

func enter() -> void:
	player.coyote_timer.stop()
	player.curr_y_vel = -player.max_jump_vel
	sm.change_state(sm.in_air_state)

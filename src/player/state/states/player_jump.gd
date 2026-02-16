extends PlayerState
class_name PlayerJump

func _init() -> void:
	name = 'Jump'

func enter() -> void:
	player.coyote_timer.stop()
	player.curr_y_vel = -player.max_jump_vel
	sm.change_state(sm.in_air_state)

func physics(delta: float) -> void:
	if Input.is_action_just_released("jump"):
		if player.velocity.y < player.min_jump_vel && is_zero_approx(player.velocity.y):
			player.curr_y_vel = -player.min_jump_vel

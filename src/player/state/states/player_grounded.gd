extends PlayerState
class_name PlayerGrounded

func exit() -> void:
	player.coyote_timer.start()

func resolve(delta: float) -> void:
	super.resolve(delta)

	if player.buffer_timer.time_left > 0.0:
		sm.change_state(sm.jump_state)

	if !player.is_on_floor():
		sm.change_state(sm.in_air_state)

func physics(delta: float) -> void:
	player.curr_y_vel = 0.0

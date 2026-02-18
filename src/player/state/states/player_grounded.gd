extends PlayerState
class_name PlayerGrounded

func _init(_sm: PlayerStateMachine) -> void:
	super._init(_sm)

func exit() -> void:
	player.coyote_timer.start()

func resolve(delta: float) -> void:
	super.resolve(delta)

	if player.buffer_timer.time_left > 0.0:
		sm.change_state(sm.jump)
	elif !player.is_on_floor():
		sm.change_state(sm.in_air)
	elif player.should_climb:
		sm.change_state(sm.climb_slide)

func physics(_delta: float) -> void:
	sm.player.curr_y_vel = 0.0

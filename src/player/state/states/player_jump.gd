extends PlayerState
class_name PlayerJump

func _init(_sm: PlayerStateMachine) -> void:
	super._init(_sm)
	name = 'Jump'

func enter() -> void:
	player.coyote_timer.stop()
	player.curr_y_vel = -player.max_jump_vel
	sm.change_state(sm.in_air)


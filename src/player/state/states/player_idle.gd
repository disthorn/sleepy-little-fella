extends PlayerState
class_name PlayerIdle

func _init() -> void:
	name = 'Idle'

func resolve(delta: float) -> void:
	super.resolve(delta)

	if !is_zero_approx(player.input.x):
		sm.change_state(sm.move_state)

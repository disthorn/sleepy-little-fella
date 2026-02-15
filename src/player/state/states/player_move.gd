extends PlayerState
class_name PlayerMove

func _init() -> void:
	name = 'Move'

func resolve(delta: float) -> void:
	super.resolve(delta)

	if is_zero_approx(player.input.x):
		sm.change_state(sm.idle_state)

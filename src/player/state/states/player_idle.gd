extends PlayerGrounded
class_name PlayerIdle

func _init() -> void:
	name = 'Idle'

func resolve(delta: float) -> void:
	super.resolve(delta)

	if !is_zero_approx(player.input.x):
		sm.change_state(sm.move_state)

func physics(delta: float) -> void:
	super.physics(delta)

	player.velocity.x = lerpf(
						player.velocity.x, 
						0.0, 
						smoothstep(0.0, 1.0, player.stats.decel * delta)
						)

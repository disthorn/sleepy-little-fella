extends PlayerGrounded
class_name PlayerMove

func _init(_sm: PlayerStateMachine) -> void:
	super._init(_sm)
	name = 'Move'

func resolve(delta: float) -> void:
	super.resolve(delta)

	if is_zero_approx(player.input.x):
		sm.change_state(sm.idle)

func physics(delta: float) -> void:
	super.physics(delta)

	player.dir = round(signf(player.input.x))
	var weight = 1 - exp(-smoothstep(0.0, 1.0, player.stats.accel * delta))
	player.velocity.x = lerpf(player.velocity.x, player.input.x * player.stats.speed, weight)

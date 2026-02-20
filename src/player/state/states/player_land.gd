extends PlayerGrounded
class_name PlayerLand

func _init(_sm: PlayerStateMachine) -> void:
	super._init(_sm)
	name = 'Land'

func enter() -> void:
	player.anim.play("land")

func resolve(delta: float) -> void:
	super.resolve(delta)

	if !is_zero_approx(player.input.x):
		sm.change_state(sm.move)
	elif player.anim_finished:
		sm.change_state(sm.idle)

func physics(delta: float) -> void:
	super.physics(delta)

	var weight = 1 - exp(-smoothstep(0.0, 1.0, player.stats.decel * delta))
	player.velocity.x = lerpf(player.velocity.x, 0.0, weight)

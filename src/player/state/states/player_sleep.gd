extends PlayerGrounded
class_name PlayerSleep

func _init(_sm: PlayerStateMachine) -> void:
	super._init(_sm)
	name = 'Sleep'

func enter() -> void:
	player.dir = 1
	player.anim.play("sleep")

func resolve(delta: float) -> void:
	super.resolve(delta)

	if !is_zero_approx(player.input.x):
		sm.change_state(sm.move)

func physics(delta: float) -> void:
	super.physics(delta)

	player.velocity = Vector2.ZERO

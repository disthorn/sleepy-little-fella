extends PlayerState
class_name PlayerClimb

func _init(_sm: PlayerStateMachine) -> void:
	super._init(_sm)
	name = 'Climb'

func enter() -> void:
	super.enter()

func resolve(delta: float) -> void:
	super.resolve(delta)

	if !player.should_climb:
		if player.is_on_floor():
			sm.change_state(sm.idle)
		else:
			sm.change_state(sm.in_air)

func physics(delta: float) -> void:
	super.physics(delta)

	var norm_input = player.input.normalized()
	player.velocity.x = lerpf(
						player.velocity.x, 
						norm_input.x * player.stats.climb_speed, 
						smoothstep(0.0, 1.0, player.stats.accel * delta)
						)
	player.velocity.y = lerpf(
						player.velocity.y, 
						norm_input.y * player.stats.climb_speed, 
						smoothstep(0.0, 1.0, player.stats.accel * delta)
						)

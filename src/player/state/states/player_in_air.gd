extends PlayerState
class_name PlayerInAir

func _init(_sm: PlayerStateMachine) -> void:
	super._init(_sm)
	name = 'InAir'

func resolve(delta: float) -> void:
	super.resolve(delta)

	if player.coyote_timer.time_left > 0.0 && Input.is_action_just_pressed("jump"):
		sm.change_state(sm.jump)
	elif player.is_on_floor() && player.curr_y_vel >= 0.0:
		sm.change_state(sm.idle)
	elif !player.ledge.upper && player.ledge.lower:
		if player.velocity.y > 0.0:
			if signf(player.input.x) == player.dir:
				sm.change_state(sm.ledge)
	elif Input.is_action_just_released("jump"):
		if sm.last_state.name == "Jump" || "LedgeJump":
			if player.curr_y_vel < player.min_jump_vel && player.curr_y_vel < 0.01:
				player.curr_y_vel = max(player.curr_y_vel, -player.min_jump_vel)
	elif player.should_climb:
		sm.change_state(sm.climb_slide)

func physics(delta: float) -> void:
	player.handle_gravity(delta)

	player.dir = round(signf(player.input.x))


	var weight = 1 - exp(-smoothstep(0.0, 1.0, player.stats.air_accel * delta))
	player.velocity.x = lerpf(player.velocity.x, player.input.x * player.stats.speed, weight)

	player.check_ledge()

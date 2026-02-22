extends PlayerState
class_name PlayerInAir

func _init(_sm: PlayerStateMachine) -> void:
	super._init(_sm)
	name = 'InAir'

func enter() -> void:
	super.enter()

	if player.anim.animation != "jump":
		player.anim.play("jump")
		if player.curr_y_vel < 0.0:
			player.anim.frame = 1
		else:
			player.anim.frame = 3

func exit() -> void:
	player.anim.speed_scale = 1.0


func resolve(delta: float) -> void:
	super.resolve(delta)

	if player.anim.frame >= 2:
		if player.curr_y_vel < 5.0 && player.curr_y_vel > -5.0:
			player.anim.frame = 3
		
		if player.curr_y_vel > 0.0 && player.curr_y_vel < 20.0:
			player.anim.frame = 4
		if player.curr_y_vel > 100.0:
			player.anim.frame = 5

	if player.coyote_timer.time_left > 0.0 && Input.is_action_just_pressed("jump"):
		sm.change_state(sm.jump)
	elif player.is_on_floor() && player.curr_y_vel >= 0.0:
		player.audio.play_land()
		var node: GPUParticles2D = player.jump_dust.instantiate()
		player.get_node("InstParticles").add_child(node)
		node.global_position = player.global_position
		node.emitting = true

		if player.input.x != 0.0:
			sm.change_state(sm.move)
		else:
			sm.change_state(sm.land)
	elif !player.ledge.upper && player.ledge.lower:
		if player.velocity.y > 0.0:
			if signf(player.input.x) == player.dir:
				sm.change_state(sm.ledge)
	elif Input.is_action_just_released("jump"):
		if sm.last_state.name == "Jump" || sm.last_state.name == "LedgeJump":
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

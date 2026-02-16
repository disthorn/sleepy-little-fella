extends PlayerState
class_name PlayerInAir

func _init() -> void:
	name = 'InAir'

func enter() -> void:
	player.coyote_timer.start()

func resolve(delta: float) -> void:
	super.resolve(delta)

	if player.coyote_timer.time_left > 0.0 && Input.is_action_just_pressed("jump"):
		sm.change_state(sm.jump_state)
	if player.is_on_floor() && player.curr_y_vel >= 0.0:
		sm.change_state(sm.idle_state)

func physics(delta: float) -> void:
	player.handle_gravity(delta)

	player.velocity.x = lerpf(
						player.velocity.x, 
						player.input.x * player.stats.speed, 
						smoothstep(0.0, 1.0, player.stats.air_accel * delta)
						)

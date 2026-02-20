extends PlayerState
class_name PlayerClimb

var stopped := true
var tween: Tween

var hands: Node2D
var targets: Node2D

func _init(_sm: PlayerStateMachine) -> void:
	super._init(_sm)
	name = 'Climb'
	hands = player.get_node("ClimbHands")
	targets = player.get_node("ClimbTargets")

func enter() -> void:
	super.enter()

	player.anim.offset.y = 4.0

	hands.global_position = player.global_position
	hands.visible = true
	if abs(player.input.normalized().y) >= 1 / sqrt(2.0):
		player.anim.play("climb_side")
	elif !player.input.is_zero_approx():
		player.anim.play("climb_side")
	else:
		player.anim.play("climb_side")
		player.anim.pause()

	stopped = true

func exit() -> void:
	hands.visible = false

	player.anim.offset.y = 0.0

	if tween:
		tween.stop()

func resolve(delta: float) -> void:
	super.resolve(delta)

	if abs(player.input.y) == 1:
		targets.global_position = player.global_position + Vector2(4.0 * signf(player.input.x), 8.0 * signf(player.input.y))
		player.anim.play("climb_side")
	elif player.input != Vector2.ZERO:
		targets.global_position = player.global_position + Vector2(8.0 * signf(player.input.x), 0.0)
		player.dir = round(signf(player.input.x))
		player.anim.play("climb_side")
	else:
		targets.global_position = player.global_position
		player.anim.pause()

	if !player.should_climb:
		if player.is_on_floor():
			sm.change_state(sm.idle)
		else:
			sm.change_state(sm.in_air)

func physics(delta: float) -> void:
	super.physics(delta)

	# TODO: FIX THIS CODE
	var i = 0
	for hand: Node2D in hands.get_children():
		var from = hand.global_position
		var to = targets.get_child(i).global_position
		var result = player.get_world_2d().direct_space_state.intersect_ray(
			PhysicsRayQueryParameters2D.create(from, to, 1, [player.get_rid()]))
		if result:
			pass
		i += 1

	var norm_input = player.input.normalized()

	if norm_input == Vector2.ZERO:
		var weight = 1 - exp(-smoothstep(0.0, 1.0, player.stats.accel * delta))
		player.velocity = lerp(player.velocity, norm_input * player.stats.climb_speed, weight)
		stopped = true
		return

	if stopped:
		stopped = false
		tween = player.get_tree().create_tween()
		tween.tween_property(player, "velocity", norm_input * player.stats.climb_speed, 0.1)
		tween.tween_interval(0.6)
		tween.tween_property(player, "velocity", Vector2.ZERO, 0.1)
		tween.tween_callback(func (): stopped = true)
		tween.play()

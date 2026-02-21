extends PlayerState
class_name PlayerClimb

var stopped := true
var tween: Tween

var hands: PlayerHands
var targets: Node2D

func _init(_sm: PlayerStateMachine) -> void:
	super._init(_sm)
	name = 'Climb'
	hands = player.get_node("ClimbHands")
	targets = player.get_node("ClimbTargets")

func enter() -> void:
	super.enter()

	hands.slide = false
	player.climb_step.connect(step)

	player.anim.offset.y = 4.0

	player.anim.play("climb_side")

	stopped = true

func exit() -> void:
	super.exit()

	hands.stop_climbing()
	hands.visible = false
	hands.process_mode = Node.PROCESS_MODE_DISABLED
	player.climb_step.disconnect(step)
	targets.global_position = player.global_position

	player.anim.offset.y = 0.0

	if tween:
		tween.stop()

func resolve(delta: float) -> void:
	super.resolve(delta)

	player.dir = round(signf(player.input.x))

	hands.input = player.input

	if abs(player.input.y) == 1:
		hands.horiz = false
		targets.global_position = player.global_position + Vector2(8.0 * signf(player.input.x), 16.0 * signf(player.input.y))
		player.anim.play("climb_side")
	elif player.input != Vector2.ZERO:
		hands.horiz = true
		targets.global_position = player.global_position + Vector2(10.0 * signf(player.input.x), 0.0)
		player.anim.play("climb_side")

	if !player.should_climb:
		if player.is_on_floor():
			sm.change_state(sm.idle)
		else:
			sm.change_state(sm.in_air)

func physics(delta: float) -> void:
	super.physics(delta)

	if player.input == Vector2.ZERO:
		var weight = 1 - exp(-smoothstep(0.0, 1.0, player.stats.accel * delta))
		player.velocity = lerp(player.velocity, Vector2.ZERO, weight)
		stopped = true

func step() -> void:
	var norm_input = player.input.normalized()

	tween = player.get_tree().create_tween()
	tween.tween_property(player, "velocity", norm_input * player.stats.climb_speed, 0.1)
	tween.tween_interval(0.2)
	tween.tween_property(player, "velocity", Vector2.ZERO, 0.1)
	tween.play()

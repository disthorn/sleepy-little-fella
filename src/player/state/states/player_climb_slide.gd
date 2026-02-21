extends PlayerState
class_name PlayerClimbSlide

var hands: Node2D
var targets: Node2D

var tween: Tween

func _init(_sm: PlayerStateMachine) -> void:
	super._init(_sm)
	name = 'ClimbSlide'
	hands = player.get_node("ClimbHands")
	targets = player.get_node("ClimbTargets")

func enter() -> void:
	super.enter()

	player.anim.play("climb_side")
	player.anim.pause()

	hands.process_mode = Node.PROCESS_MODE_INHERIT
	hands.global_position = player.global_position
	hands.start_climbing()
	hands.slide = true
	hands.reset()

	player.get_tree().create_timer(0.05).timeout.connect(func(): hands.visible = true)

	var duration = player.velocity.length() * 0.01 * 0.75
	player.curr_y_vel = 0.0
	tween =sm.player.get_tree().create_tween()
	tween.tween_property(player, "velocity", Vector2.ZERO, duration).set_ease(Tween.EaseType.EASE_OUT)
	tween.tween_callback(sm.change_state.bind(sm.climb))
	tween.play()

func exit() -> void:
	super.exit()

func resolve(delta: float) -> void:
	super.resolve(delta)

	if !player.should_climb:
		hands.stop_climbing()
		hands.visible = false
		hands.process_mode = Node.PROCESS_MODE_DISABLED

		if tween.is_running():
			tween.stop()

		if player.is_on_floor():
			sm.change_state(sm.idle)
		else:
			sm.change_state(sm.in_air)

func physics(_delta: float) -> void:
	var offset = player.velocity.abs() * 0.1
	offset = offset.clampf(0.0, 4.0) * player.velocity.sign()
	targets.global_position = player.global_position - offset

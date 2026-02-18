extends PlayerState
class_name PlayerClimbSlide

func _init(_sm: PlayerStateMachine) -> void:
	super._init(_sm)
	name = 'ClimbSlide'

func enter() -> void:
	super.enter()

	var duration = player.velocity.length() * 0.01 * 0.75
	player.curr_y_vel = 0.0
	var tween: Tween = sm.player.get_tree().create_tween()
	tween.tween_property(player, "velocity", Vector2.ZERO, duration).set_ease(Tween.EaseType.EASE_OUT)
	tween.tween_callback(sm.change_state.bind(sm.climb))
	tween.play()

func resolve(delta: float) -> void:
	super.resolve(delta)

	if !player.should_climb:
		if player.is_on_floor():
			sm.change_state(sm.idle)
		else:
			sm.change_state(sm.in_air)

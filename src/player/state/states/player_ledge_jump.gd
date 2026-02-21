extends PlayerState
class_name PlayerLedgeJump

func _init(_sm: PlayerStateMachine) -> void:
	super._init(_sm)
	name = 'LedgeJump'

func enter() -> void:
	super.enter()
	player.audio.play_jump()

	player.coyote_timer.stop()
	player.curr_y_vel = -player.max_jump_vel

	player.anim.play("jump")

	var tween = sm.player.get_tree().create_tween()
	tween.tween_callback(player.fix_overlap).set_delay(0.5)
	player.collider.set_deferred("disabled", true)
	tween.play()

	sm.change_state(sm.in_air)


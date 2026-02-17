extends PlayerState
class_name PlayerLedgeJump

func _init() -> void:
	name = 'LedgeJump'

func enter() -> void:
	player.coyote_timer.stop()
	player.curr_y_vel = -player.max_jump_vel
	sm.change_state(sm.in_air)

	var tween = get_tree().create_tween()
	tween.tween_callback(player.fix_overlap).set_delay(0.5)
	player.collider.set_deferred("disabled", true)
	tween.play()

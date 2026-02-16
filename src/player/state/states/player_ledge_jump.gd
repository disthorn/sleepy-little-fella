extends PlayerState
class_name PlayerLedgeJump

func _init() -> void:
	name = 'LedgeJump'

func enter() -> void:
	player.coyote_timer.stop()
	player.curr_y_vel = -player.max_jump_vel
	sm.change_state(sm.in_air_state)

	var tween = get_tree().create_tween()
	tween.tween_property(player.collider, "disabled", true, 0.0)
	tween.tween_property(player.collider, "disabled", false, 0.5)
	tween.play()

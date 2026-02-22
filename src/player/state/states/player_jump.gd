extends PlayerState
class_name PlayerJump

func _init(_sm: PlayerStateMachine) -> void:
	super._init(_sm)
	name = 'Jump'

func enter() -> void:
	super.enter()
	player.audio.play_jump()

	var node: GPUParticles2D = player.jump_dust.instantiate()
	player.get_node("InstParticles").add_child(node)
	node.global_position = player.global_position
	node.emitting = true
	
	player.coyote_timer.stop()
	player.curr_y_vel = -player.max_jump_vel

	player.anim.play("jump")

	sm.change_state(sm.in_air)


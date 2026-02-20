extends PlayerState
class_name PlayerLedge

var ledge_pos: Vector2

func _init(_sm: PlayerStateMachine) -> void:
	super._init(_sm)
	name = 'Ledge'

func enter() -> void:
	super.enter()

	player.curr_y_vel = 0.0
	player.velocity.y = 0.0

	var l = player.get_ledge_pos()
	if l == Vector2.INF:
		sm.change_state(sm.in_air)
		return;

	ledge_pos = l
	player.position = ledge_pos.round()

	player.anim.play("ledge")

func resolve(delta: float) -> void:
	super.resolve(delta)

	if player.input.y > 0.0:
		player.position = ledge_pos.round()
		sm.change_state(sm.in_air)
	elif player.buffer_timer.time_left > 0.0:
		player.position = ledge_pos.round()
		sm.change_state(sm.ledge_jump)

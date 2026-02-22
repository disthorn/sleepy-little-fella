extends SpiderState
class_name SpiderAlert

var is_waiting := true

func _init(_sm: SpiderStateMachine) -> void:
	super._init(_sm)
	name = 'Alert'

func enter() -> void:
	if !spider:
		return

	is_waiting = true
	await spider.get_tree().create_timer(2.0).timeout
	
	if !spider:
		return
	
	is_waiting = false
	spider.chase_wait_timer.start()

func resolve(delta: float) -> void:
	super.resolve(delta)

	if spider.player == null:
		return

	var mult = 1 - 0.5 * (abs(spider.head_bone.rotation_degrees) / 25)
	var weight = 1 - exp(-smoothstep(0.0, 1.0, 10.0 * delta * mult))
	spider.look_at_target.global_position = spider.look_at_target.global_position.lerp(spider.player.global_position, weight)

func physics(delta: float) -> void:
	super.physics(delta)

	if is_waiting:
		return

	if spider.chase_wait_timer.is_stopped():
		wait()
		return
	
	var bob_speed: float = 25.0
	var bob_amount: float = 15.0
	var up = Vector2(-sin(spider.rotation), cos(spider.rotation))
	spider.position += up * sin(Time.get_ticks_msec() * 0.001 * bob_speed) * bob_amount * delta

	var dir = signf(spider.player.global_position.x - spider.global_position.x)
	var forward = Vector2(cos(spider.rotation), sin(spider.rotation))

	if signf(forward.x) != dir:
		forward = -forward

	spider.position += forward * spider.move_speed * delta * 3.0

	var dist = absf(spider.transform.basis_xform_inv(spider.player.global_position - spider.global_position).x)

	if dist < 5.0:
		sm.change_state(sm.attack)

func wait() -> void:
	is_waiting = true
	await spider.get_tree().create_timer(2.0).timeout
	is_waiting = false
	spider.chase_wait_timer.start()

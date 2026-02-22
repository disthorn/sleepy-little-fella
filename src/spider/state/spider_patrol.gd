extends SpiderState
class_name SpiderPatrol

var is_walking := false
var target_pos: Vector2

var dir := 1

func _init(_sm: SpiderStateMachine) -> void:
	super._init(_sm)
	name = 'Patrol'

func enter() -> void:
	if !spider:
		return
	
	walk()

func resolve(delta: float) -> void:
	super.resolve(delta)

	if spider.patrol_walk_timer.is_stopped() && is_walking:
		walk()

	var weight = 1 - exp(-smoothstep(0.0, 1.0, 30.0 * delta))
	spider.look_at_target.position = spider.look_at_target.position.lerp(spider.look_at_target_default, weight)

func physics(delta: float) -> void:
	super.physics(delta)

	if is_walking:
		var bob_speed: float = 25.0
		var bob_amount: float = 15.0
		var up = Vector2(-sin(spider.rotation), cos(spider.rotation))
		spider.position += up * sin(Time.get_ticks_msec() * 0.001 * bob_speed) * bob_amount * delta

		var forward = Vector2(cos(spider.rotation), sin(spider.rotation))
		spider.position += forward * dir * spider.move_speed * delta

func walk() -> void:
	is_walking = false
	await spider.get_tree().create_timer(randf_range(2.0, 10.0)).timeout
	dir = randi_range(0, 1)
	if dir == 0:
		dir = -1
	is_walking = true
	spider.patrol_walk_timer.start(randf_range(2.0, 10.0))

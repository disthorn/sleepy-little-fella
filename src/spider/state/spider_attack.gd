extends SpiderState
class_name SpiderAttack

func _init(_sm: SpiderStateMachine) -> void:
	super._init(_sm)
	name = 'Attack'

func enter() -> void:
	super.enter()

	spider.hurt_area.monitoring = true
	spider.hurt_area.monitorable = true

	var pos = spider.global_position
	var up_target = pos - spider.transform.y * 20.0
	var down_target: Vector2
	if spider.head_raycast_m.is_colliding():
		var hit_pos = spider.head_raycast_m.get_collision_point()
		var dist = spider.head_raycast_m.global_position.distance_to(hit_pos)
		down_target = pos + spider.transform.y * (dist + 5.0)
	else:
		down_target = pos + spider.transform.y * 40.0

	var tween = spider.get_tree().create_tween()
	tween.tween_property(spider, "global_position", up_target, 1.0).set_trans(Tween.TransitionType.TRANS_SPRING)
	tween.tween_property(spider, "global_position", down_target, 0.1).set_trans(Tween.TransitionType.TRANS_ELASTIC)
	tween.tween_callback(func(): spider.get_child(spider.get_child_count() - 1).play())
	spider.global_position = pos
	tween.tween_callback(sm.change_state.bind(sm.alert)).set_delay(0.1)

func resolve(delta: float) -> void:
	super.resolve(delta)

	var weight = 1 - exp(-smoothstep(0.0, 1.0, 30.0 * delta))
	spider.look_at_target.position = spider.look_at_target.position.lerp(spider.look_at_target_default, weight)

func exit() -> void:
	if !spider:
		return
	super.exit()

	spider.hurt_area.monitoring = false
	spider.hurt_area.monitorable = false

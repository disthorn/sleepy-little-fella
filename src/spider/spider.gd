extends Node2D
class_name Spider

@export var move_speed := 5.0 
var step_distance := 30.0

@onready var look_at_target: Marker2D = $LookAtTarget
var look_at_target_default: Vector2

var player: CharacterBody2D

@onready var fl_leg: Marker2D = $Legs/LegFront_L/IkTarget
@onready var ml_leg: Marker2D = $Legs/LegMid_L/IkTarget
@onready var bl_leg: Marker2D = $Legs/LegBack_L/IkTarget

@onready var fr_leg: Marker2D = $Legs/LegFront_R/IkTarget
@onready var mr_leg: Marker2D = $Legs/LegMid_R/IkTarget
@onready var br_leg: Marker2D = $Legs/LegBack_R/IkTarget

@onready var head_raycast_l: RayCast2D = $Body/Head/HeadRayCastL
@onready var head_raycast_m: RayCast2D = $Body/Head/HeadRayCastM
@onready var head_raycast_r: RayCast2D = $Body/Head/HeadRayCastR

@onready var detection_area: Area2D = $DetectionArea
@onready var hurt_area: Area2D = $Body/Head/HurtBox

@onready var detection_timer: Timer = $DetectionTimer
@onready var chase_end_timer: Timer = $ChaseEndTimer
@onready var chase_wait_timer: Timer = $ChaseWaitTimer
@onready var patrol_walk_timer: Timer = $PatrolWalkTimer

@onready var head_bone: Bone2D = $Skeleton/Root/Head

var sm: SpiderStateMachine

signal player_hit

func _ready() -> void:
	sm = SpiderStateMachine.new(self)
	look_at_target_default = look_at_target.position
	
	player_hit.connect(get_tree().get_first_node_in_group("scene_manager").end_game)

func _process(delta: float) -> void:
	sm.resolve(delta)

func _physics_process(delta: float) -> void:
	sm.physics(delta)

	var avg_left := (fl_leg.global_position + ml_leg.global_position + bl_leg.global_position) / 3
	var avg_right := (fr_leg.global_position + mr_leg.global_position + br_leg.global_position) / 3

	var diff = avg_left.angle_to_point(avg_right)
	global_rotation = diff
	
	if sm.current_state == SpiderAttack:
		return

	var hit_point_l := head_raycast_l.get_collision_point()
	var hit_point_r := head_raycast_r.get_collision_point()
	if head_raycast_l.is_colliding() || head_raycast_r.is_colliding():
		var dist: float
		var dir: Vector2
		if head_raycast_l.is_colliding() && head_raycast_r.is_colliding():
			dist = minf(head_raycast_l.global_position.distance_to(hit_point_l), head_raycast_r.global_position.distance_to(hit_point_r))
			dir = (hit_point_l - head_raycast_l.global_position).normalized()
		elif head_raycast_l.is_colliding() && !head_raycast_r.is_colliding():
			dist = head_raycast_l.global_position.distance_to(hit_point_l)
			dir = (hit_point_l - head_raycast_l.global_position).normalized()
		else:
			dist = head_raycast_r.global_position.distance_to(hit_point_r)
			dir = (hit_point_r - head_raycast_r.global_position).normalized()
		
		if dist > 70.0:
			global_position = global_position.move_toward(global_position + dir * dist, 50.0 * delta)
		if dist < 50.0:
			var mult = 1 - (dist / 40.0)
			global_position = global_position.move_toward(global_position - dir * dist, 100.0 * delta + 50.0 * mult * delta)


func _on_detection_area_body_entered(body: Node2D) -> void:
	if !player:
		player = body

	chase_end_timer.stop()
	detection_timer.start()

func _on_detection_area_body_exited(_body: Node2D) -> void:
	detection_timer.stop()
	chase_end_timer.start()

func _on_detection_timer_timeout() -> void:
	sm.change_state(sm.alert)
	pass

func _on_chase_end_timer_timeout() -> void:
	sm.change_state(sm.patrol)
	pass

func _on_hurt_box_body_entered(body: Node2D) -> void:
	player_hit.emit()

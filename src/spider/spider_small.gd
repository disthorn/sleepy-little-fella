extends Node2D
class_name SpiderSmall

@export var move_speed := 5.0 
var step_distance := 30.0

var player: CharacterBody2D

@onready var fl_leg: Marker2D = $Legs/LegFront_L/IkTarget
@onready var ml_leg: Marker2D = $Legs/LegMid_L/IkTarget

@onready var fr_leg: Marker2D = $Legs/LegFront_R/IkTarget
@onready var mr_leg: Marker2D = $Legs/LegMid_R/IkTarget

@onready var head_raycast_l: RayCast2D = $Body/Body/HeadRayCastL
@onready var head_raycast_m: RayCast2D = $Body/Body/HeadRayCastM
@onready var head_raycast_r: RayCast2D = $Body/Body/HeadRayCastR

var is_moving := false

var dir := 1

func _ready() -> void:
	move()

func _physics_process(delta: float) -> void:
	var avg_left := (fl_leg.global_position + ml_leg.global_position) * 0.5
	var avg_right := (fr_leg.global_position + mr_leg.global_position) * 0.5

	var diff = avg_left.angle_to_point(avg_right)
	global_rotation = diff
	
	var hit_point_l := head_raycast_l.get_collision_point()
	var hit_point_r := head_raycast_r.get_collision_point()
	if head_raycast_l.is_colliding() || head_raycast_r.is_colliding():
		var dist: float
		var d: Vector2
		if head_raycast_l.is_colliding() && head_raycast_r.is_colliding():
			dist = minf(head_raycast_l.global_position.distance_to(hit_point_l), head_raycast_r.global_position.distance_to(hit_point_r))
			d = (hit_point_l - head_raycast_l.global_position).normalized()
		elif head_raycast_l.is_colliding() && !head_raycast_r.is_colliding():
			dist = head_raycast_l.global_position.distance_to(hit_point_l)
			d = (hit_point_l - head_raycast_l.global_position).normalized()
		else:
			dist = head_raycast_r.global_position.distance_to(hit_point_r)
			d = (hit_point_r - head_raycast_r.global_position).normalized()

		if dist > 20.0:
			global_position = global_position.move_toward(global_position + d * dist, 50.0 * delta)
		if dist < 15.0:
			var mult = 1 - (dist / 40.0)
			global_position = global_position.move_toward(global_position - d * dist, 100.0 * delta + 50.0 * mult * delta)

	if !is_moving:
		return

	var forward = Vector2(cos(rotation), sin(rotation))
	position += forward * dir * move_speed * delta

func move() -> void:
	dir = randi_range(0, 1)
	if dir == 0:
		dir = -1

	var tween = get_tree().create_tween()
	tween.tween_callback(func(): is_moving = true).set_delay(randf_range(6.0, 10.0))
	tween.tween_callback(func(): is_moving = false).set_delay(randf_range(2.0, 4.0))
	tween.tween_callback(move)

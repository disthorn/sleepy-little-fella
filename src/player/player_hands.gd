class_name PlayerHands
extends Node2D

@export var step_distance := 10.0

@onready var l_foot: PlayerIkTarget = $LFoot
@onready var r_foot: PlayerIkTarget = $RFoot
@onready var l_hand: PlayerIkTarget = $LHand
@onready var r_hand: PlayerIkTarget = $RHand

@onready var l_foot_pos := l_foot.position
@onready var r_foot_pos := r_foot.position
@onready var l_hand_pos := l_hand.position
@onready var r_hand_pos := r_hand.position

var horiz := false

var slide := false

var input := Vector2.ZERO

func _physics_process(delta: float) -> void:
	if slide:
		l_hand.slide(delta)
		r_hand.slide(delta)
		l_foot.slide(delta)
		r_foot.slide(delta)
		return

	if !input:
		return

	if !l_foot.is_stepping:
		if !r_foot.is_stepping && l_foot.can_step:
			if abs(l_foot.global_position.distance_to(l_foot.target.global_position)) > step_distance:
				if horiz:
					l_hand.step()
					l_foot.step()
				else:
					r_hand.step()
					l_foot.step()
	if !r_foot.is_stepping:
		if !l_foot.is_stepping && r_foot.can_step:
			if abs(r_foot.global_position.distance_to(r_foot.target.global_position)) > step_distance:
				if horiz:
					r_hand.step()
					r_foot.step()
				else:
					l_hand.step()
					r_foot.step()

func reset() -> void:
	l_foot.position = l_foot_pos
	r_foot.position = r_foot_pos
	l_hand.position = l_hand_pos
	r_hand.position = r_hand_pos

	cast_ray(l_foot, r_foot)
	cast_ray(l_hand, r_hand)
	cast_ray(r_foot, l_foot)
	cast_ray(r_hand, l_hand)

func cast_ray(hand: PlayerIkTarget, opposite: PlayerIkTarget) -> void:
	if !hand.is_on_wall(hand.global_position):
		hand.ray.target_position = hand.ray.to_local(opposite.global_position)
		hand.ray.force_raycast_update()
		if hand.ray.is_colliding():
			hand.global_position = hand.ray.get_collision_point() - hand.ray.get_collision_normal()

func start_climbing() -> void:
	l_foot.is_climbing = true
	r_foot.is_climbing = true
	l_hand.is_climbing = true
	r_hand.is_climbing = true

func stop_climbing() -> void:
	l_foot.is_climbing = false
	r_foot.is_climbing = false
	l_hand.is_climbing = false
	r_hand.is_climbing = false

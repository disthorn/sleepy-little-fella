extends Node2D

@export var move_speed := 5.0
@export var ground_offset := 0.5

@onready var look_at_target: Marker2D = $LookAtTarget

var player: CharacterBody2D

@onready var fl_leg: Marker2D = $Legs/LegFront_L/IkTarget
@onready var ml_leg: Marker2D = $Legs/LegMid_L/IkTarget
@onready var bl_leg: Marker2D = $Legs/LegBack_L/IkTarget

@onready var fr_leg: Marker2D = $Legs/LegFront_R/IkTarget
@onready var mr_leg: Marker2D = $Legs/LegMid_R/IkTarget
@onready var br_leg: Marker2D = $Legs/LegBack_R/IkTarget

@onready var head_raycast: RayCast2D = $HeadRaycast

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if player == null:
		player = get_tree().get_first_node_in_group("player")
		return
		
	look_at_target.global_position = player.global_position

func _physics_process(delta: float) -> void:
	var avg_left := (fl_leg.global_position + ml_leg.global_position + bl_leg.global_position) / 3
	var avg_right := (fr_leg.global_position + mr_leg.global_position + br_leg.global_position) / 3

	var diff = avg_left.angle_to_point(avg_right)
	global_rotation = diff
	
	var hit_point := head_raycast.get_collision_point()
	if hit_point:
		var dist = head_raycast.global_position.distance_to(hit_point)
		var dir = (hit_point - head_raycast.global_position).normalized()
		if dist > 150.0:
			global_position = global_position.lerp(global_position + dir * dist, delta)
		if dist < 100.0:
			global_position = global_position.lerp(global_position - dir * dist, delta)

	move(delta)

func move(delta: float) -> void:
	# TODO: Spider AI: Move towards left or right wall for a duration, stand still for a duration, repeat
	# if player gets close enough, move towards player
	# pass
	var dir = Input.get_axis("left", "right")
	var forward = Vector2(cos(rotation), sin(rotation))
	
	if dir != 0:
		var bob_speed: float = 15.0
		var bob_amount: float = 30.0
		var up = Vector2(-sin(rotation), cos(rotation))
		position += up * sin(Time.get_ticks_msec() * 0.001 * bob_speed) * bob_amount * delta
	
	position += forward * dir * move_speed * delta

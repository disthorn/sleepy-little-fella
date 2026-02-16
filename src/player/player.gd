class_name Player
extends CharacterBody2D

var input: Vector2
var sm: PlayerStateMachine
@onready var state_label: Label = $StateLabel

@onready var collider: CollisionShape2D = $Collider
@onready var buffer_timer: Timer = $BufferTimer
@onready var coyote_timer: Timer = $CoyoteTimer

var stats: Stats = Stats.new()
var ledge: LedgeTouch = LedgeTouch.new()

var gravity: float
var max_jump_vel: float
var min_jump_vel: float

var dir: int

var curr_y_vel: float

func _ready() -> void:
	sm = PlayerStateMachine.new()
	add_child(sm)

	gravity = 2.0 * stats.max_jump_height / pow(stats.jump_time, 2.0);
	max_jump_vel = 2.0 * stats.max_jump_height / stats.jump_time;
	min_jump_vel = sqrt(2.0 * gravity * stats.min_jump_height);

func _process(delta: float) -> void:
	state_label.text = sm.current_state.name

	if Input.is_action_just_pressed("jump"):
		buffer_timer.start()

	input.x = Input.get_axis("left", "right")
	input.y = Input.get_axis("up", "down")

	sm.resolve(delta)

func _physics_process(delta: float) -> void:
	check_ledge()
	sm.physics(delta)

	if velocity.y >= 0.0:
		collider.disabled = false

	move_and_slide()

func handle_gravity(delta: float) -> void:
	var prev_y_vel := curr_y_vel

	var multiplier = 1.0
	if is_on_ceiling() && curr_y_vel < 0.0:
		multiplier = 1.25
	else:
		if curr_y_vel >= 0.0:
			if curr_y_vel <= 32.0:
				multiplier = 0.5
			else:
				multiplier = 1.25
	
	curr_y_vel = curr_y_vel + gravity * delta * multiplier
	var target = (prev_y_vel + curr_y_vel) * 0.5
	velocity.y = minf(target, 480.0)

func check_ledge() -> void:
	for i in range(2):
		var from = position + Vector2(0.0, -12.0 + i * 4.0)
		var to = position + Vector2(dir * 10.0, -12.0 + i * 4.0)
		var result = get_world_2d().direct_space_state.intersect_ray(
			PhysicsRayQueryParameters2D.create(from, to, 1, [get_rid()]))
		get_ledge_result(result.is_empty(), i)

func get_ledge_result(empty: bool, i: int) -> void:
	if !empty:
		if i == 0:
			ledge.upper = true
			return
		ledge.lower = true
		return
	
	if i == 0:
		ledge.upper = false
		return

	ledge.lower = false

func get_ledge_pos() -> Vector2:
	var pos = Vector2.INF
	var offset = Vector2(dir * -8.0, 12.0)

	var i = 0.0
	while true:
		if i > 50.0:
			break
		var from = position + Vector2(0.0, -4.0 - i)
		var to = position + Vector2(dir * 32.0, -4.0 - i)
		var result = get_world_2d().direct_space_state.intersect_ray(
			PhysicsRayQueryParameters2D.create(from, to, 1, [get_rid()]))
		if result.is_empty():
			break
		var r_pos: Vector2 = result.get("position")
		pos = r_pos + offset
		i += 0.5
	return pos

class LedgeTouch:
	var upper: bool
	var lower: bool

class Stats:
	var speed := 50.0
	var accel := 30.0
	var air_accel := 10.0
	var decel := 20.0

	var max_jump_height := 24.0
	var min_jump_height := 4.0
	var jump_time := 0.3

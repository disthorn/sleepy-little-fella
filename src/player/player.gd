class_name Player
extends CharacterBody2D

var input: Vector2
var sm: PlayerStateMachine

@export var foot_dust: PackedScene
@export var jump_dust: PackedScene

@onready var climb_area: Area2D = $ClimbArea
@onready var collider: CollisionShape2D = $Collider
@onready var buffer_timer: Timer = $BufferTimer
@onready var coyote_timer: Timer = $CoyoteTimer

@onready var foot_pos: Node2D = $FootPos

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
var anim_finished := false

@onready var audio: PlayerAudio = $Audio

var stats: Stats = Stats.new()
var ledge: LedgeTouch = LedgeTouch.new()

var gravity: float
var max_jump_vel: float
var min_jump_vel: float

var dir: int

var curr_y_vel: float

var should_climb := false

signal climb_step

func _ready() -> void:
	sm = PlayerStateMachine.new(self)

	warmup_particles()

	gravity = 2.0 * stats.max_jump_height / pow(stats.jump_time, 2.0);
	max_jump_vel = 2.0 * stats.max_jump_height / stats.jump_time;
	min_jump_vel = sqrt(2.0 * gravity * stats.min_jump_height);

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("jump"):
		buffer_timer.start()

	input.x = Input.get_axis("left", "right")
	input.y = Input.get_axis("up", "down")

	if Input.is_action_pressed("climb"):
		if climb_area.monitoring:
			should_climb = climb_area.has_overlapping_bodies()
		else:
			climb_area.monitoring = true
			climb_area.monitorable = true
	else:
		if climb_area.monitoring:
			climb_area.monitoring = false
			climb_area.monitorable = false
		should_climb = false

	sm.resolve(delta)

	match dir:
		-1:
			anim.flip_h = true
		1:
			anim.flip_h = false

func _physics_process(delta: float) -> void:
	check_ledge()
	sm.physics(delta)

	if velocity.y >= 0.0:
		if collider.disabled:
			collider.set_deferred("disabled", false)
			fix_overlap()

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
		var to = position + Vector2(dir * 7.0, -12.0 + i * 4.0)
		var result = get_world_2d().direct_space_state.intersect_ray(
			PhysicsRayQueryParameters2D.create(from, to, 1, [get_rid()]))
		get_ledge_result(result, i)

func get_ledge_result(result: Dictionary, i: int) -> void:
	if !result.is_empty():
		if result.get("normal").abs().x != 1.0:
			return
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
	var offset = Vector2(dir * -6.0, 12.0)

	var i = 0.0
	while true:
		if i > 50.0:
			break
		var from = position + Vector2(0.0, -4.0 - i)
		var to = position + Vector2(dir * 7.0, -4.0 - i)
		var result = get_world_2d().direct_space_state.intersect_ray(
			PhysicsRayQueryParameters2D.create(from, to, 1, [get_rid()]))
		if result.is_empty() || result.get("normal").abs().x != 1.0:
			break
		var r_pos: Vector2 = result.get("position")
		pos = r_pos + offset
		i += 0.5
	return pos

func fix_overlap() -> void:
	var final_pos: Vector2

	var first_hit := Vector2.INF
	for i in range(-9, 9):
		var params = PhysicsPointQueryParameters2D.new()
		params.position = position + Vector2(i, 12.0)
		params.collision_mask = 1
		params.exclude = [get_rid()]
		var result = get_world_2d().direct_space_state.intersect_point(params)
		if !result.is_empty():
			first_hit = params.position
			break

	if first_hit == Vector2.INF:
		return

	var i = 0.0
	while true:
		if i > 25.0:
			return
		var params = PhysicsPointQueryParameters2D.new()
		params.position = first_hit - Vector2(0.0, i)
		params.collision_mask = 1
		params.exclude = [get_rid()]
		var result = get_world_2d().direct_space_state.intersect_point(params)
		if !result.is_empty():
			final_pos = params.position
			i += 0.5
		else:
			break
	position.y = final_pos.y - 12.0

class LedgeTouch:
	var upper: bool
	var lower: bool

class Stats:
	var speed := 50.0
	var accel := 30.0
	var air_accel := 10.0
	var decel := 20.0

	var max_jump_height := 32.0
	var min_jump_height := 4.0
	var jump_time := 0.35

	var climb_speed := 20.0


func _on_animated_sprite_2d_frame_changed() -> void:
	if anim.animation == "jump":
		if anim.frame == 2:
			if curr_y_vel < 10.0:
				anim.speed_scale = 0.0
				anim.frame = 2
	elif anim.animation == "run":
		if anim.frame == 1 || anim.frame == 7:
			step()


func _on_animated_sprite_2d_animation_finished() -> void:
	anim_finished = true

func _on_animated_sprite_2d_animation_changed() -> void:
	anim_finished = false

func _on_l_hand_stepped() -> void:
	climb_step.emit()
	
func _on_r_hand_stepped() -> void:
	climb_step.emit()

func step():
	audio.play_footstep()

	var node: GPUParticles2D = foot_dust.instantiate()
	get_node("InstParticles").add_child(node)
	node.global_position = global_position + Vector2(foot_pos.position.x * dir, foot_pos.position.y)

	var result = get_world_2d().direct_space_state.intersect_ray(
		PhysicsRayQueryParameters2D.create(node.global_position - Vector2(0.0, 2.0), node.global_position + Vector2(0.0, 50.0), 1, [get_rid()]))
	if result:
		node.global_position = result.get("position")

	node.emitting = true

func warmup_particles():
	var a: GPUParticles2D = foot_dust.instantiate()
	add_child(a)
	a.global_position = Vector2(8000.0, 8000.0)
	a.emitting = true

	var b: GPUParticles2D = jump_dust.instantiate()
	add_child(b)
	b.global_position = Vector2(8000.0, 8000.0)
	b.emitting = true

func clear_particles():
	for node in get_node("InstParticles").get_children():
		node.queue_free()

extends CharacterBody2D

var input: Vector2
var state: State

enum State { IDLE, MOVE, IN_AIR }

func _process(delta: float) -> void:
	input.x = Input.get_axis("left", "right")
	input.y = Input.get_axis("up", "down")

	if abs(input.x) < 0.1:
		state = State.IDLE
	else: 
		state = State.MOVE

func _physics_process(delta: float) -> void:
	move_and_slide()

func resolve_state() -> void:
	match state:
		State.IDLE:
			pass
		State.MOVE:
			pass
		State.IN_AIR:
			pass
	pass

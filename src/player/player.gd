class_name Player
extends CharacterBody2D

var input: Vector2
var sm: PlayerStateMachine
@onready var state_label: Label = $StateLabel

func _ready() -> void:
	sm = PlayerStateMachine.new(self)
	add_child(sm)
	pass

func _process(delta: float) -> void:
	state_label.text = sm.current_state.name

	input.x = Input.get_axis("left", "right")
	input.y = Input.get_axis("up", "down")

	sm.resolve(delta)

func _physics_process(delta: float) -> void:
	sm.physics(delta)

	move_and_slide()

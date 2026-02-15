extends Node
class_name PlayerStateMachine

var player: Player

var current_state: PlayerState

var idle_state: PlayerIdle
var move_state: PlayerMove

func _init(_player: Player) -> void:
	player = _player
	name = 'StateMachine'

func _ready() -> void:
	idle_state = PlayerIdle.new()
	add_child(idle_state)
	move_state = PlayerMove.new()
	add_child(move_state)

	current_state = idle_state
	current_state.enter()

func resolve(delta: float) -> void:
	current_state.resolve(delta)

func physics(delta: float) -> void:
	current_state.physics(delta)

func change_state(new_state: PlayerState) -> void:
	current_state.exit()
	current_state = new_state
	current_state.enter()

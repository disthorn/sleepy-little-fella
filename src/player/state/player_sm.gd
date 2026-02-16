extends Node
class_name PlayerStateMachine

var player: Player

var current_state: PlayerState

var idle_state: PlayerIdle
var move_state: PlayerMove
var in_air_state: PlayerInAir
var jump_state: PlayerJump
var ledge_state: PlayerLedge
var ledge_jump_state: PlayerLedgeJump

func _init() -> void:
	name = 'StateMachine'

func _ready() -> void:
	player = get_parent()

	idle_state = PlayerIdle.new()
	add_child(idle_state)
	move_state = PlayerMove.new()
	add_child(move_state)
	in_air_state = PlayerInAir.new()
	add_child(in_air_state)
	jump_state = PlayerJump.new()
	add_child(jump_state)
	ledge_state = PlayerLedge.new()
	add_child(ledge_state)
	ledge_jump_state = PlayerLedgeJump.new()
	add_child(ledge_jump_state)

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

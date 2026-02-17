extends Node
class_name PlayerStateMachine

var player: Player

var current_state: PlayerState
var last_state: PlayerState

var idle: PlayerIdle
var move: PlayerMove
var in_air: PlayerInAir
var jump: PlayerJump
var ledge: PlayerLedge
var ledge_jump: PlayerLedgeJump
var climb: PlayerClimb
var climb_slide: PlayerClimbSlide

func _init() -> void:
	name = 'StateMachine'

func _ready() -> void:
	player = get_parent()

	idle = add_state(PlayerIdle.new())
	move = add_state(PlayerMove.new())
	in_air = add_state(PlayerInAir.new())
	jump = add_state(PlayerJump.new())
	ledge = add_state(PlayerLedge.new())
	ledge_jump = add_state(PlayerLedgeJump.new())
	climb = add_state(PlayerClimb.new())
	climb_slide = add_state(PlayerClimbSlide.new())

	current_state = idle
	current_state.enter()

func add_state(state: PlayerState) -> PlayerState:
	add_child(state)
	return state

func resolve(delta: float) -> void:
	current_state.resolve(delta)

func physics(delta: float) -> void:
	current_state.physics(delta)

func change_state(new_state: PlayerState) -> void:
	current_state.exit()
	last_state = current_state
	current_state = new_state
	current_state.enter()

class_name PlayerStateMachine

var player: Player

var prevent_change: bool

var current_state: PlayerState
var last_state: PlayerState

var idle: PlayerIdle
var move: PlayerMove
var in_air: PlayerInAir
var jump: PlayerJump
var land: PlayerLand
var ledge: PlayerLedge
var ledge_jump: PlayerLedgeJump
var climb: PlayerClimb
var climb_slide: PlayerClimbSlide
var sleep: PlayerSleep

func _init(_player: Player) -> void:
	player = _player

	idle = PlayerIdle.new(self)
	move = PlayerMove.new(self)
	in_air = PlayerInAir.new(self)
	jump = PlayerJump.new(self)
	land = PlayerLand.new(self)
	ledge = PlayerLedge.new(self)
	ledge_jump = PlayerLedgeJump.new(self)
	climb = PlayerClimb.new(self)
	climb_slide = PlayerClimbSlide.new(self)
	sleep = PlayerSleep.new(self)

	current_state = sleep
	current_state.enter()

func resolve(delta: float) -> void:
	current_state.resolve(delta)

func physics(delta: float) -> void:
	current_state.physics(delta)

func change_state(new_state: PlayerState) -> void:
	if prevent_change:
		return

	current_state.exit()
	last_state = current_state
	current_state = new_state
	current_state.enter()

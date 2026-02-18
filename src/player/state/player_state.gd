class_name PlayerState

var player: Player
var sm: PlayerStateMachine
var name: String

func _init(_sm: PlayerStateMachine) -> void:
	sm = _sm
	player = sm.player

func enter() -> void:
	pass

func resolve(_delta: float) -> void:
	pass

func physics(_delta: float) -> void:
	pass

func exit() -> void:
	pass

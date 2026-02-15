extends Node
class_name PlayerState

var player: Player
var sm: PlayerStateMachine

func _ready() -> void:
	sm = get_parent()
	player = sm.get_parent()

func enter() -> void:
	pass

func resolve(delta: float) -> void:
	pass

func physics(delta: float) -> void:
	pass

func exit() -> void:
	pass

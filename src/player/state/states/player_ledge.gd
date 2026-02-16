extends PlayerState
class_name PlayerLedge

func _init() -> void:
	name = 'Ledge'

func resolve(delta: float) -> void:
	super.resolve(delta)

func physics(delta: float) -> void:
	pass

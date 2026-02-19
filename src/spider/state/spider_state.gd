class_name SpiderState

var spider: Spider
var sm: SpiderStateMachine
var name: String

func _init(_sm: SpiderStateMachine) -> void:
	sm = _sm
	spider = sm.spider

func enter() -> void:
	pass

func resolve(_delta: float) -> void:
	pass

func physics(_delta: float) -> void:
	pass

func exit() -> void:
	pass

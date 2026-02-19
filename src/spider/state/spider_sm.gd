class_name SpiderStateMachine

var spider: Spider

var patrol: SpiderPatrol
var alert: SpiderAlert
var attack: SpiderAttack

var current_state: SpiderState

func _init(_spider: Spider) -> void:
	spider = _spider

	patrol = SpiderPatrol.new(self)
	alert = SpiderAlert.new(self)
	attack = SpiderAttack.new(self)

	current_state = patrol
	current_state.enter()

func resolve(delta: float) -> void:
	current_state.resolve(delta)

func physics(delta: float) -> void:
	current_state.physics(delta)

func change_state(new_state: SpiderState) -> void:
	if current_state == new_state:
		return

	current_state.exit()
	current_state = new_state
	current_state.enter()

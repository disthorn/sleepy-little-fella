extends Node2D

@onready var viewport := $SubViewportContainer/SubViewport

func _ready() -> void:
	for child in get_tree().get_root().get_children():
		if child == self:
			continue
		child.reparent.call_deferred(viewport)

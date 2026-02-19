@tool
extends Node2D

@onready var head: Sprite2D = $Head
@onready var body: Sprite2D = $Body

@export var root_bone: Bone2D
@export var head_bone: Bone2D

func _physics_process(_delta: float) -> void:
	head.global_position = head_bone.global_position
	head.global_rotation = head_bone.global_rotation

	body.global_position = root_bone.global_position
	body.global_rotation = root_bone.global_rotation

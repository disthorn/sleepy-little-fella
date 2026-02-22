extends Node

@onready var player1: AudioStreamPlayer = $Music1
@onready var player2: AudioStreamPlayer = $Music2

@export var stream: AudioStream

func _ready() -> void:
	player1.stream = stream
	player1.volume_linear = 0.0
	var tween = get_tree().create_tween()
	tween.tween_property(player1, "volume_linear", 1.0, 5.0).set_ease(Tween.EaseType.EASE_IN)
	player1.play()

func fade_out() -> void:
	var tween = get_tree().create_tween()
	tween.tween_property(player1, "volume_linear", 1.0, 5.0).set_ease(Tween.EaseType.EASE_IN)
	player1.play()

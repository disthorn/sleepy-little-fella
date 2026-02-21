extends Node

@onready var player1: AudioStreamPlayer = $Music1
@onready var player2: AudioStreamPlayer = $Music2

@export var test1: AudioStreamOggVorbis
@export var test2: AudioStreamOggVorbis

var current_music: Music

func _ready() -> void:
	# if !current_music:
	# 	current_music = get_tree().get_first_node_in_group("music")

	pass
	# player1.stream = test1
	# player1.volume_linear = 0.0
	# var tween = get_tree().create_tween()
	# tween.tween_property(player1, "volume_linear", 1.0, 5.0).set_ease(Tween.EaseType.EASE_IN)
	# player1.play()
	# player2.stream_paused = true

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		test()

func test():
	if player1.stream_paused:
		player1.stream = test1
		player1.play()
		var tween = get_tree().create_tween()
		tween.tween_property(player2, "volume_linear", 0.0, 5.0).set_ease(Tween.EaseType.EASE_OUT).set_trans(Tween.TransitionType.TRANS_QUINT)
		tween.tween_callback(func(): player2.stream_paused = true)
		tween.tween_property(player1, "volume_linear", 1.0, 5.0).set_ease(Tween.EaseType.EASE_IN).set_trans(Tween.TransitionType.TRANS_QUINT)
	else:
		player2.stream = test2
		player2.play()
		var tween = get_tree().create_tween()
		tween.tween_property(player1, "volume_linear", 0.0, 5.0).set_ease(Tween.EaseType.EASE_OUT).set_trans(Tween.TransitionType.TRANS_QUINT)
		tween.tween_callback(func(): player1.stream_paused = true)
		tween.tween_property(player2, "volume_linear", 1.0, 5.0).set_ease(Tween.EaseType.EASE_IN).set_trans(Tween.TransitionType.TRANS_QUINT)

func queue_next_song() -> void:
	if player1.stream_paused:
		player1.stream = current_music.stream
		player1.play()
		var tween = get_tree().create_tween()
		tween.tween_property(player2, "volume_linear", 0.0, 3.0).set_ease(Tween.EaseType.EASE_IN).set_trans(Tween.TransitionType.TRANS_QUINT)
		tween.tween_callback(func(): player2.stream_paused = true)
		tween.tween_property(player1, "volume_linear", 1.0, 5.0).set_ease(Tween.EaseType.EASE_IN).set_trans(Tween.TransitionType.TRANS_QUINT)
	else:
		player2.stream = current_music.stream
		player2.play()
		var tween = get_tree().create_tween()
		tween.tween_property(player1, "volume_linear", 0.0, 3.0).set_ease(Tween.EaseType.EASE_IN).set_trans(Tween.TransitionType.TRANS_QUINT)
		tween.tween_callback(func(): player1.stream_paused = true)
		tween.tween_property(player2, "volume_linear", 1.0, 5.0).set_ease(Tween.EaseType.EASE_IN).set_trans(Tween.TransitionType.TRANS_QUINT)

func _on_scene_changed() -> void:
	current_music = get_tree().get_first_node_in_group("music")
	queue_next_song()

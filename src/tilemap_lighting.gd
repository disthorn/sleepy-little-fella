extends CanvasItem

func _process(_delta):
	if !get_viewport().get_camera_2d():
		return
	
	material.set_shader_parameter("camera_pos", get_viewport().get_camera_2d().get_screen_center_position())
	material.set_shader_parameter("screen_size", get_viewport_rect().size)

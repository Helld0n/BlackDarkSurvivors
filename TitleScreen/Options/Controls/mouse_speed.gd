extends Node

var mouse_speed : float = 1.0

func _ready():
	mouse_speed = ProjectSettings.get_setting("mouse_speed", 1.0)
	
func set_speed(value: float):
	mouse_speed = value
	ProjectSettings.set_setting("mouse_speed", value)
	ProjectSettings.save()
	

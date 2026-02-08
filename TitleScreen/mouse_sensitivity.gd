extends HSlider

@export var mouse_speed_mode: NodePath

func _ready():
	value = MouseSpeed.mouse_speed
	connect("value_changed", Callable(self, "_on_value_changed"))
	
func _on_value_changed(new_value: float):
	MouseSpeed.set_speed(new_value)

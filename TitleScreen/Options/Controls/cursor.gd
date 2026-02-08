extends Node2D

@onready var cursor = $Sprite2D

func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
	cursor.global_position = get_global_mouse_position()
	
func _process(delta):
	var target_pos = get_global_mouse_position()
	cursor.global_position = cursor.global_position.lerp(
		target_pos,
		MouseSpeed.mouse_speed * delta * 50.0
	)
	if get_tree().paused or is_in_menu():
		cursor.visible = true
	else:
		cursor.visible = false
		
func is_in_menu() -> bool:
	return get_tree().current_scene is Control

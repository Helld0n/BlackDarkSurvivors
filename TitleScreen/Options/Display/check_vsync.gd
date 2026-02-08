extends CheckBox

@onready var vsync_checkbox = get_node("%check_vsync")

func _ready():
	vsync_checkbox.toggled.connect(_on_vsync_toggled)
	vsync_checkbox.button_pressed = DisplayServer.window_get_vsync_mode() != DisplayServer.VSYNC_DISABLED
	
func _on_vsync_toggled(enabled: bool):
	DisplayServer.window_set_vsync_mode((DisplayServer.VSYNC_ENABLED if enabled else DisplayServer.VSYNC_DISABLED))

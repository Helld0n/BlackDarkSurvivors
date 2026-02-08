extends OptionButton

const RESOLUTIONS = [
	Vector2i(640, 360),
	Vector2i(1280, 720),
	Vector2i(1920, 1080),
	Vector2i(2560, 1440),
	Vector2i(3840, 2160)
]

var current_monitor := 0

func _ready():
	clear()
	for res in RESOLUTIONS:
		add_item("%d x %d" % [res.x, res.y])
		
	load_settings()
	
	item_selected.connect(_on_resolution_selected)
	get_window().close_requested.connect(save_settings)
	
func load_settings():
	var current_ovveride = Vector2i(
		ProjectSettings.get_setting("display/window/size/window_width_override"),
		ProjectSettings.get_setting("display/window/size/window_height_override")
	)
	
	for i in RESOLUTIONS.size():
		if RESOLUTIONS[i] == current_ovveride:
			select(i)
			break
			
	current_monitor = ProjectSettings.get_setting("display/window/monitor", 0)
	
func save_settings():
	ProjectSettings.set_setting("display/window/monitor", current_monitor)
	ProjectSettings.save()
	
func _on_resolution_selected(index: int):
	if index >= 0 and index < RESOLUTIONS.size():
		var resolition = RESOLUTIONS[index]
		var window = get_window()
		
		var screen_size = DisplayServer.screen_get_size(current_monitor)
		var screen_pos = DisplayServer.screen_get_position(current_monitor)
		
		ProjectSettings.set_setting("display/window/size/window_width_override", resolition.x)
		ProjectSettings.set_setting("display/window/size/window_height_override", resolition.y)
		
		window.size = resolition
		window.position = screen_pos + (screen_size - resolition) / 2
		
		DisplayServer.window_set_current_screen(current_monitor)
		
		print("Установлено разрешениеЖ %s на мониторе %d" % [resolition, current_monitor])
		
func _input(event):
	if event is InputEventKey and event.pressed:
		if event.keycode == KEY_M:
			current_monitor = (current_monitor + 1) % DisplayServer.get_screen_count()
			_on_resolution_selected(selected)
			save_settings()
		
		
	

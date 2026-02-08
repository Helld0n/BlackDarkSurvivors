extends OptionButton

func _ready():
	update_device_list()
	select_current_device()
	item_selected.connect(_on_item_selected)

func update_device_list():
	clear()
	for device in AudioServer.get_output_device_list():
		add_item(device)
	
func select_current_device():
	var current = AudioServer.get_output_device()
	for i in get_item_count():
		if get_item_text(i) == current:
			select(i)
			break

func _on_item_selected(index: int):
	AudioServer.set_output_device(get_item_text(index))

extends Control

@onready var label = get_node("%lbl_hotkey")
@onready var button = get_node("%btn_hotkey")

@export var action_name: String = "left"

func _ready() -> void:
	set_process_unhandled_key_input(false)
	set_action_name()
	load_keybinds()
	
func set_action_name() -> void:
	
	match action_name:
		"left":
			label.text = "Move Left"
		"right":
			label.text = "Move Right"
		"up":
			label.text = "Move Up"
		"down":
			label.text = "Move Down"
		_:
			label.text = "Unassigned"

func set_text_for_key() -> void:
	var action_events = InputMap.action_get_events(action_name)
	print(action_events)
	
	var action_event = action_events[0]
	var action_keycode = OS.get_keycode_string(action_event.physical_keycode)
	
	button.text = "%s" % action_keycode
	
func _on_btn_hotkey_toggled(toggled_on: bool) -> void:
	if toggled_on:
		button.text = "Press key"
		set_process_unhandled_key_input(toggled_on)
		
		for i in get_tree().get_nodes_in_group("hotkey"):
			if i.action_name != self.action_name:
				i.button.toggle_mode = false
				i.set_process_unhandled_key_input(false)
				
	else:
		for i in get_tree().get_nodes_in_group("hotkey"):
			if i.action_name != self.action_name:
				i.button.toggle_mode = true
				i.set_process_unhandled_key_input(false)
				
		set_text_for_key()
		
func _unhandled_key_input(event: InputEvent) -> void:
	rebind_action_key(event)
	button.button_pressed = false
	
func rebind_action_key(event: InputEventKey) -> void:
	InputMap.action_erase_events(action_name)
	InputMap.action_add_event(action_name, event)
	
	ProjectSettings.set_setting("keybinds/%s" % action_name, event.physical_keycode)
	ProjectSettings.save()
	
	set_process_unhandled_key_input(false)
	set_text_for_key()
	set_action_name()
	
func load_keybinds() -> void:
	for action in ["left", "right", "up", "down"]:
		var saved_key =  ProjectSettings.get_setting("keybinds/%s" % action, -1)
		
		if saved_key != -1:
			var event = InputEventKey.new()
			event.physical_keycode = saved_key
			
			InputMap.action_erase_events(action)
			InputMap.action_add_event(action, event)
			
			set_text_for_key()

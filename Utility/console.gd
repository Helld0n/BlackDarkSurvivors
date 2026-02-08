#console.gd

extends CanvasLayer

@onready var console_output = $Panel/ScrollContainer/Label
@onready var input_field = $Panel/LineEdit
@onready var scroll = $Panel/ScrollContainer

@onready var player = get_tree().get_first_node_in_group("player")
@onready var gui_manager = get_parent().get_node("GUIManager")

var godspeed_active = false
var original_speed = 0
var original_collision_state = false

#FpsOptimisation
var update_timer: float 
var update_interval: float = 0.5

var commands = {
	"help": "Check all commands",
	"god": "Infinity HP",
	"fps": "Hide/Show FPS in game",
	"heal": "Full health restore",
	"kill": "End the game",
	"godspeed": "Make your character fast af",
	"xpboost": "Gain yourself 200 EXP"
}

func _process(delta: float) -> void:
	if  gui_manager.lbl_fps.visible:
		show_fps(delta)

func _ready() -> void:
	visible = false
	add_command("Start console... \n💨 For console scroll use Page Up / Page Down \n 💬 Type help for command list")
	
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("toggle_console"):
		get_viewport().set_input_as_handled()
		
		visible = !visible
		if visible:
			block_player_input(true)
			input_field.grab_focus()
			input_field.text = ""
		else:
			block_player_input(false)
			input_field.release_focus()
			
	if visible:
		if event.is_action_pressed("c_up"):
			scroll.scroll_vertical -= 20
			get_viewport().set_input_as_handled()
		elif event.is_action_pressed("c_down"):
			scroll.scroll_vertical += 20
			get_viewport().set_input_as_handled()
				
func block_player_input(block: bool):
	var player = get_tree().get_first_node_in_group("player")
	if player:
		# Отключаем обработку ввода
		player.set_process_input(!block)
		player.set_physics_process(!block)
		
func process_command(cmd: String):
	var args = cmd.strip_edges().split(" ", false)
	
	if args.size() == 0 or args[0].is_empty():
		return
	
	match args[0]:
		"help":
			show_help()
		"god":
			add_command("😎 God mode toggled")
			player.maxhp = 9999999
			player.hp = player.maxhp
		"fps":
			gui_manager.lbl_fps.visible = not gui_manager.lbl_fps.visible
			add_command("🔸 FPS display toggled")
			add_command("FPS: %s" % ["ON" if gui_manager.lbl_fps.visible else "OFF"])
		"heal":
			add_command("❤ Health restored")
			if player.hp < player.maxhp:
				player.hp = player.maxhp
		"kill":
			add_command("💀 Death \nWhat I've done? 🤔")
			player.death()
		"godspeed":
			godspeed_active = not godspeed_active
			
			if godspeed_active:
				original_speed = player.movement_speed
				original_collision_state = player.collision.disabled
				
				player.movement_speed += 500
				player.collision.disabled = true
				add_command("👻 Godspeed ON (Speed: %d, NoClip: ON)" % player.movement_speed)
			else:
				player.movement_speed = original_speed
				player.collision.disabled = original_collision_state
				add_command("👻 Godspeed OFF (Speed: %d, NoClip: OFF)" % player.movement_speed)
		"xpboost":
			add_command("🔴 Gain +200 XP (Kill 1 enemy)")
			player.experience += 200
		_:
			add_command("Error: Unknown command %s" % args[0])

func show_fps(delta: float):
	if not gui_manager.lbl_fps.visible:
		return
	
	var current_fps = Engine.get_frames_per_second()
	
	update_timer += delta
	if update_timer >= update_interval:
		update_timer = 0.0
		gui_manager.lbl_fps.text = str("FPS: ", current_fps)
	
	if current_fps < 30:
		gui_manager.lbl_fps.modulate = Color.RED
	elif current_fps < 60:
		gui_manager.lbl_fps.modulate = Color.YELLOW
	else:
		gui_manager.lbl_fps.modulate = Color.CORNSILK
	
func show_help():
	add_command("=== Available commands ===")
	for cmd in commands:
		var help_text = cmd + "  –  " + commands[cmd]
		add_command(help_text)
	add_command("===========================")
	
func add_command(text: String):
	console_output.text += "\n" + text
	# Ограничиваем количество строк (не более 100)
	var lines = console_output.text.split("\n", false)
	if lines.size() > 100:
		lines = lines.slice(lines.size() - 100, lines.size())
		console_output.text = "\n".join(lines)
	
	await get_tree().process_frame
	scroll.scroll_vertical = console_output.size.y

func _on_line_edit_text_submitted(new_text: String) -> void:
	if new_text.strip_edges().is_empty():
		return
	
	add_command("> " + new_text)
	process_command(new_text)
	input_field.clear()
	input_field.grab_focus()

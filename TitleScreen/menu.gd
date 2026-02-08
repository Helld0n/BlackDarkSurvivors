#menu.gd

extends Control

var level = "res://World/world.tscn"
@onready var optionsPanel = get_node("%OptionsPanel")
@onready var optionsContainer = get_node("%OptionsContainer")
@onready var menuButtonsContainer = get_node("%MenuButtonsContainer")

@onready var characterSelectPanel = get_node("%CharacterSelectPanel")
@onready var character_grid = get_node("%CharacterGrid")

@onready var selected_character: String = ""
@onready var unlocked_characters = ["blood_elf", "crow", "tuti"]

@onready var player_stats_labels = {
	"maxhp": get_node("%lbl_health"),
	"armor": get_node("%lbl_armor"),
	"speed": get_node("%lbl_speed"),
	"damage": get_node("%lbl_base_damage"),
	"additional_attack": get_node("%lbl_additional_attack"),
	"damage_multiplier": get_node("%lbl_damage_multiplier"),
	"pierce_multiplier": get_node("%lbl_piercemultiplier"),
	"cast_speed": get_node("%lbl_cast_speed"),
	"cast_size": get_node("%lbl_cast_size"),
	"luck": get_node("%lbl_luck"),
	"vampirism": get_node("%lbl_vampirism"),
	}
	
@onready var weaponDescriptionContainer = get_node("%WeaponDescriptionContainer")
@onready var weapon_description_icon_label = get_node("%WeaponDescriptionIcon")
@onready var weapon_description_label = get_node("%lbl_weapon_description")
@onready var character_displayname_label = get_node("%lbl_displayname")
@onready var character_description_label = get_node("%lbl_character_description")

@onready var unlockDescriptionContainer = get_node("%UnlockDescriptionContainer")
@onready var btn_character_choose = get_node("%btn_char_confirmed")

@onready var unlock_description_label = get_node("%lbl_unlock_description")
@onready var unlock_description_icon = get_node("%UnlockDescription")

@onready var char_sprite = $CharacterSelectPanel/ScrollContainer/MarginContainer/CharacterGrid/crow/CharacterSprite

func _ready() -> void:
	update_character_buttons()
	selected_character = PlayableCharactersDb.get_unlocked_characters()[0]

func animated_panels(name: Variant, first_pos: int, second_pos: int, trans_speed: float):
	var tween = name.create_tween()
	tween.tween_property(name, "position", Vector2(first_pos, second_pos), trans_speed).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	tween.play()
	
func navigation(open: Control = null, close: Control = null):
	if open:
		open.visible = true
	if close:
		close.visible = false

func update_character_buttons():
	var unlocked_chars = PlayableCharactersDb.get_unlocked_characters()
	
	for button in character_grid.get_children():
		if button is Button:
			var character_name = button.name
			var char_data = PlayableCharactersDb.get_character(character_name)
			var sprite = button.get_node("CharacterSprite")
			
			sprite.texture = load(char_data["skin"])
			
			if character_name in unlocked_chars:
				sprite.modulate = Color.WHITE
			else:
				sprite.modulate = Color.BLACK

func update_character_info(character_id: String):
	var char_data = PlayableCharactersDb.get_character(character_id)
	var unlocked_chars = PlayableCharactersDb.get_unlocked_characters()
	
	navigation(weaponDescriptionContainer, null)
	
	if character_id in unlocked_chars:
		weaponDescriptionContainer.visible = true
		unlockDescriptionContainer.visible = false
		btn_character_choose.disabled = false
		
		weapon_description_icon_label.texture = load(char_data["weapon"])
		weapon_description_label.text = char_data["weapon_description"]
		
		for stat_key in player_stats_labels:
			var label = player_stats_labels[stat_key]
			var value = char_data.get(stat_key, 0)
			label.text = "%d" % value
		
		character_displayname_label.text = char_data["displayname"]
		character_description_label.text =  char_data["description"]
	else:
		weaponDescriptionContainer.visible = false
		unlockDescriptionContainer.visible = true
		btn_character_choose.disabled = true
	
		for stat_key in player_stats_labels:
			var label = player_stats_labels[stat_key]
			label.text = "???"
			
		character_displayname_label.text = char_data["displayname"]
		character_description_label.text = "Unlock this character to see his description"
		
		unlock_description_label.text = char_data["unlock_description_label"]
		var icon_texture = load(char_data["unlock_description_icon"])
		unlock_description_icon.texture = icon_texture
		
func _on_btn_play_click_end() -> void:
	animated_panels(characterSelectPanel, 25, 30, 0.5)
	navigation(characterSelectPanel,menuButtonsContainer)

func _on_btn_quit_click_end() -> void:
	Global.save_game()
	get_tree().quit()
	
func _on_btn_settings_click_end() -> void:
	animated_panels(optionsContainer, 120, 18, 0.5)
	navigation(null, menuButtonsContainer)

func _on_btn_credits_click_end() -> void:
	print("Credits clicked")

func _on_btn_back_click_end() -> void:
	animated_panels(optionsContainer, 800, 45, 0.5)
	navigation(menuButtonsContainer, null)

func _on_btn_exit_charselect_click_end() -> void:
	animated_panels(characterSelectPanel, 800, 30, 0.5)
	navigation(menuButtonsContainer, characterSelectPanel)

func _on_btn_char_confirmed_click_end() -> void:
	select_character()
	
func select_character():
	if selected_character:
		Global.selected_character = selected_character
		var level_transition = get_tree().change_scene_to_file(level)

func _on_character_choose_click_pressed() -> void:
	for button in character_grid.get_children():
		if button.is_pressed():
			selected_character = button.name
			update_character_info(selected_character)
			print("Выбран персонаж: ", selected_character)
			break

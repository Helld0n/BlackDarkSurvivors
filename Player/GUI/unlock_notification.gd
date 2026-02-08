extends Panel

@onready var sprite = $CharacterSprite
@onready var character_name_label = $lbl_character_name
@onready var anim_player = $AnimationPlayer

func _ready() -> void:
	process_mode = PROCESS_MODE_ALWAYS
	
func show_notification(character_id: String):
	var char_data = PlayableCharactersDb.get_character(character_id)
	if char_data.get("unlocked", false):
		print("Персонаж уже разблокирован: ", character_id)
		return
		
	self.visible = true
	
	character_name_label.text = char_data["displayname"]
	
	anim_player.play("show")
	await anim_player.animation_finished
	
	await get_tree().create_timer(3.0).timeout
	
	anim_player.play("hide")
	await anim_player.animation_finished
	
	self.visible = false

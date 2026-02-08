extends Node

var selected_character: String = "blood_elf"

func _ready() -> void:
	load_game()

func save_game():
	var save_data = {
		"selected_character": selected_character,
		"unlocked_chars": PlayableCharactersDb.get_unlocked_characters()
	}
	var file = FileAccess.open("user://save.dat", FileAccess.WRITE)
	if file:
		file.store_var(save_data)
		file.close()
	else:
		print("Error saving game: ", FileAccess.get_open_error())
	
func load_game():
	if FileAccess.file_exists("user://save.dat"):
		var file = FileAccess.open("user://save.dat", FileAccess.READ)
		if file:
			var save_data = file.get_var()
			file.close()
			if save_data:
				selected_character = save_data.get("selected_character", "blood_elf")
				
				for char_id in save_data.get("unlocked_chars", []):
					PlayableCharactersDb.unlock_character(char_id)

func _notification(what):
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		Global.save_game()
		get_tree().quit()
		

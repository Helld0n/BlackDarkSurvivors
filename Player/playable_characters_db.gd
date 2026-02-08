#playable_characters_db.gd

extends Node

const SKIN_PATH = "res://Textures/Player/"
const WEAPON_PATH = "res://Textures/Items/Weapons/"

static var CHARACTERS = {
	"blood_elf": {
		"skin": SKIN_PATH + "blood_elf_skin.png",
		"weapon": WEAPON_PATH + "ice_spear.png",
		"hframes": 2,
		"vframes": 1,
		"hp": 80,
		"maxhp": 80,
		"armor": 0,
		"speed": 40,
		"damage": 2,
		"damage_multiplier": 1,
		"pierce_multiplier": 0,
		"additional_attack": 0,
		"cast_speed": 0,
		"cast_size": 1,
		"luck": 5,
		"vampirism": 0,
		"starting_ability": "icespear1",
		"unlocked": true,
		"displayname": "Кровавый эльф",
		"weapon_description": "Бросает ледяное копье в случайного врага каждые 2 секунды.",
		"description": "Эльф-воин с ледяными способностями. Баланс между атакой и защитой",
	},
	"tuti": {
		"skin": SKIN_PATH + "tuti.png",
		"weapon": WEAPON_PATH + "shield_01.png",
		"hframes": 2,
		"vframes": 1,
		"hp": 100,
		"maxhp": 100,
		"armor": 2,
		"speed": 35,
		"damage": 4,
		"damage_multiplier": 1,
		"pierce_multiplier": 0,
		"additional_attack": 0,
		"cast_speed": 0,
		"cast_size": 1,
		"luck": 7,
		"vampirism": 0,
		"starting_ability": "shield1",
		"unlocked": true,
		"displayname": "Большой тути",
		"weapon_description": "Создает 4 щита, которые вращаются вокруг вас и наносят урон врагам.",
		"description": "Танк с щитами. Медленный, но очень живучий",
	},
	"crow": {
		"skin": SKIN_PATH + "crow.png",
		"weapon": WEAPON_PATH + "fireball.png",
		"hframes": 4,
		"vframes": 1,
		"hp": 60,
		"maxhp": 60,
		"armor": 1,
		"speed": 50,
		"damage": 4,
		"damage_multiplier": 1,
		"pierce_multiplier": 0,
		"additional_attack": 0,
		"cast_speed": 0,
		"cast_size": 1,
		"luck": 2,
		"vampirism": 2,
		"starting_ability": "fireball1",
		"unlocked": true,
		"flip_sprite": true,
		"displayname": "Темный ворон",
		"weapon_description": "Бросает огненный шар в случайное место в позиции игрока и пронзает врагов.",
		"description": "Проворный ворон с огненными атаками. Высокая скорость, низкая защита",
	},	
	"swordsman": {
		"skin": SKIN_PATH + "swordsman_skin.png",
		"weapon": WEAPON_PATH + "suriken_1.png",
		"hframes": 2,
		"vframes": 1,
		"hp": 80,
		"maxhp": 80,
		"armor": 0,
		"speed": 40,
		"damage": 2,
		"damage_multiplier": 1,
		"pierce_multiplier": 0,
		"additional_attack": 0,
		"cast_speed": 0,
		"cast_size": 1,
		"luck": 5,
		"vampirism": 0,
		"starting_ability": "suriken1",
		"unlocked": false,
		"displayname": "Рыцарь",
		"unlock_description_icon": WEAPON_PATH + "suriken_1.png",
		"unlock_description_label": "Закрыто",
		"weapon_description": "Бросает сюрикены с большой скоростью в в случайные позиции",
		"description": "У меня почему-то рыцарь с сюрикенами",
	},
	"sorcerer": {
		"skin": SKIN_PATH + "sorcerer1.png",
		"weapon": WEAPON_PATH + "tornado.png",
		"hframes": 4,
		"vframes": 1,
		"hp": 80,
		"maxhp": 80,
		"armor": 0,
		"speed": 40,
		"damage": 2,
		"damage_multiplier": 1,
		"pierce_multiplier": 0,
		"additional_attack": 0,
		"cast_speed": 0,
		"cast_size": 1,
		"luck": 5,
		"vampirism": 0,
		"starting_ability": "tornado1",
		"unlocked": false,
		"flip_sprite": true,
		"displayname": "Таинственный Маг",
		"unlock_description_icon": WEAPON_PATH + "tornado.png",
		"unlock_description_label": "Закрыто",
		"weapon_description": "Выпускает мощные торнадо по направлению игрока",
		"description": "Маг с мощными атаками"
	}
}

static func get_character(character_id: String) -> Dictionary:
	return CHARACTERS.get(character_id, {})
	
static func unlock_character(character_id: String):
	if CHARACTERS.has(character_id):
		CHARACTERS[character_id]["unlocked"] = true

static func get_unlocked_characters() -> Array:
	var unlocked = []
	for char_id in CHARACTERS:
		if CHARACTERS[char_id]["unlocked"]:
			unlocked.append(char_id)
	return unlocked
	
	

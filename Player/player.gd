
extends CharacterBody2D

@onready var attack_manager = $AttackManager
@onready var upgrade_manager = $UpgradeManager
@onready var gui_manager = $GUIManager
@onready var evolve_attack_manager = $EvolutionAttackManager

var last_movement = Vector2.UP
var movement_speed = 40.0
var hp = 80
var maxhp = 80
var armor = 07
var speed = 0
var spell_cooldown = 0
var spell_size = 0
var damage_modifer = 1.0
var pierce_modifier = 0
var additional_attacks = 0
var luck = 5
var vampirism = 0

var experience = 0
var experience_level = 1
var collected_experience = 0
var experience_modifier = 1.0

@onready var sprite = $Sprite2D
@onready var collision = $CollisionShape2D
@onready var sound_hit = $snd_player_hit
@onready var walkTimer = get_node("%walkTimer")


var original_modulate: Color

var character_data: Dictionary = PlayableCharactersDb.get_character("blood_elf") # Default character

signal playerdeath

func _ready() -> void:
	original_modulate = $Sprite2D.modulate  

	character_data = PlayableCharactersDb.get_character(Global.selected_character)
	apply_character_data()
	
	print("Player's hp: ", maxhp)
	print("Player's armor: ", armor)
	evolve_attack_manager.evolve_attack()
	attack_manager.attack()
	gui_manager.set_expbar(experience, gui_manager.calculate_experiencecap())
	
func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed:
		if event.keycode == KEY_ESCAPE:
			print("Escape is pressed")
			gui_manager.ExitPanel.visible = true
			get_tree().paused = true
			
			var tween = gui_manager.ExitPanel.create_tween()
			tween.tween_property(gui_manager.ExitPanel, "position", Vector2(180, 125), 0.5).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
			tween.play()
			
func _physics_process(delta: float) -> void:
	movement() 

func apply_character_data():
	
	var character_texture: = load(character_data["skin"])
		
	sprite.texture = character_texture
	sprite.hframes = character_data["hframes"]

	maxhp = character_data["maxhp"]
	hp = character_data["hp"]
	armor = character_data["armor"]
	movement_speed = character_data["speed"]
	damage_modifer = character_data["damage_multiplier"]
	pierce_modifier = character_data["pierce_multiplier"]
	additional_attacks = character_data["additional_attack"]
	spell_cooldown = character_data["cast_speed"]
	spell_size = character_data["cast_size"]
	luck = character_data["luck"]
	vampirism = character_data["vampirism"]

	if character_data.get("flip_sprite", false):
		sprite.scale.x = -1

	var ability = character_data["starting_ability"]
	upgrade_manager.upgrade_character(ability)

func movement():

	var x_mov = Input.get_action_strength("right") - Input.get_action_strength("left")
	var y_mov = Input.get_action_strength("down") - Input.get_action_strength("up")
	var mov = Vector2(x_mov, y_mov)
	
	if mov.x > 0:
		sprite.flip_h = true
	elif mov.x < 0:
		sprite.flip_h = false	
	
	if mov != Vector2.ZERO: 
		last_movement = mov
		if walkTimer.is_stopped():
			if sprite.frame >= sprite.hframes - 1:
				sprite.frame = 0
			else:
				sprite.frame += 1
			walkTimer.start()
			
	velocity = mov.normalized() * movement_speed

	move_and_slide()

func _on_hurt_box_hurt(damage: Variant, _angle: Variant, _knockback: Variant) -> void:
	hp -= clamp(damage - armor, 1.0, 999.0)
	gui_manager.healthBar.max_value = maxhp
	gui_manager.healthBar.value = hp
	
	var flash_duration: float = 0.1  
	var restore_speed: float = 0.5   

	var tween = create_tween().set_trans(Tween.TRANS_SINE)


	tween.tween_property($Sprite2D, "modulate", 
	Color(5, 0, 0, 1),  
	flash_duration * 0.5)


	tween.tween_property($Sprite2D, "modulate",
	original_modulate,
	flash_duration * restore_speed)
	
	if hp <= 0:
		death()
	else:
		sound_hit.play()
		
	print(hp)
		
func level_up():
	gui_manager.sndLevelUp.play()
	gui_manager.lblLevel.text = str("Level: ", experience_level)
	var tween = gui_manager.levelPanel.create_tween()
	tween.tween_property(gui_manager.levelPanel, "position", Vector2(220, 50), 0.2).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_IN)
	tween.play()
	gui_manager.levelPanel.visible = true

	var base_options = 3
	var bonus_options = 0
	
	for i in range(luck):
		if randf() < 0.1: 
			bonus_options += 1

	bonus_options = min(bonus_options, 2) 
	
	var options_total = base_options + bonus_options
	for i in range(options_total):
		var option_choice = gui_manager.itemOptions.instantiate()
		option_choice.item = upgrade_manager.get_random_item()
		option_choice.selected_upgrade.connect(upgrade_manager.upgrade_character)
		gui_manager.upgradeOptions.add_child(option_choice)
		
	get_tree().paused = true

func death():
	gui_manager.death_panel()
	emit_signal("playerdeath")
	get_tree().paused = true

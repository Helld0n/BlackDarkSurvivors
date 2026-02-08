

extends CanvasLayer

@onready var player = get_tree().get_first_node_in_group("player")

@onready var upgrade_manager = get_parent().get_node("UpgradeManager")

#GUI
var time = 0

@onready var expBar = get_node("%ExperianceBar")
@onready var lblLevel = get_node("%lbl_level")
@onready var levelPanel = get_node("%LevelUp")
@onready var upgradeOptions = get_node("%UpgradeOptions")
@onready var sndLevelUp = get_node("%snd_levelup")
@onready var healthBar = get_node("%HealthBar")
@onready var lblTimer = get_node("%lblTimer")
@onready var collectedWeapons = get_node("%CollectedWeapons")
@onready var collectedUpgrades = get_node("%CollectedUpgrades")
@onready var collectedEvolutions = get_node("%CollectedEvolutions")

@onready var itemContainer = preload("res://Player/GUI/item_container.tscn")
@onready var itemOptions = preload("res://Utility/item_option.tscn")

@onready var deathPanel = get_node("%DeathPanel")
@onready var lblResult = get_node("%lbl_result")
@onready var lbl_fps = get_node("%lbl_fps")
@onready var sndVictory = get_node("%snd_victory")
@onready var sndLose = get_node("%snd_lose")

@onready var ExitPanel = get_node("%ExitToMenu")

@onready var rewardPanel = get_node("%RewardsPanel")
@onready var spriteChest = get_node("%sprite_chest")
@onready var animChest = get_node("%anim_chest")
@onready var openReward = get_node("%open_reward")
@onready var acceptReward = get_node("%accept_reward")
@onready var chestItemIcon = get_node("%chest_item_icon")
@onready var chest_itemname_label = get_node("%lbl_chest_itemname")
@onready var chestRewardDescription = get_node("%lbl_chest_reward_description")

@onready var kill_count_label = get_node("%lblKillCount")
var kill_count = 0

func update_kill_count():
	kill_count_label.text = str(kill_count)

func calculate_experience(gem_exp):
	var exp_required = calculate_experiencecap()
	player.collected_experience += gem_exp * player.experience_modifier
	
	if player.experience + player.collected_experience >= exp_required: 
		player.collected_experience -= exp_required - player.experience
		player.experience_level += 1
		player.experience = 0
		exp_required = calculate_experiencecap()
		player.level_up()
	else:
		player.experience += player.collected_experience
		player.collected_experience = 0
	
	set_expbar(player.experience, exp_required)
	
func calculate_experiencecap():
	var exp_cap = player.experience_level
	
	if player.experience_level < 20:
		exp_cap = player.experience_level * 5
	elif player.experience_level < 40:
		exp_cap = 95 * (player.experience_level - 19) * 8
	else:
		exp_cap = 255 + (player.experience_level - 39) * 12
		
	return exp_cap
		
func set_expbar(set_value = 1, set_max_value = 100):
	expBar.value = set_value
	expBar.max_value = set_max_value

func change_time(argtime = 0):
	time = argtime
	var get_m = int(time/60.0)
	var get_s = time % 60
	
	if get_m < 10:
		get_m = str(0, get_m)
	if get_s < 10:
		get_s = str(0, get_s)
	lblTimer.text = str(get_m, ":", get_s)

func adjust_gui_collection(upgrade):
	if upgrade in EvolutionsDb.EVOLUTIONS:
		return
		
	var upgrade_data = UpgradeDb.UPGRADES.get(upgrade, {})
	if upgrade_data.is_empty():
		push_error("Upgrade not found: " + upgrade)
		return
	
	var displayname = upgrade_data["displayname"]
	var item_type = upgrade_data["type"]
	
	if item_type != "item":
		var collected_names = []
		for item_id in upgrade_manager.collected_upgrades:
			var item_data = UpgradeDb.UPGRADES.get(item_id, {})
			if not item_data.is_empty():
				collected_names.append(item_data["displayname"])
		
		if displayname not in collected_names:
			var new_item = itemContainer.instantiate()
			new_item.upgrade = upgrade
			match item_type:
				"weapon":
					collectedWeapons.add_child(new_item)
				"upgrade":
					collectedUpgrades.add_child(new_item)

func add_evolution_to_gui(evolution_id: String):
	var evolution = EvolutionsDb.EVOLUTIONS[evolution_id]
	var new_item = itemContainer.instantiate()
	new_item.upgrade = evolution_id
	collectedEvolutions.add_child(new_item)
	
func remove_upgrade_from_gui(upgrade_id: String):
	var container = collectedWeapons
	if UpgradeDb.UPGRADES.get(upgrade_id, {}).get("type") == "upgrade":
		container = collectedUpgrades
		
	for child in container.get_children():
		if child.upgrade == upgrade_id:
			child.queue_free()
			break

func death_panel():
	deathPanel.visible = true
	
	var tween = deathPanel.create_tween()
	tween.tween_property(deathPanel, "position", Vector2(220, 50), 3.0).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	tween.play()
	
	if time >= 300:
		lblResult.text = "You Win!"
		sndVictory.play()
		
		$GUI/UnlockNotification.show_notification("sorcerer")
		PlayableCharactersDb.unlock_character("sorcerer")
		Global.save_game()
		
	else:
		lblResult.text = "You Lose!"
		sndLose.play()
		
func _on_btn_menu_click_end() -> void:
	get_tree().paused = false
	var _level = get_tree().change_scene_to_file("res://TitleScreen/menu.tscn")

func _on_btn_cancel_click_end() -> void:
	get_tree().paused = false
	ExitPanel.visible = false	
	var tween = ExitPanel.create_tween()
	tween.tween_property(ExitPanel, "position", Vector2(750, 125), 0.5).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	tween.play()
	
func _on_btn_exit_click_end() -> void:
	get_tree().paused = false
	var _level = get_tree().change_scene_to_file("res://TitleScreen/menu.tscn")

func reward_panel(): 
	process_mode = Node.PROCESS_MODE_ALWAYS
	rewardPanel.visible = true
	openReward.visible = true
	animChest.play("RESET")
	upgrade_manager.get_chest_reward()

	var tween = rewardPanel.create_tween()
	tween.tween_property(rewardPanel, "position", Vector2(220, 50), 1.5).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	tween.play()

	get_tree().paused = true

func _on_open_reward_click_end() -> void:
	animChest.play("open")
	var reward = upgrade_manager.current_chest_reward

	if reward in EvolutionsDb.EVOLUTIONS:
		var evo = EvolutionsDb.EVOLUTIONS[reward]
		chestItemIcon.texture = load(evo.icon)
		chest_itemname_label.text = evo.displayname
		chestRewardDescription.text = evo.details
		upgrade_manager.apply_evolution(reward)
	else:
		var upg = UpgradeDb.UPGRADES[reward]
		chestItemIcon.texture = load (upg.icon)
		chest_itemname_label.text = upg.displayname
		chestRewardDescription.text = upg.details
		upgrade_manager.upgrade_character(reward)
		
	upgrade_manager.upgrade_character(reward)
	openReward.visible = false
	acceptReward.visible = true

	get_tree().paused = true

func _on_accept_reward_click_end() -> void:
	var tween = rewardPanel.create_tween()
	tween.tween_property(rewardPanel, "position", Vector2(880, 50), 1.5).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	tween.play()
	await get_tree().create_timer(1.0).timeout
	get_tree().paused = false

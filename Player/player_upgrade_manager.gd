

extends Node2D

@onready var player = get_tree().get_first_node_in_group("player")

@onready var attack_manager = get_parent().get_node("AttackManager")
@onready var gui_manager = get_parent().get_node("GUIManager")
@onready var evolution_manager = get_parent().get_node("%EvolutionAttackManager")

@onready var collisionDisabledTimer = get_node("%collisionDisabledTimer")
@onready var collision_cooldown_timer = get_node("%collisionCooldownTimer")
var has_phase_ability = false
var is_collision_disabled = false

@onready var grabAreaCollision = get_node("%GrabAreaCollision2D")

var collected_upgrades = []
var upgrade_options = []
var evolved_items = {}

var current_chest_reward: String = ""

@export var max_unique_items = 12 #Кол-во предметов которые помещаются в инвентарь

func evolution_character(evolution_id: String):
	match evolution_id:
		"holy_sword":
			evolution_manager.holy_sword_level = 1
			evolution_manager.holy_sword_baseammo += 2
			evolution_manager.holy_sword_attackspeed -= 0.3
			player.damage_modifer += 0.5
		
	evolution_manager.evolve_attack()
	
func upgrade_character(upgrade):
	match upgrade:
		"thorhammer1":
			attack_manager.thorhammer_level = 1
			attack_manager.thorhammer_baseammo = 1
		"thorhammer2":
			attack_manager.thorhammer_level = 2
			attack_manager.thorhammer_baseammo += 1
		"thorhammer3":
			attack_manager.thorhammer_level = 3
			attack_manager.thorhammer_baseammo += 1
		"thorhammer4":
			attack_manager.thorhammer_level = 4
			attack_manager.thorhammer_baseammo += 1
		"holylight1":
			attack_manager.holy_light_level = 1
		"holylight2":
			attack_manager.holy_light_level = 2
		"holylight3":
			attack_manager.holy_light_level = 3
		"holylight4":
			attack_manager.holy_light_level = 4
		"sword1":
			attack_manager.sword_level = 1
			attack_manager.sword_baseammo += 1
		"sword2":
			attack_manager.sword_level = 2
			attack_manager.sword_baseammo += 1
		"sword3":
			attack_manager.sword_level = 3
			attack_manager.sword_attackspeed -= 0.2
		"sword4":
			attack_manager.sword_level = 4
			attack_manager.sword_baseammo += 1
		#"doom_circle1":
			#attack_manager.doom_circle_level = 1
			#attack_manager.doom_circle_baseammo = 1
		#"doom_circle2":
			#attack_manager.doom_circle_level = 2
			#attack_manager.doom_circle_baseammo += 1
		#"doom_circle3":
			#attack_manager.doom_circle_level = 3
			#attack_manager.doom_circle_attackspeed -= 0.5
		#"doom_circle4":
			#attack_manager.doom_circle_level = 4
			#attack_manager.doom_circle_baseammo += 1
		"suriken1":
			attack_manager.suriken_level = 1
			attack_manager.suriken_baseammo = 1
		"suriken2":
			attack_manager.suriken_level = 2
			attack_manager.suriken_baseammo += 1
		"suriken3":
			attack_manager.suriken_level = 3
			attack_manager.suriken_baseammo += 1
		"suriken4":
			attack_manager.suriken_level = 4
			attack_manager.suriken_baseammo += 1
		"fireball1":
			attack_manager.fireball_level = 1
			attack_manager.fireball_baseammo = 1
		"fireball2":
			attack_manager.fireball_level = 2
			attack_manager.fireball_baseammo += 1
		"fireball3":
			attack_manager.fireball_level = 3
			attack_manager.fireball_baseammo += 1
		"fireball4":
			attack_manager.fireball_level = 4
			attack_manager.fireball_baseammo += 1
		"shield1":
			attack_manager.shield_level = 1
			attack_manager.shield_ammo = 4
		"shield2":
			attack_manager.shield_level = 2
			attack_manager.shield_ammo += 2
		"shield3":
			attack_manager.shield_level = 3
			attack_manager.shield_ammo += 2
		"shield4":
			attack_manager.shield_level = 4
			attack_manager.shield_ammo ++ 4
		"magnet_ring1":
			grabAreaCollision.shape.radius *= 1.5
		"magnet_ring2":
			grabAreaCollision.shape.radius *= 2.5
		"magnet_ring3":
			grabAreaCollision.shape.radius *= 3.5
		"icespear1":
			attack_manager.icespear_level = 1
			attack_manager.icespear_baseammo += 1
		"icespear2":
			attack_manager.icespear_level = 2
			attack_manager.icespear_baseammo += 1
		"icespear3":
			attack_manager.icespear_level = 3
		"icespear4":
			attack_manager.icespear_level = 4
			attack_manager.icespear_baseammo += 2
		"tornado1":
			attack_manager.tornado_level = 1
			attack_manager.tornado_baseammo += 1
		"tornado2":
			attack_manager.tornado_level = 2
			attack_manager.tornado_baseammo += 1
		"tornado3":
			attack_manager.tornado_level = 3
			attack_manager.tornado_attackspeed -= 0.5
		"tornado4":
			attack_manager.tornado_level = 4
			attack_manager.tornado_baseammo += 1
		"javelin1":
			attack_manager.javelin_level = 1
			attack_manager.javelin_ammo = 1
		"javelin2":
			attack_manager.javelin_level = 2
		"javelin3":
			attack_manager.javelin_level = 3
		"javelin4":
			attack_manager.javelin_level = 4
		"armor1","armor2","armor3","armor4":
			player.armor += 1
		"speed1","speed2","speed3","speed4":
			player.movement_speed += 20.0
		"tome1","tome2","tome3","tome4":
			player.spell_size += 0.10
		"scroll1","scroll2","scroll3","scroll4":
			player.spell_cooldown += 0.05
		"ring1","ring2":
			player.additional_attacks += 1
		"low_boots1":
			player.movement_speed += 5
			collision_cooldown_timer.wait_time = 5
			
			if not has_phase_ability:
				has_phase_ability = true
				low_boost_ability()
		"low_boots2":
			player.movement_speed += 5
			collision_cooldown_timer.wait_time = 4
		"low_boots3":
			player.movement_speed += 5
			collision_cooldown_timer.wait_time = 3
		"glove_increase_damage1", "glove_increase_damage2":
			player.damage_modifer += 0.4 # +20% Damage
		"glove_increase_damage3":
			player.damage_modifer += 0.8 # +40% Damage
			player.armor += 2
		"circlet1", "circlet2":
			player.experience_modifier += 0.5
		"mages_robe1", "mages_robe2":
			player.spell_size += 0.5
			player.spell_cooldown += 0.02
			player.damage_modifer += 0.1
			
			player.movement_speed -= 10
			player.armor -= 1
		"iron_chestplate1":
			var hp_increase = player.maxhp * 0.10 # +10%
			player.maxhp += hp_increase
			player.hp += hp_increase
			player.armor += 2
			
			gui_manager.healthBar.max_value = player.maxhp
			gui_manager.healthBar.value = player.hp
		"hood1":
			player.pierce_modifier += 1
		"hood2":
			player.pierce_modifier += 1
		"hood3":
			player.pierce_modifier += 1
		"hood4":
			player.pierce_modifier += 1
			# Для 4 уровня добавляем бонус урона
			player.damage_modifer += 0.10
		"luck1":
			player.luck += 1
		"luck2":
			player.luck += 1
		"luck3":
			player.luck += 2
		"luck4":
			player.luck += 3
		"food":
			player.hp += 20
			player.hp = clamp(player.hp, 0, player.maxhp)

	gui_manager.adjust_gui_collection(upgrade)
	attack_manager.attack()
	var option_children = gui_manager.upgradeOptions.get_children()
	
	for i in option_children:
		i.queue_free()
		
	upgrade_options.clear()
	collected_upgrades.append(upgrade)
	
	gui_manager.levelPanel.visible = false
	gui_manager.levelPanel.position = Vector2(800, 50)
	get_tree().paused = false
	gui_manager.calculate_experience(0)
	
func get_chest_reward() -> String:
	current_chest_reward = "" 

	var available_evolutions = []

	for evolution_id in EvolutionsDb.EVOLUTIONS:
		var evolution = EvolutionsDb.EVOLUTIONS[evolution_id]
		var has_weapon = evolution["weapon"] in collected_upgrades
		var has_upgrade = evolution["upgrade"] in collected_upgrades

		if has_weapon and has_upgrade and not evolution_id in collected_upgrades:
			available_evolutions.append(evolution_id)

	if available_evolutions.size() > 0:
		current_chest_reward = available_evolutions.pick_random()
		return current_chest_reward

	var possible_upgrades = []

	for item in collected_upgrades:
	
		for upgrade_id in UpgradeDb.UPGRADES:
			var upgrade = UpgradeDb.UPGRADES[upgrade_id]
			if upgrade["prerequisite"].size() > 0 and item in upgrade["prerequisite"]:
				if not upgrade_id in collected_upgrades and upgrade["type"] != "item":
					possible_upgrades.append(upgrade_id)

	if possible_upgrades.size() > 0:
		current_chest_reward = possible_upgrades.pick_random()
		return current_chest_reward
	
	current_chest_reward = "food"
	return current_chest_reward
	
func is_evolution_component(upgrade_id: String) -> bool:
	var base_name = get_base_item_name(upgrade_id)
	return evolved_items.has(base_name)
	
func apply_evolution(evolution_id: String):
	
	var evolution = EvolutionsDb.EVOLUTIONS[evolution_id]
	
	var base_weapon = get_base_item_name(evolution["weapon"])
	var base_upgrade = get_base_item_name(evolution["upgrade"])
	
	attack_manager.stop_attack(base_weapon)
	
	for upgrade in collected_upgrades.duplicate():
		var base_name = get_base_item_name(upgrade)
		if base_name == base_weapon or base_name == base_upgrade:
			collected_upgrades.erase(upgrade)
			gui_manager.remove_upgrade_from_gui(upgrade)
	
	collected_upgrades.append(evolution_id)
	evolution_character(evolution_id)
	
	gui_manager.add_evolution_to_gui(evolution_id)

func _on_grab_area_area_entered(area: Area2D) -> void:
	if area.is_in_group("loot"):
		area.target = self
		
func _on_collect_area_area_entered(area: Area2D) -> void:
	if area.has_method("collect"):
		var amount = area.collect()
		if area.is_in_group("experience"):
			print("Exp is picked up! ", amount)
			gui_manager.calculate_experience(amount)
		elif area.is_in_group("food"):
			print("Player is healed on: ", amount)
			heal(amount)

func heal(amount: int):
	player.hp = clamp(player.hp + amount, 0, player.maxhp)
	gui_manager.healthBar.value = player.hp
	print("Healed! HP: ", player.hp)

func get_base_item_name(item_id: String) -> String:

		if item_id[-1].is_valid_int():
			return item_id.rstrip("0123456789")
		return item_id

func is_component_of_obtained_evolution(upgrade_id: String) -> bool:
	var base_name = get_base_item_name(upgrade_id)
	
	for evolution_id in collected_upgrades:
		if evolution_id in EvolutionsDb.EVOLUTIONS:
			var evolution = EvolutionsDb.EVOLUTIONS[evolution_id]
			var evolution_base_weapon = get_base_item_name(evolution["weapon"])
			var evolution_base_upgrade = get_base_item_name(evolution["upgrade"])

			if base_name == evolution_base_weapon or base_name == evolution_base_upgrade:
				return true
	return false
	
func get_random_item():
	var dblist = []
	var evolved_bases = []
	
	for item in collected_upgrades:
		if item in EvolutionsDb.EVOLUTIONS:
			var evolution = EvolutionsDb.EVOLUTIONS[item]
			evolved_bases.append(get_base_item_name(evolution["weapon"]))
			evolved_bases.append(get_base_item_name(evolution["upgrade"]))

	var unique_base_items = []
	for item in collected_upgrades:
		if item in EvolutionsDb.EVOLUTIONS:
			continue
		var base_name = get_base_item_name(item)
		if not base_name in unique_base_items:
			unique_base_items.append(base_name)

	if unique_base_items.size() >= max_unique_items:

		for i in collected_upgrades:
			if i in EvolutionsDb.EVOLUTIONS:
				continue
			var upgrade_data = UpgradeDb.UPGRADES[i]

			for potential_upgrade in UpgradeDb.UPGRADES:
				if UpgradeDb.UPGRADES[potential_upgrade].get("prerequisite", []).has(i) && \
					UpgradeDb.UPGRADES[potential_upgrade]["type"] != "item":
					if not potential_upgrade in collected_upgrades && \
						not potential_upgrade in upgrade_options:
							dblist.append(potential_upgrade)

		if dblist.size() == 0:
			for i in UpgradeDb.UPGRADES:
				if i in collected_upgrades:
					continue
				elif i in upgrade_options:
					continue
				elif UpgradeDb.UPGRADES[i]["type"] == "item": 
					dblist.append(i)
	else:

		for i in UpgradeDb.UPGRADES:
			
			if (i in collected_upgrades or 
				i in upgrade_options or
				i in EvolutionsDb.EVOLUTIONS or
				get_base_item_name(i) in evolved_bases or 
				UpgradeDb.UPGRADES[i]["type"] == "item"):
				continue
			elif UpgradeDb.UPGRADES[i]["prerequisite"].size() > 0:
				var to_add = true
				for n in UpgradeDb.UPGRADES[i]["prerequisite"]:
					if not n in collected_upgrades:
						to_add = false
				if to_add:
					dblist.append(i)
			else:
				dblist.append(i)
		
	if dblist.size() > 0:
		var random_item = dblist.pick_random()
		upgrade_options.append(random_item)
		return random_item
	else:
		return null

func low_boost_ability():
	if has_phase_ability:
		print("Low boost ghost ability is enabled")
		disable_collision()
		
func disable_collision():
	if not is_collision_disabled:
		is_collision_disabled = true
		player.collision.disabled = true
		player.sprite.modulate.a = 0.6
		player.movement_speed += 20
		collisionDisabledTimer.start()

func enable_collision():
	if is_collision_disabled:
		is_collision_disabled = false
		player.collision.disabled = false
		player.sprite.modulate.a = 1
		player.movement_speed -= 20
		collision_cooldown_timer.start()
	
func _on_collision_disabled_timer_timeout() -> void:
	print("Phantom regime is OFF")
	enable_collision()

func _on_collision_cooldown_timer_timeout() -> void:
	print("Phantom regime is ON")
	if has_phase_ability:
		disable_collision()
		

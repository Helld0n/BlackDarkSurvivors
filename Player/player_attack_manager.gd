

extends Node2D

@onready var player = get_tree().get_first_node_in_group("player")

var iceSpear = preload("res://Player/Attack/ice_spear.tscn")
var tornado = preload("res://Player/Attack/tornado.tscn")
var javelin = preload("res://Player/Attack/javelin.tscn")
var shield = preload("res://Player/Attack/shield.tscn")
var fireball = preload("res://Player/Attack/fireball.tscn")
var suriken = preload("res://Player/Attack/suriken.tscn")
var doom_circle = preload("res://Player/Attack/doom.tscn")
var sword = preload("res://Player/Attack/sword.tscn")
var holylight = preload("res://Player/Attack/holy_light.tscn")
var thorhammer = preload("res://Player/Attack/thorhammer.tscn")

@onready var iceSpearTimer = get_node("%IceSpearTimer")
@onready var iceSpearAttackTimer = get_node("%IceSpearAttackTimer")

@onready var tornadoTimer = get_node("%TornadoTimer")
@onready var tornadoAttackTimer = get_node("%TornadoAttackTimer")

@onready var fireballTimer = get_node("%FireballTimer")
@onready var fireballAttackTimer = get_node("%FireballAttackTimer")

@onready var surikenTimer = get_node("%SurikenTimer")
@onready var surikenAttackTimer = get_node("%SurikenAttackTimer")

@onready var doom_circleTimer = get_node("%DoomCircleTimer")
@onready var doom_circleAttackTimer = get_node("%DoomCircleAttackTimer")

@onready var swordTimer = get_node("%SwordTimer")
@onready var swordAttackTimer = get_node("%SwordAttackTimer")

@onready var thorhammerTimer = get_node("%ThorhammerTimer")
@onready var thorhammerAttackTimer = get_node("%ThorhammerAttackTimer")

@onready var javelinBase = get_node("%JavelinBase")
@onready var shieldBase = get_node("%ShieldBase") 

var icespear_ammo = 0
var icespear_baseammo = 0
var icespear_attackspeed = 1.5
var icespear_level = 0

var tornado_ammo = 0
var tornado_baseammo = 0
var tornado_attackspeed = 3
var tornado_level = 0

var javelin_ammo = 0
var javelin_level = 0

var shield_ammo = 0
var shield_level = 0
var shield_speed = 3.0

var fireball_level = 0
var fireball_baseammo = 0
var fireball_ammo = 0
var fireball_attackspeed = 2.0

var suriken_level = 0
var suriken_baseammo = 0
var suriken_ammo = 0
var suriken_attackspeed = 0.3 #Ставим маленький атак спид чтобы скорость была лютая но урон маленький

var doom_circle_level = 0
var doom_circle_baseammo = 0
var doom_circle_ammo = 0
var doom_circle_attackspeed = 3.0

var sword_level = 0
var sword_ammo = 0
var sword_baseammo = 0
var sword_attackspeed = 1.0

var holy_light_level = 0
var holy_light_ammo = 0
var holy_baseammo = 0
var holy_light_attackspeed = 1.0

var thorhammer_level = 0
var thorhammer_ammo = 0
var thorhammer_baseammo = 0
var thorhammer_attackspeed = 1.0

var enemy_close = []

func stop_attack(attack_name: String):
	match attack_name:
		"sword":
			swordTimer.stop()
			swordAttackTimer.stop()
			sword_level = 0
			sword_ammo = 0
			sword_baseammo = 0

func attack():
	if icespear_level > 0:
		iceSpearTimer.wait_time = icespear_attackspeed * (1 - player.spell_cooldown)
		if iceSpearTimer.is_stopped():
			iceSpearTimer.start()
	if tornado_level > 0:
		tornadoTimer.wait_time = tornado_attackspeed * (1 - player.spell_cooldown)
		if tornadoTimer.is_stopped():
			tornadoTimer.start()
	if javelin_level > 0:
		spawn_javelin()
	if shield_level > 0:
		spawn_shields()
	if fireball_level > 0:
		fireballTimer.wait_time = fireball_attackspeed * (1 - player.spell_cooldown)
		if fireballTimer.is_stopped():
			fireballTimer.start()
	if suriken_level > 0:
		surikenTimer.wait_time = suriken_attackspeed * (1 - player.spell_cooldown)
		if surikenTimer.is_stopped():
			surikenTimer.start()
	if doom_circle_level > 0:
		doom_circleTimer.wait_time = doom_circle_attackspeed * (1 - player.spell_cooldown)
		if doom_circleTimer.is_stopped():
			doom_circleTimer.start()
	if sword_level > 0:
		swordTimer.wait_time = sword_attackspeed * (1 - player.spell_cooldown)
		if swordTimer.is_stopped():
			swordTimer.start()
	
	if holy_light_level > 0:
		spawn_holylight()
		
	if thorhammer_level > 0:
		thorhammerTimer.wait_time = thorhammer_attackspeed * (1 - player.spell_cooldown)
		if thorhammerTimer.is_stopped():
			thorhammerTimer.start()
		
	
func _on_enemy_detection_area_body_entered(body: Node2D) -> void:
	if not enemy_close.has(body):
		enemy_close.append(body)

func _on_enemy_detection_area_body_exited(body: Node2D) -> void:
	if enemy_close.has(body):
		enemy_close.erase(body)

func spawn_thorhammer():
	var hammer_attack = thorhammer.instantiate()
	hammer_attack.global_position = global_position
	hammer_attack.level = thorhammer_level
	
	get_parent().add_child(hammer_attack)

func spawn_holylight():
	var holy_light_attack = holylight.instantiate()
	holy_light_attack.level = holy_light_level
	holy_light_attack.global_position = player.global_position
	get_parent().add_child(holy_light_attack)
	
func spawn_shields():
	var shield_nodes = shieldBase.get_children()
	var shields_needed = shield_ammo + player.additional_attacks

	for i in range(shield_nodes.size()):
		var shield = shield_nodes[i]
		if shield.has_method("update_shield"):
			shield.level = shield_level
			shield.base_angle = i * (2 * PI / shields_needed)  # Фиксируем базовый угол
			shield.current_angle = 0  # Сбрасываем вращение
			shield.update_shield()

	for i in range(shield_nodes.size(), shields_needed):
		var new_shield = shield.instantiate()
		new_shield.global_position = global_position
		new_shield.level = shield_level
		new_shield.base_angle = i * (2 * PI / shields_needed)  # Фиксируем базовый угол
		new_shield.current_angle = 0  # Начинаем без вращения
		shieldBase.add_child(new_shield)
		shield_nodes.append(new_shield)
		new_shield.update_shield()
					
func spawn_javelin():
	var get_javelin_total = javelinBase.get_child_count()
	var calc_spawns = (javelin_ammo + player.additional_attacks) - get_javelin_total
	
	while calc_spawns > 0:
		var javelin_spawn = javelin.instantiate()
		javelin_spawn.global_position = global_position
		javelinBase.add_child(javelin_spawn)
		calc_spawns -= 1

	var get_javelins = javelinBase.get_children()
	
	for i in get_javelins:
		if i.has_method("update_javelin"):
			i.update_javelin()

func spawn_doom_circle():
	var doom = doom_circle.instantiate()

	doom.level = doom_circle_level

	var viewport_size = get_viewport_rect().size
	var spawn_margin = 100  

	var spawn_pos = Vector2(
	randf_range(spawn_margin, viewport_size.x - spawn_margin),
	randf_range(spawn_margin, viewport_size.y - spawn_margin))

	if get_viewport().get_camera_2d():
		spawn_pos += get_viewport().get_camera_2d().get_screen_center_position() - viewport_size / 2

	doom.global_position = spawn_pos
	get_parent().add_child(doom)
			
func get_random_target():
	if enemy_close.size() > 0:
		return enemy_close.pick_random().global_position
	else:
		return Vector2.UP

func _on_ice_spear_timer_timeout() -> void:
	icespear_ammo += icespear_baseammo + player.additional_attacks
	iceSpearAttackTimer.start()

func _on_ice_spear_attack_timer_timeout() -> void:
	if icespear_ammo > 0:
		var icespear_attack = iceSpear.instantiate()
		icespear_attack.global_position = global_position
		icespear_attack.target = get_random_target()
		icespear_attack.level = icespear_level
		
		icespear_ammo -= 1
		if icespear_ammo > 0:
			iceSpearAttackTimer.start()
		else:
			iceSpearAttackTimer.stop()
		
		get_parent().add_child(icespear_attack)
		
func _on_tornado_timer_timeout() -> void:
	tornado_ammo += tornado_baseammo + player.additional_attacks
	tornadoAttackTimer.start()

func _on_tornado_attack_timer_timeout() -> void:
	if tornado_ammo > 0:
		var tornado_attack = tornado.instantiate()
		tornado_attack.global_position = global_position
		tornado_attack.last_movement = player.last_movement
		tornado_attack.level = tornado_level
		
		add_child(tornado_attack)
		
		tornado_ammo -= 1
		if tornado_ammo > 0:
			tornadoAttackTimer.start()
		else:
			tornadoAttackTimer.stop()

func _on_fireball_timer_timeout() -> void:
	fireball_ammo += fireball_baseammo + player.additional_attacks
	fireballAttackTimer.start()

func _on_fireball_attack_timer_timeout() -> void:
	if fireball_ammo <= 0:
		return

	var shots = 1 + player.additional_attacks
	
	for i in range(shots):
		var fb = fireball.instantiate()
		fb.level = fireball_level

		var angle = randf() * 2 * PI
		
		fb.direction = Vector2(cos(angle), sin(angle))
		fb.global_position = global_position
		
		get_parent().add_child(fb)
		
	fireball_ammo -= 1
	if fireball_ammo > 0:
		fireballAttackTimer.start()

func _on_suriken_timer_timeout() -> void:
	suriken_ammo += suriken_baseammo + player.additional_attacks
	surikenAttackTimer.start()

func _on_suriken_attack_timer_timeout() -> void:
	if suriken_ammo <= 0:
		return
		
	var surikens_to_shoot = suriken_baseammo + player.additional_attacks

	for i in range(surikens_to_shoot):
		var projectile = suriken.instantiate()

		var offset = Vector2.RIGHT.rotated(randf_range(0, TAU)) * randf_range(5, 5)
		projectile.global_position = global_position + offset


		projectile.scale = Vector2.ONE * (1 + player.spell_size)
		projectile.level = suriken_level

		get_parent().add_child(projectile)

	suriken_ammo -= 1
	if suriken_ammo > 0:
		surikenAttackTimer.start()

func _on_doom_circle_timer_timeout() -> void:
	doom_circle_ammo += doom_circle_baseammo + player.additional_attacks
	doom_circleAttackTimer.start()

func _on_doom_circle_attack_timer_timeout() -> void:
	if doom_circle_ammo > 0:
		spawn_doom_circle()
		doom_circle_ammo -= 1
		if doom_circle_ammo > 0:
			doom_circleAttackTimer.start()
		else:
			doom_circleAttackTimer.stop()

func _on_sword_timer_timeout() -> void:
	sword_ammo += sword_baseammo + player.additional_attacks
	swordAttackTimer.start()

func _on_sword_attack_timer_timeout() -> void:
	if sword_ammo > 0:
		var sword_attack = sword.instantiate()
		
		var angle = randf_range(-PI / 4, PI / 4) #+/- 45 градусов 
		var direction = Vector2.UP.rotated(angle)
		
		sword_attack.global_position = global_position 
		sword_attack.direction = direction
		sword_attack.level = sword_level
		
		get_parent().add_child(sword_attack)
		sword_ammo -= 1
		if sword_ammo > 0:
			swordAttackTimer.start()
		else:
			swordAttackTimer.stop()	


func _on_thorhammer_timer_timeout() -> void:
	thorhammer_ammo += thorhammer_baseammo + player.additional_attacks
	thorhammerAttackTimer.start()

func _on_thorhammer_attack_timer_timeout() -> void:
	if thorhammer_ammo > 0:
		spawn_thorhammer()
		thorhammer_ammo -= 1
		if thorhammer_ammo > 0:
			thorhammerAttackTimer.start()
		else:
			thorhammerAttackTimer.stop()

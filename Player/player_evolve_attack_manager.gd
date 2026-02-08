
extends Node2D

@onready var player = get_tree().get_first_node_in_group("player")

var holySword = preload("res://Player/Attack/Evolution/holy_sword.tscn")

@onready var holySwordTimer = get_node("%HolySwordTimer")
@onready var holySwordAttackTimer = get_node("%HolySwordAttackTimer")

var holy_sword_level = 0
var holy_sword_ammo = 0
var holy_sword_baseammo = 0
var holy_sword_attackspeed = 1.05

func evolve_attack():
	if holy_sword_level > 0:
		holySwordTimer.wait_time = holy_sword_attackspeed * (1 - player.spell_cooldown)
		if holySwordTimer.is_stopped():
			holySwordTimer.start()
			
func _on_holy_sword_timer_timeout() -> void:
	holy_sword_ammo += holy_sword_baseammo + player.additional_attacks
	holySwordAttackTimer.start()


func _on_holy_sword_attack_timer_timeout() -> void:
	if holy_sword_ammo > 0:
		var holy_sword_attack = holySword.instantiate()

		var viewport_size = get_viewport().get_visible_rect().size
		var spawn_margin = 50 

		var spawn_x = randf_range(spawn_margin, viewport_size.x - spawn_margin)
		var spawn_y = -200 

		var spawn_position = player.global_position + Vector2(spawn_x - viewport_size.x / 2, spawn_y)
		
		holy_sword_attack.global_position = spawn_position
		holy_sword_attack.direction = Vector2.DOWN 
		holy_sword_attack.level = holy_sword_level
		
		get_parent().add_child(holy_sword_attack)
		holy_sword_ammo -= 1
		if holy_sword_ammo > 0:
			holySwordAttackTimer.start()
		else:
			holySwordAttackTimer .stop()

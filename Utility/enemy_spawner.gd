extends Node2D

@export var spawns: Array[Spawn_info] = []
@onready var player = get_tree().get_first_node_in_group("player")
@onready var gui_manager = get_tree().get_first_node_in_group("qui_manager")

@export var time = 0

var enemy_cap = 300
var enemies_to_spawn = []

signal changetime(time)

func _ready():
	connect("changetime", Callable(gui_manager, "change_time"))
	if player == null:
		print("ОШИБКА: Игрок не найден в группе Player!")
	else:
		print("Игрок найден: ", player.name)

func _on_timer_timeout() -> void:
	time += 1
	var viewport_size = get_viewport_rect().size * 1.2
	var my_children = get_children()
	
	for i in spawns:
		if time < i.time_start or time > i.time_end:
			continue
			
		if i.spawn_delay_counter < i.enemy_spawn_delay:
			i.spawn_delay_counter += 1
			continue
		
		i.spawn_delay_counter = 0
		
		var new_enemy = i.enemy
		var counter = 0
			
		while counter < i.enemy_num:
			if my_children.size() <= enemy_cap:
				var enemy = i.enemy.instantiate()
				enemy.global_position = get_spawn_position(viewport_size)
				add_child(enemy)
			else:
				enemies_to_spawn.append(new_enemy)
			counter += 1
			
	if my_children.size() <= enemy_cap and enemies_to_spawn.size() > 0:
		var spawn_number = clamp(enemies_to_spawn.size(), 1, 50) - 1
		var counter = 0
		
		while counter < spawn_number:
			var new_enemy = enemies_to_spawn[0].instantiate()
			new_enemy.global_position = get_spawn_position(viewport_size)
			add_child(new_enemy)
			enemies_to_spawn.remove_at(0)
			counter += 1
	emit_signal("changetime", time)

func get_spawn_position(viewport_size: Vector2) -> Vector2:
	var angle = randf() * TAU
	return player.global_position + Vector2.RIGHT.rotated(angle) * viewport_size.length() * 0.6

#func get_random_position():
	#var vpr = get_viewport_rect().size * randf_range(1.1, 1.4)
	#var top_left = Vector2(player.global_position.x - vpr.x/2, player.global_position.y - vpr.y/2)
	#var top_right = Vector2(player.global_position.x + vpr.x/2, player.global_position.y - vpr.y/2)
	#var bottom_left = Vector2(player.global_position.x - vpr.x/2, player.global_position.y + vpr.y/2)
	#var bottom_right = Vector2(player.global_position.x + vpr.x/2, player.global_position.y + vpr.y/2)
	#var pos_side = ["up", "down", "right", "left"].pick_random()
	#var spawn_pos1 = Vector2.ZERO
	#var spawn_pos2 = Vector2.ZERO
	#
	#match pos_side:
		#"up":
			#spawn_pos1 = top_left
			#spawn_pos2 = top_right
		#"down":
			#spawn_pos1 = bottom_left
			#spawn_pos2 = bottom_right
		#"right":
			#spawn_pos1 = top_right
			#spawn_pos2 = bottom_right
		#"left":
			#spawn_pos1 = top_left
			#spawn_pos2 = bottom_left
	#
	#var x_spawn = randf_range(spawn_pos1.x, spawn_pos2.x)
	#var y_spawn = randf_range(spawn_pos1.y, spawn_pos2.y)
	#
	#return Vector2(x_spawn, y_spawn)
		
			

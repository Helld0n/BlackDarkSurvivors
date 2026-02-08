extends Node2D

@export var player: Node2D
@export var spawn_distance: float = 800
@export var despawn_distance: float = 1000
@export var max_objects: int = 30
@export var collision_check_radius: float = 50.0

var spawned_objects = {}

func _ready():
	$CanvasModulate.color = Color(
		ProjectSettings.get_setting("display/brightness", 1.0),
		ProjectSettings.get_setting("display/brightness", 1.0),
		ProjectSettings.get_setting("display/brightness", 1.0)
	)
	
	if !player:
		player = get_parent().find_child("player")
	generate_initial_objects()
	
func _process(_delta):
	generate_objects_around_player()
	cleanup_distant_objects()
	
func generate_initial_objects():
	for i in range(max_objects / 2):
		var angle = randf() * TAU
		var distance = randf() * spawn_distance
		var pos = player.position + Vector2.RIGHT.rotated(angle) * distance
		try_spawn_object(pos)
		
func generate_objects_around_player():
	if spawned_objects.size() < max_objects:
		var angle = randf() * TAU
		var distance = randf_range(spawn_distance * 0.7, spawn_distance)
		var new_pos = player.position + Vector2.RIGHT.rotated(angle) * distance
		try_spawn_object(new_pos)
		
func cleanup_distant_objects():
	for pos_key in spawned_objects.keys():
		var obj_pos = str_to_vec(pos_key)
		if obj_pos.distance_to(player.position) > despawn_distance:
			var obj = spawned_objects[pos_key]
			if is_instance_valid(obj):
				obj.queue_free()
			spawned_objects.erase(pos_key)
			
func try_spawn_object(pos: Vector2):
	var pos_key = vec_to_str(pos)
	if !spawned_objects.has(pos_key) and is_position_free(pos):
		var obj = spawn_random_object(pos)
		if obj:
			spawned_objects[pos_key] = obj
			setup_object_collision(obj)
			
func is_position_free(pos: Vector2) -> bool:
	var space = get_world_2d().direct_space_state
	var params = PhysicsPointQueryParameters2D.new()
	params.position = pos
	params.collision_mask = 0b1
	params.collide_with_areas = true
	params.collide_with_bodies = true
	return space.intersect_point(params).is_empty()
	
func setup_object_collision(obj: Node2D):
	if obj.has_node("Area2D"):
		var area = obj.get_node("Area2D")
		
		area.set_collision_layer_value(5, true)
		area.set_collision_mask_value(2, true)
		
		if !area.body_entered.is_connected(_on_body_entered):
			area.body_entered.connect(_on_body_entered.bind(obj))
			
func spawn_random_object(pos: Vector2) -> Node2D:
	var scenes = [
		preload("res://Enviroment/boulder_1.tscn"),
		preload("res://Enviroment/boulder_2.tscn"),
		preload("res://Enviroment/boulder_3.tscn"),
		preload("res://Enviroment/tree_1.tscn"),
		preload("res://Enviroment/tree_2.tscn"),
		preload("res://Enviroment/tree_3.tscn")
	]
	
	var selected_scene = scenes[randi() % scenes.size()]
	var obj = selected_scene.instantiate()
	obj.position = pos
	add_child(obj)
	return obj
	
func _on_body_entered(body: Node, obj: Node2D):
	print("Body is entered: ", obj.name, " - ", body.name)
	
func vec_to_str(vec: Vector2) -> String:
	return "%d_%d" % [int(vec.x), int(vec.y)]

func str_to_vec(s: String) -> Vector2:
	var parts = s.split("_")
	return Vector2(float(parts[0]), float(parts[1]))

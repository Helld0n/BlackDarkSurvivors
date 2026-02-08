extends Area2D

var level = 1
var hp = 1
var damage = 3
var attack_size = 1.0
var throw_speed = 200
var return_speed = 150
var rotation_speed = 10
var max_distance = 300

var direction = Vector2.RIGHT
var velocity = Vector2.ZERO
var is_returning = false
var distance_traveled = 0.0

@onready var player = get_tree().get_first_node_in_group("player")

@onready var sprite = $Sprite2D
@onready var collision = $CollisionShape2D
@onready var return_timer = $ReturnTimer

signal remove_from_array(object)

func _ready():
	print("Thor's hammer created at position: ", global_position)
	
	match level:
		1:
			damage = 5 * player.damage_modifer
			attack_size = 0.3 * (1 + player.spell_size)
			max_distance = 300
		2:
			damage = 12 * player.damage_modifer
			attack_size = 0.6 * (1 + player.spell_size)
			max_distance = 450
		3:
			damage = 16 * player.damage_modifer
			attack_size = 0.7 * (1 + player.spell_size)
			max_distance = 550
		4:
			damage = 20 * player.damage_modifer
			attack_size = 0.8 * (1 + player.spell_size)
			max_distance = 700
			
			
	var player_direction = Vector2.RIGHT if player.sprite.flip_h else Vector2.LEFT
	var random_angle = deg_to_rad(randf_range(-70, 70))
	var throw_direction = player_direction.rotated(random_angle)
	
	velocity = throw_direction * throw_speed
	rotation = throw_direction.angle()
	
	return_timer.wait_time = max_distance / throw_speed
	return_timer.start()
	
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1,1) * attack_size, 1).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	tween.play()

func _physics_process(delta: float) -> void:
	if is_returning:
		var return_dir = global_position.direction_to(player.global_position)	
		velocity = return_dir * return_speed
		
		if global_position.distance_to(player.global_position) < 20:
			catch()
	else:
		distance_traveled += velocity.length() * delta
		
		if distance_traveled >= max_distance:
			start_returning()
	
	sprite.rotation += rotation_speed * delta
	global_position += velocity * delta
	
func start_returning():
	if is_returning:
		return
	
	is_returning = true
	return_timer.stop()
	
func catch():
	emit_signal("remove_from_array", self)
	queue_free()
	
func _on_return_timer_timeout() -> void:
	start_returning()

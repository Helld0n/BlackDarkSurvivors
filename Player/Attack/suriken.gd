extends Area2D

var level = 1
var speed = 50
var damage = 5
var attack_size = 1.0
var lifetime = 3.0
var spin_speed = 30
var direction = Vector2.RIGHT
var max_distance_from_player = 400

@onready var screen_size = get_viewport_rect().size
@onready var lifeTimer = $LifeTimer
@onready var sprite = $Sprite2D
@onready var player = get_tree().get_first_node_in_group("player")

var spr_sur_2 = preload("res://Textures/Items/Weapons/suriken_2.png")
var spr_sur_3 = preload("res://Textures/Items/Weapons/suriken_3.png")

signal remove_from_array(object)

func _ready() -> void:
	lifeTimer.start(lifetime)
	
	direction = (position - player.position).normalized()
	rotation = direction.angle() + PI
	
	scale = Vector2.ONE * (1 + player.spell_size)
	
	match level:
		1:
			damage = 3 * player.damage_modifer
			speed = 80
			attack_size = 1.0 * (1 + player.spell_size)
		2:
			damage = 7 * player.damage_modifer
			speed = 90
			attack_size = 1.0 * (1 + player.spell_size)
			spin_speed += 5
			
			sprite.texture = spr_sur_2
		3:
			damage = 9 * player.damage_modifer
			speed = 100
			attack_size = 1.0 * (1 + player.spell_size)
			spin_speed += 5
			
			sprite.texture = spr_sur_3
		4:
			damage = 12 * player.damage_modifer
			speed = 120
			attack_size = 1.0 * (1 + player.spell_size)
			spin_speed += 5
			
			sprite.texture = spr_sur_3
			
			
	var tween =  create_tween()
	tween.tween_property(self, "scale", Vector2(1, 1) * attack_size, 1).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	tween.play()
	
	
func _physics_process(delta: float) -> void:
	position += direction * speed * delta 
	rotation += spin_speed * delta
	
	direction = (position - player.position).normalized()
	
	if position.distance_to(player.position) > max_distance_from_player:
		queue_free()
		

func _on_life_timer_timeout() -> void:
	emit_signal("remove_from_array", self)
	queue_free()

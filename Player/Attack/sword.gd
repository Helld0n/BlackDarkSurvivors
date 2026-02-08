extends Area2D

var level = 1
var hp = 1
var damage = 5
var attack_size = 1.0
var throw_speed = 300
var rotation_speed = 10
var max_fall_speed = 400

var direction = Vector2.UP
var velocity = Vector2.ZERO
var is_falling = false
var lifetime = 3

@onready var player = get_tree().get_first_node_in_group("player")

@onready var sprite = $Sprite2D
@onready var lifetime_timer = $LifeTimer
@onready var collision = $CollisionShape2D

var spr_sword_2 = preload("res://Textures/Items/Weapons/sword_1.png")
var spr_sword_3 = preload("res://Textures/Items/Weapons/sword_3.png")

signal remove_from_array(object)

func _ready():
	print("Sword created at position: ", global_position)
	
	match level:
		1:
			hp = 1 + player.pierce_modifier
			damage = 8 * player.damage_modifer
			attack_size = 1.0 * (1 + player.spell_size)
		2:
			hp = 2 + player.pierce_modifier
			damage = 12 * player.damage_modifer
			attack_size = 1.1 * (1 + player.spell_size)
			
			sprite.texture = spr_sword_2
		3:
			hp = 3 + player.pierce_modifier
			damage = 16 * player.damage_modifer
			attack_size = 1.2 * (1 + player.spell_size)
			
			sprite.texture = spr_sword_3
		4:
			hp = 4 + player.pierce_modifier
			damage = 20 * player.damage_modifer
			attack_size = 1.3 * (1 + player.spell_size)
			
			sprite.texture = spr_sword_3
			
	velocity = direction * throw_speed
	
	lifetime_timer.wait_time = lifetime
	lifetime_timer.start()
	
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1,1) * attack_size, 1).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	tween.play()
	
func _physics_process(delta):
	if not is_falling and velocity.y < throw_speed:
		velocity.y += gravity * delta
		if velocity.y >= 0:
			is_falling = true
	elif is_falling:
		velocity.y = min(velocity.y + gravity * delta, max_fall_speed)
		
	sprite.rotation += rotation_speed * delta
	collision.rotation = sprite.rotation
	position += velocity * delta

func enemy_hit(charge = 1):
	hp -= charge
	if hp <= 0:
		emit_signal("remove_from_array", self)
		queue_free()
		
func _on_life_timer_timeout():
	queue_free()
			
		
	

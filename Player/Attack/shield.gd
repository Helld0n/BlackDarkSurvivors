extends Area2D

var level = 1
var damage = 1
var attack_size = 1.0
var speed = 1.0
var radius = 50.0
var knockback_amount = 1.5

var angle = Vector2.ZERO

var base_angle = 0
var current_angle = 0
var angular_speed = 2.0
var active = true

@onready var player = get_tree().get_first_node_in_group("player")
@onready var sprite = $Sprite2D
@onready var collision = $CollisionShape2D

var spr_shield_late = preload("res://Textures/Items/Weapons/shield_02.png")

func _ready():
	update_shield()
	
func update_shield():
	match level:
		1:
			damage = 3 * player.damage_modifer
			attack_size = 1.2
			speed = 1.0
			radius = 30
			knockback_amount = 40
		2:
			damage = 7 * player.damage_modifer
			attack_size = 1.4
			speed = 1.2
			radius = 60
			knockback_amount = 45
		3:
			damage = 9 * player.damage_modifer
			attack_size = 1.6
			speed = 1.3
			radius = 70
			knockback_amount = 50
			
			sprite.texture = spr_shield_late
		4:
			damage = 12 * player.damage_modifer
			attack_size = 1.8
			speed = 1.5
			radius = 90
			
			sprite.texture = spr_shield_late
			
	scale = Vector2(1.0, 1.0) * attack_size
	if collision and collision.shape is CircleShape2D:
		collision.shape.radius = 8 * attack_size
		
func _physics_process(delta: float) -> void:
	if not active or not is_instance_valid(player):
		return
		
	current_angle += angular_speed * speed * delta
	var final_angle = base_angle + current_angle
	var offset = Vector2(cos(final_angle), sin(final_angle)) * radius
	global_position = player.global_position + offset
	rotation = final_angle
	sprite.rotation = -rotation
	sprite.flip_h = cos(final_angle) < 0
	
	angle = Vector2(cos(final_angle), sin(final_angle))
	

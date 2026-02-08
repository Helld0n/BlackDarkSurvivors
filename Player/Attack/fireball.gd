extends Area2D

var level = 1
var hp = 9999
var speed = 100
var damage = 8
var attack_size = 1.0
var distance_traveled= 0
var max_distance = 500
var direction: Vector2


@onready var player = get_tree().get_first_node_in_group("player")
@onready var fire_explosion_on_end = $ExplosionEffect
@onready var fire_effect = $FireballMoveEffect
@onready var sprite = $Sprite2D

func _ready():
	match level:
		1:
			hp = 9999 + player.pierce_modifier
			speed = 100
			damage = 10 * player.damage_modifer
			attack_size = 1.0 * (1 + player.spell_size)
			
			
		2:
			hp = 9999 + player.pierce_modifier
			speed = 100
			damage = 25 * player.damage_modifer
			attack_size = 1.2 * (1 + player.spell_size)
		3:
			hp = 9999 + player.pierce_modifier
			speed = 100
			damage = 30 * player.damage_modifer
			attack_size = 1.4 * (1 + player.spell_size)
		4:
			hp = 9999 + player.pierce_modifier
			speed = 100
			damage = 40 * player.damage_modifer
			attack_size = 1.06* (1 + player.spell_size)
			
	scale = Vector2(1, 1) * attack_size
	
	if fire_effect:
		
		fire_effect.direction = direction
		
		fire_effect.spread = 45
		
		fire_effect.emitting = true
		
	$LifetimeTimer.start()
	
	
func _physics_process(delta):
	var movement = direction * speed * delta
	
	position += movement
	distance_traveled += movement.length()
	
	if distance_traveled >= max_distance:
		queue_free()
		
	if fire_effect:
		fire_effect.direction = direction
		
func _on_lifetime_timer_timeout():
	fire_explosion_on_end.position = Vector2.ZERO
	fire_explosion_on_end.rotation = direction.angle()
	fire_explosion_on_end.emitting = true
	
	remove_child(fire_explosion_on_end)
	get_parent().add_child(fire_explosion_on_end)
	
	queue_free()

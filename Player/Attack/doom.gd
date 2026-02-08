extends Area2D

var level = 1
var damage = 10
var hp = 1
var attack_size = 1
var duration = 5.0

@onready var player = get_tree().get_first_node_in_group("player")

@onready var sprite = $Sprite2D
@onready var lifetime = $LifeTimer
@onready var collision = $CollisionShape2D
@onready var anim_player = $AnimationPlayer
@onready var explosion_effect = $ExplosionEffect

signal remove_from_array(object)

func _ready():

	match level:
		1:
			hp = 3 + player.pierce_modifier
			damage = 10 * player.damage_modifer
			attack_size = 0.5 * (1 + player.spell_size)
			duration = 5.0
		2:
			hp = 6 + player.pierce_modifier
			damage = 13 * player.damage_modifer
			attack_size = 1.1 * (1 + player.spell_size)
			duration = 5.5
		3:
			hp = 9 + player.pierce_modifier
			damage = 20 * player.damage_modifer
			attack_size = 1.2 * (1 + player.spell_size)
			duration = 6.0
		4:
			hp = 12 + player.pierce_modifier
			damage = 25 * player.damage_modifer
			attack_size = 1.3 * (1 + player.spell_size)
			duration = 7.0
			
	lifetime.wait_time = duration
	lifetime.start()
	
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1,1) * attack_size, 1).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	tween.play()
	
	anim_player.play("doom_cast")
	
func _on_life_timer_timeout() -> void:
	explosion_effect.emitting = true
	remove_child(explosion_effect)
	get_parent().add_child(explosion_effect)
	queue_free()
	
func enemy_hit(charge = 1):
	hp -= charge
	if hp <= 0:
		explosion_effect.emitting = true
		remove_child(explosion_effect)
		get_parent().add_child(explosion_effect)
		emit_signal("remove_from_array", self)
		queue_free()
	

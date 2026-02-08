
extends CharacterBody2D

@export var movement_speed = 20.0
@export var hp = 10
@export var knockback_recovery = 3.5
@export var experience = 1
@export var enemy_damage = 1
@export var mini_boss = false

var knockback = Vector2.ZERO

signal remove_from_array(object)

@onready var player = get_tree().get_first_node_in_group("player")
@onready var loot_base = get_tree().get_first_node_in_group("loot")
@onready var gui_manager = get_tree().get_first_node_in_group("qui_manager")
@onready var sprite = $Sprite2D
@onready var anim = $AnimationPlayer
@onready var snd_hit = $snd_hit
@onready var hitBox = $Hitbox
@onready var hurtbox = $HurtBox
@onready var hideTimer = $HideTimer
@onready var collision = $CollisionShape2D

var screen_size

var death_anim = preload("res://Enemy/explosion.tscn")
var exp_gem = preload("res://Objects/experiance_gem.tscn")
var food = preload("res://Objects/food.tscn")
var reward_chest = preload("res://Objects/chest.tscn")

var damage_text_pool = []
const POOL_SIZE = 10

var original_modulate: Color

func _ready() -> void:
	original_modulate = $Sprite2D.modulate
	anim.play("walk")
	hitBox.damage = enemy_damage
	screen_size = get_viewport_rect().size

	for i in range(POOL_SIZE):
		var damage_text = preload("res://Player/GUI/damage_text.tscn").instantiate()
		damage_text_pool.append(damage_text)
	
func get_damage_text_from_pool():
	for text in damage_text_pool:
		if not text.is_inside_tree():
			return text
	
	var new_text = preload("res://Player/GUI/damage_text.tscn").instantiate()
	damage_text_pool.append(new_text)
	return new_text

func _process(_delta: float) -> void:
	var distance = global_position.distance_to(player.global_position)
	sprite.visible = distance < 1000

func _physics_process(_delta: float) -> void:
	knockback = knockback.move_toward(Vector2.ZERO, knockback_recovery)
	var direction = global_position.direction_to(player.global_position)
	velocity = direction * movement_speed
	velocity += knockback
	move_and_slide()
	
	if direction.x > 0.1:
		sprite.flip_h = true
	elif direction.x < -0.1:
		sprite.flip_h = false

func death():
	emit_signal("remove_from_array", self)
	var enemy_death = death_anim.instantiate()
	enemy_death.scale = sprite.scale
	enemy_death.global_position = global_position
	get_parent().call_deferred("add_child", enemy_death)
	print("Enemy position: ", global_position)
	var new_gem = exp_gem.instantiate()
	new_gem.global_position = global_position
	new_gem.experience = experience
	print("Gem position after spawn: ", new_gem.global_position)
	loot_base.call_deferred("add_child", new_gem)
	
	var base_chance = 70
	var adjusted_chance = base_chance - player.luck
	
	var rand_num = randi() % max(adjusted_chance, 10)
	if rand_num == 1:
		var new_food = food.instantiate()
		new_food.global_position = global_position
		loot_base.call_deferred("add_child", new_food)
	
	if mini_boss:
		var chest = reward_chest.instantiate()
		chest.global_position = global_position
		loot_base.call_deferred("add_child", chest)
	
	gui_manager.kill_count += 1
	gui_manager.update_kill_count()
	queue_free()

func _on_hurt_box_hurt(damage: Variant, angle: Variant, knockback_amount: Variant) -> void:
	hp -= damage
	
	var damage_text = get_damage_text_from_pool()
	add_child(damage_text)
	damage_text.display(damage)
	
	knockback = angle * knockback_amount
	
	var flash_duration: float = 0.1
	var restore_speed: float = 0.5
	var tween = create_tween().set_trans(Tween.TRANS_SINE)
	
	tween.tween_property($Sprite2D, "modulate",
	Color(10, 10, 10, 1),
	flash_duration * 0.5)

	tween.tween_property($Sprite2D, "modulate",
	original_modulate,
	flash_duration * restore_speed)
	
	if hp <= 0:
		await get_tree().create_timer(0.10).timeout
		death()
	else:
		snd_hit.play()
		
func frame_save(amount = 20):
	var rand_disable = randi() % 100
	
	if rand_disable < amount:
		collision.call_deferred("set", "disabled", true)
		anim.stop()
		
func _on_hide_timer_timeout() -> void:
	var distance = global_position.distance_to(player.global_position)
	var active_distance = max(screen_size.x, screen_size.y) * 1.5
	
	if distance > active_distance:
		visible = false
		collision.disabled = true
		set_physics_process(false)
	else:
		visible = true
		collision.disabled = false
		set_physics_process(true)

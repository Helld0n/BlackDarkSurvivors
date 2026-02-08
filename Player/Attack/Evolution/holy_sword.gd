#holy_sword.gd

extends Area2D

var level = 1
var damage = 5
var attack_size = 1.0
var throw_speed = 300
var max_fall_speed = 400

var direction = Vector2.UP
var velocity = Vector2.ZERO
var is_falling = false
var lifetime = 3 

@onready var player = get_tree().get_first_node_in_group("player")

@onready var sprite = $Sprite2D
@onready var lifetime_timer = $LifeTimer
@onready var collision = $CollisionShape2D
@onready var particles = $GPUParticles2D

func _ready():
	print("HolySword created at position: ", global_position)
	match level:
		1:
			damage = 80 * player.damage_modifer
			attack_size = 0.7 * (1 + player.spell_size)

	velocity = direction * throw_speed

	lifetime_timer.wait_time = lifetime
	lifetime_timer. start()
			
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1,1) * attack_size, 1).set_trans(Tween.TRANS_QUINT) .set_ease(Tween.EASE_OUT)
	tween.play()
			
func _physics_process(delta):

	if not is_falling and velocity.y < throw_speed:
		velocity.y += gravity * delta
		if velocity.y >= 0:
			is_falling = true
	elif is_falling:
		velocity.y = min(velocity.y + gravity * delta, max_fall_speed)
		
	position += velocity * delta

func _on_life_timer_timeout():
	queue_free()

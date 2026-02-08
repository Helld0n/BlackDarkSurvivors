extends Area2D

var level = 1
var damage = 5
var attack_size = 1.0

@onready var player = get_tree().get_first_node_in_group("player")

@onready var sprite = $Sprite2D
@onready var anim = $AnimationPlayer
@onready var collision = $CollisionShape2D
@onready var aura = $Aura
@onready var aura_particles = $AuraParticles

func _ready():
	print("Light created at position: ", global_position)
	
	match level:
		1:
			damage = 1 * player.damage_modifer
			attack_size = 0.5 * (1 + player.spell_size)
		2:
			damage = 12 * player.damage_modifer
			attack_size = 1.0 * (1 + player.spell_size)
		3:
			damage = 16 * player.damage_modifer
			attack_size = 1.5 * (1 + player.spell_size)
		4:
			damage = 20 * player.damage_modifer
			attack_size = 2.0 * (1 + player.spell_size)
		
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1,1) * attack_size, 1).set_trans(Tween.TRANS_QUINT) .set_ease(Tween.EASE_OUT)
	tween.play()
	
	anim.play("aura_rotation")
	
func _physics_process(delta: float) -> void:
	global_position = player.global_position

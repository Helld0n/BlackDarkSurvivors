extends Area2D

var target = null
var speed = -1

@onready var sprite = $Sprite2D
@onready var collision = $CollisionShape2D
@onready var sound = $snd_collected

@onready var player = get_tree().get_first_node_in_group("player")

func collect():
	sound.play()
	collision.call_deferred("set", "disabled", true)
	sprite.visible = false
	
	return 20
	
func _physics_process(delta: float) -> void:
	if target != null:
		global_position = global_position.move_toward(target.global_position, speed)
		speed += 2 * delta

func _on_snd_collected_finished() -> void:
	queue_free()

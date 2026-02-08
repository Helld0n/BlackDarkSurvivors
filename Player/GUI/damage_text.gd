extends Node2D

@onready var label_damage = $lbl_damage
@onready var anim = $AnimationPlayer

func display(damage: int):
	label_damage.text = str(damage)
	
	if damage > 10:
		label_damage.modulate = Color.GOLD
	
	position.x += randf_range(-10, 10)
	
	anim.play("float")
	
	await anim.animation_finished
	#queue_free()
	

#chest.gd

extends Area2D

@onready var gui_manager = get_tree().get_first_node_in_group("qui_manager")
@onready var upgrade_manager = get_tree().get_first_node_in_group("upgrade_manager")
@onready var label = $Label
@onready var anim = $AnimationPlayer
var player_in_range = false

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_in_range = true
		label.show()
	
func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_in_range = false
		label.hide()

func _input(event: InputEvent) -> void:
	if player_in_range and event.is_action_pressed("interact"):
		anim.play("open")
		
		gui_manager.rewardPanel.visible = false
		gui_manager.rewardPanel.position= Vector2(800, 50)
		gui_manager.acceptReward.visible = false
		gui_manager.chest_itemname_label.text = ""
		gui_manager.chestRewardDescription.text = "Получите случайное оружие, улучшите его или даже больше!"
		gui_manager.reward_panel()

		set_process_input(false)
		label.hide()

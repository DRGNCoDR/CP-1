extends Node2D

func _on_warrior_button_up():
	PlayerVars.setPlayer("Warrior")	
	get_tree().change_scene_to_file("res://scenes/views/hud.tscn")

func _on_mage_button_up() -> void:
	PlayerVars.setPlayer("Mage")
	get_tree().change_scene_to_file("res://scenes/views/hud.tscn")

func _on_ranger_button_up() -> void:
	PlayerVars.setPlayer("Ranger")
	get_tree().change_scene_to_file("res://scenes/views/hud.tscn")

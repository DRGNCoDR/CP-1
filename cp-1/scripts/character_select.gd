extends Node2D
#TODO Convert playerVars to read from a csv/json file so that we can add new ones or make updates on the fly

func _on_warrior_button_up():
	PlayerVars.plAttk = 10
	PlayerVars.plDef = 1
	PlayerVars.plClassName = "Warrior"
	PlayerVars.currentRound = 0
	get_tree().change_scene_to_file("res://scenes/views/hud.tscn")


func _on_mage_button_up() -> void:
	PlayerVars.plAttk = 1
	PlayerVars.plDef = 10
	PlayerVars.plClassName = "Mage"	
	PlayerVars.currentRound = 0
	get_tree().change_scene_to_file("res://scenes/views/hud.tscn")


func _on_ranger_button_up() -> void:
	PlayerVars.plAttk = 5
	PlayerVars.plDef = 5
	PlayerVars.plClassName = "Ranger"	
	PlayerVars.currentRound = 0
	get_tree().change_scene_to_file("res://scenes/views/hud.tscn")

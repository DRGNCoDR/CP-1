extends Node

func _on_player_class_ready() :
	#Setting HUD Player Info based on singleton values
	$"Player Class".text = "Class: " + str(PlayerVars.plClassName)
	$"Player Attack".text = str(PlayerVars.plAttk)
	$"Player Defense".text = str(PlayerVars.plDef)

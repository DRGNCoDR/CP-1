extends Node
#Player Global Variables
var plAttk = 0
var plDef = 0
var plClassName = ""

var currentRound = 0
var maxRounds = 10

func setPlayer(className):
#TODO Convert playerVars to read from a csv/json file so that we can add new ones or make updates on the fly
	match className:
		"Warrior":
			PlayerVars.plAttk = 10
			PlayerVars.plDef = 1
			PlayerVars.plClassName = "Warrior"
			PlayerVars.currentRound = 0
		"Mage":
			PlayerVars.plAttk = 1
			PlayerVars.plDef = 10
			PlayerVars.plClassName = "Mage"	
			PlayerVars.currentRound = 0
		"Ranger":
			PlayerVars.plAttk = 5
			PlayerVars.plDef = 5
			PlayerVars.plClassName = "Ranger"	
			PlayerVars.currentRound = 0

extends Sprite2D
@export_category("Card Details")
@export var cardNames = ["Ghost", "Litch", "Dragon", "Pheonix", "Minotaur"]

var rng = RandomNumberGenerator.new()
var currentCard = 0
var attack = "0"
var magic = "0"

#convert this to load from a file
enum selectedCard  { Ghost,	Litch,	Dragon,	Pheonix, Minotar}

#Click on the deck
func _on_draw_card_button_up():		
	getSelectedCard()
	#show the card
	$".".visible = true;

func getNextCard():
	var cardNameCount = cardNames.size() - 1 
	var cardSelected = rng.randi_range(0, cardNameCount)	
	
	UpdateRound()
	
	return cardSelected

func setCardProperties(cardNameInx):	
	$Name.text = cardNames[cardNameInx]
	$Magic.text = magic
	$Physical.text = attack

func getSelectedCard():
	var cardSelected = getNextCard()
	
	#Set the values based on the selected card
	match  cardNames[cardSelected]:
		"Ghost":
			currentCard = selectedCard.Ghost
			attack = "3"
			magic = "5"
		"Litch":
			currentCard = selectedCard.Litch
			attack = "3"
			magic = "10"
		"Dragon":
			currentCard = selectedCard.Dragon
			attack = "10"
			magic = "10"
		"Pheonix":
			currentCard = selectedCard.Pheonix
			attack = "5"
			magic = "5"
		"Minotaur":
			currentCard = selectedCard.Minotar
			attack = "10"
			magic = "1"

	setCardProperties(currentCard)

func UpdateRound() :
	#Round Number Update
	PlayerVars.currentRound += 1
	
	if (PlayerVars.currentRound <= PlayerVars.maxRounds):
		$"../RoundNumber".text = str(PlayerVars.currentRound)
	else:
		get_tree().change_scene_to_file("res://scenes/views/MainMenu.tscn")	
		
		

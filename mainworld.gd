extends Node2D

@onready var win_label = $Label
@onready var score_label = $ScoreLabel

var total_coins = 0

func _ready():
	# Count how many coins we started with
	total_coins = get_tree().get_nodes_in_group("coins").size()

func _process(delta):
	# Count remaining coins
	var current_coins = get_tree().get_nodes_in_group("coins").size()
	var collected = total_coins - current_coins
	
	# Update score text on screen
	score_label.text = "Coins: " + str(collected) + " / " + str(total_coins)
	
	# Check for win condition
	if current_coins == 0:
		win_label.visible = true

extends Node

var save_data: saveData

var currentScore = 0 #stores the current score
var resultScore = 0 #stores the result score, wich is the current score
var bestScore = 0 #stores the best score

func _ready():
	save_data = saveData.load_or_create() 
	bestScore = save_data.best_score

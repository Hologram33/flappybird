extends Node

@onready var score_label: Label = $"../ScoreLabel"
@onready var result_score: Label = $resultMenu/VBoxContainer_result_cointainer/result_score
@onready var result_best_score: Label = $resultMenu/VBoxContainer_result_cointainer/result_bestScore
@onready var bird: CharacterBody2D = $"../Bird"
@onready var result_menu: ColorRect = $resultMenu

#on death, start
func _ready() -> void:
	result_score.text = str(Global.currentScore) #show current score
	result_best_score.text = str(Global.bestScore) #show best score
	
	bird.gameOver.connect(showResults) #on signal gameOver call func. showResults

func showResults() -> void:
	result_menu.position = Vector2(170.5, 300) #spawn result menu pos.
	
	if Global.currentScore >= Global.bestScore:
		Global.bestScore = Global.currentScore #change best score with current score if greater or equal
		Global.save_data.best_score = Global.bestScore #save best score in save data
		Global.save_data.save() #save all data
		result_score.text = str(Global.resultScore) #show result score
		result_best_score.text = str(Global.bestScore) #show new result best score
	elif Global.currentScore == 0:
		Global.resultScore = 0 #set result score = 0
		result_score.text = str(Global.resultScore) #show result score
		result_best_score.text = str(Global.bestScore) #show prev. best score
	else:
		result_score.text = str(Global.resultScore) #show result score
		result_best_score.text = str(Global.bestScore) #show prev. best score

extends Node
@export var Pipe: PackedScene
@onready var score_label: Label = $"../ScoreLabel"
@onready var bird: CharacterBody2D = $"../Bird"
@onready var a_add_score: AudioStreamPlayer = $"../Audios/AAddScore"

#game over state
var game_over = false

#pipe scene
var pipe_obj = preload("res://scenes/pipe.tscn")
#coin scene
var scoreBox_obj = preload("res://scenes/scoreBox.tscn")

#pipes
var Pipe1 = pipe_obj.instantiate()
var Pipe2 = pipe_obj.instantiate()
var Pipe3 = pipe_obj.instantiate()
var Pipe4 = pipe_obj.instantiate()
var Pipe5 = pipe_obj.instantiate()

#score boxes
var scoreBox1 = scoreBox_obj.instantiate()
var scoreBox2 = scoreBox_obj.instantiate()
var scoreBox3 = scoreBox_obj.instantiate()
var scoreBox4 = scoreBox_obj.instantiate()
var scoreBox5 = scoreBox_obj.instantiate()

#pipes array
var pipeArray = [Pipe1, Pipe2, Pipe3, Pipe4, Pipe5]
#score boxes array
var scoreBoxArray = [scoreBox1, scoreBox2, scoreBox3, scoreBox4, scoreBox5]

#random pipe gap position on Y
var rng = RandomNumberGenerator.new() #random generator
var rngMin = -250
var rngMax = 250
var pipeGap

#default pos
var startPosX = 720 #start pos
var startPosY = 480 #center of the screen
var pipeSpacing = 0 #pipe spacing
var spacing = 350 #spacing between pipes

#speed of the game
var deltaSpeed = 3

func _ready() -> void:
	Global.currentScore = 0 #reset current score
	for i in range(scoreBoxArray.size()):
		scoreBoxArray[i].addScore.connect(onAddScore) #add signals for each area (scoreBox.gd)
		
	initPipes_and_scoreBoxes() #init pipes and score boxes
	
	bird.gameOver.connect(onDeath) #add signal gameOver from bird.gd and call function onDeath from pipe_manager.gd

func initPipes_and_scoreBoxes() -> void:
	pipeGap = rng.randf_range(rngMin,rngMax)
	for i in range(pipeArray.size()):
		#set pos. of pipes
		pipeArray[i].position.x = startPosX + pipeSpacing
		pipeArray[i].position.y = startPosY + pipeGap
		#set pos. of coins in the middle of the pipes origin
		scoreBoxArray[i].position.x = startPosX + pipeSpacing
		scoreBoxArray[i].position.y = startPosY + pipeGap
		
		add_child(pipeArray[i]) #spawn pipes
		add_child(scoreBoxArray[i]) #spawn coins
		
		pipeSpacing = pipeSpacing + spacing #add spacing
		pipeGap = rng.randf_range(rngMin,rngMax) #randomize pipe's gap pos.
		
func _physics_process(_delta: float) -> void:
	#check if the game is not over
	if(game_over == false):
		for i in range(pipeArray.size()): #for each pipe
			var current_pipe = pipeArray[i] #get the current pipe
			
			#calculate the index of the next pipe.
			#if at the end goes back to pipe 0
			#(0 + 1) % 5 => 1 % 5 = 1 <-----+
			#(1 + 1) % 5 => 2 % 5 = 2		|
			#(2 + 1) % 5 => 3 % 5 = 3		| (looping) 
			#(3 + 1) % 5 => 4 % 5 = 4		|
			#(4 + 1) % 5 => 5 % 5 = 0 ------+
			var next_pipeIndex = (i + 1) % pipeArray.size()
			#same for score boxes
			var next_scoreBoxIndex = (i + 1) % scoreBoxArray.size()
			
			#retrieve the next pipe and next score box using the calculated indices
			var next_pipe = pipeArray[next_pipeIndex]
			var next_scoreBox = scoreBoxArray[next_scoreBoxIndex]
			
			#calculate the horizontal distance between the current pipe and the next pipe
			var pipeDistance = abs(current_pipe.position.x - next_pipe.position.x)
		
			if pipeDistance >= spacing: #checks if the distance between pipes is equal
				next_pipe.position.x -= deltaSpeed #decrease the pos. of pipe
				next_scoreBox.position.x -= deltaSpeed #decrease the pos. of score box
			
			if pipeArray[i].position.x <= -startPosX: #checks if pipe has it's initial position but negative
				pipeArray[i].position.x = startPosX #reset pipe pos. X with default value
				pipeArray[i].position.y = startPosY #reset pipe pos. Y with default value
			
				scoreBoxArray[i].active = 1 #reset score box to 
				scoreBoxArray[i].position.x = startPosX #reset score box pos. X with default value
				scoreBoxArray[i].position.y = startPosY #reset score box pos. Y with default value
			
				pipeGap = rng.randf_range(rngMin,rngMax) #randomize pipe's gap position
				pipeArray[i].position.y = startPosY + pipeGap #set pipe's gap position
				scoreBoxArray[i].position.y = startPosY + pipeGap #set score box position

func onAddScore() -> void:
	Global.currentScore = Global.currentScore + 1 #updates current score
	Global.resultScore = Global.currentScore #update result score
	a_add_score.play() #play score sound
	var stringScore =str(Global.resultScore) #parse the result score to string
	score_label.text = stringScore #set score label

func onDeath() -> void:
	game_over = true #game has ended

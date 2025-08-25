extends Sprite2D
@onready var bird: CharacterBody2D = $"../Bird"
@onready var ground: Sprite2D = $"."

var resetPosX
var speed = 1.5

var dead = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	resetPosX = ground.position.x
	bird.gameOver.connect(onDeathGround)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if dead == false:
		ground.position.x -= speed
	
		if(ground.position.x <= -ground.position.x):
			ground.position.x = resetPosX

func onDeathGround() -> void:
	dead = true

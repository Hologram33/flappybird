extends Sprite2D

@onready var ground_main_menu: Sprite2D = $"."

var resetPosX
var speed = 1.5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	resetPosX = ground_main_menu.position.x
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	ground_main_menu.position.x -= speed
	
	if(ground_main_menu.position.x <= -ground_main_menu.position.x):
		ground_main_menu.position.x = resetPosX

extends CharacterBody2D
@onready var sprite_2d: AnimatedSprite2D = $Sprite2D
@onready var a_add_score: AudioStreamPlayer = $"../Audios/AAddScore"
@onready var a_jump: AudioStreamPlayer = $"../Audios/AJump"
@onready var a_dead: AudioStreamPlayer = $"../Audios/ADead"
@onready var flash_screen: ColorRect = $"../FlashScreen"
@onready var animation_player_flash: AnimationPlayer = $"../FlashScreen/AnimationPlayer_Flash"

signal gameOver #signal with the state of game over
const JUMP_VELOCITY = -400.0 #jump height
var dead = false #condition if player is dead or not
var oneTimeDeathSound = 1 #condition to play the sound just once

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	if(dead == false):
		if (Input.is_action_just_pressed("ui_accept") || Input.is_action_just_pressed("click_jump")) and !is_on_floor():
			velocity.y = JUMP_VELOCITY #jump
			a_jump.play() #play jump audio
			
		#rotate sprite based on velocity
		if velocity.y < 0:
			sprite_2d.rotation_degrees = -20
		elif velocity.y > 0:
			sprite_2d.rotation_degrees = 20
		else:
			sprite_2d.rotation_degrees = 0
			
	if is_on_floor() or is_on_ceiling() or is_on_wall():
		dead = true
		
		if oneTimeDeathSound == 1: #allow just one time
			animation_player_flash.active = true #set screen flash active
			animation_player_flash.play("flash") #play flash animation
			a_dead.play() #play death audio
			oneTimeDeathSound = 0 #lock to not allow looping the instructions again
			
		collision_mask = 1 #allow wich collision mask to ignore
		sprite_2d.stop() #stop bird sprite animation
		sprite_2d.rotation_degrees = 90 #rotate bird sprite
		gameOver.emit() #emit signal
		move_and_slide() #defaul engine movement
	else:
		move_and_slide() #defaul engine movement

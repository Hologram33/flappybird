extends Area2D

signal addScore

@export var active = 1 #able to edit from everywhere

#if entered in score's box area
func _on_body_entered(_body: Node2D) -> void:
	if(active == 1):
		active = 0 #lock for not looping
		addScore.emit() #emit signal

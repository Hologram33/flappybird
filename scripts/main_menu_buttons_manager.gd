extends Node
@onready var show_score_best: Label = %showScoreBest

func _on_start_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_scene.tscn")
	
func _on_score_button_pressed() -> void:
	show_score_best.text = "BEST: " + str(Global.bestScore)
	
	if show_score_best.is_visible_in_tree() == false:
		show_score_best.show()
	else: show_score_best.hide()
	
func _on_exit_button_pressed() -> void:
	get_tree().quit()

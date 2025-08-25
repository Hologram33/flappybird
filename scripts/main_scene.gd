extends Node2D

#restart the game
func _on_restart_button_pressed() -> void:
	get_tree().reload_current_scene()

#moves the player to main menu scene
func _on_back_to_main_menu_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")

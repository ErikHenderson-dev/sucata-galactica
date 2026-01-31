extends Control

func _on_restart_game_pressed() -> void:
	get_tree().change_scene_to_file("res://CENAS/fase.tscn")


func _on_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://CENAS/home.tscn")

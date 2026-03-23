extends Control


func _on_level_1_pressed() -> void:
	SceneManager.change_scene("res://scenes/Level1.tscn")

func _on_level_2_pressed() -> void:
	SceneManager.change_scene("res://scenes/Level2.tscn")

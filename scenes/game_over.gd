extends ColorRect


func _on_back_button_pressed() -> void:
	Global.lives = 3
	SceneManager.change_scene("res://scenes/main_menu.tscn")

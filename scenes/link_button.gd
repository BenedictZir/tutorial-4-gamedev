extends LinkButton

@export var scene_to_load: String

func _ready() -> void:
	pressed.connect(_on_New_Game_pressed)
	
func _on_New_Game_pressed():
	SceneManager.change_scene(str("res://scenes/" + scene_to_load + ".tscn"))

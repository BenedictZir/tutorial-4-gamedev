extends RigidBody2D

@export var sceneName = "game_over"




func _on_body_shape_entered(body_rid: RID, body: Node, body_shape_index: int, local_shape_index: int) -> void:
	if body.get_name() == "Player":
		Global.lives -= 1
		if Global.lives == 0:
			SceneManager.change_scene(str("res://scenes/" + sceneName + ".tscn"))
		queue_free()
	else:
		queue_free()

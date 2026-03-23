extends RigidBody2D

@export var direction := -1
@export var move_speed := 300.0
@export var sceneName = "game_over"

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	_move(delta)

func _move(delta):
	global_position.x += move_speed * direction * delta
	if global_position.y < -500:
		queue_free()
		


func _on_body_entered(body: Node) -> void:
	if body.get_name() == "Player":
		Global.lives -= 1
		if Global.lives == 0:
			SceneManager.change_scene(str("res://scenes/" + sceneName + ".tscn"))
		queue_free()

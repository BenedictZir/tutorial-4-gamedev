extends Node2D

@export var mouse_scene : PackedScene
@export var spawn_interval := 3.0
func _ready():
	repeat()

func spawn():
	var spawned = mouse_scene.instantiate()
	add_child(spawned)
	spawned.global_position = global_position
	return

func repeat():
	spawn()
	await get_tree().create_timer(spawn_interval).timeout
	repeat()

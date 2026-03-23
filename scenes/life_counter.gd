extends MarginContainer
@onready var label: Label = $Label

func _process(delta: float) -> void:
	label.text = "Lives : " + str(Global.lives)

tool
extends MarginContainer


export(int, 0, 999) var mesa_id setget set_mesa_id


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


func set_mesa_id(v):
	mesa_id = v

	if has_node("HBoxContainer/VBoxContainer/Label"):
		$HBoxContainer/VBoxContainer/Label.text = String(v).pad_zeros(3)

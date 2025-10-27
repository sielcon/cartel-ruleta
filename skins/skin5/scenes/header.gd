@tool
extends "res://src/header.gd"


func set_mesa_id(v):
	mesa_id = v
	var str_mesa_id = String(v).pad_zeros(3)

	if has_node("HBoxContainer/VBoxContainer/Control/TextureRect/HBoxContainer"):
		for i in range(str_mesa_id.length()):
			$HBoxContainer/VBoxContainer/Control/TextureRect/HBoxContainer\
				super.get_node("Label%d" % (i + 1)).text = str_mesa_id.substr(i, 1)

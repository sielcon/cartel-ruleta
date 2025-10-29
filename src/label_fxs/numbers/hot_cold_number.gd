@tool
extends Control

@export var value: String: set = set_value


func set_value(v: String):
	value = v

	if has_node("Label") and has_node("Border"):
		var value_label = "00" if int(v) == 37 else v
		$Label.text = value_label
		$Border.text = value_label

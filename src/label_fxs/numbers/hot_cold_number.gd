tool
extends Control

export (String) var value setget set_value


func set_value(v: String):
	value = v
	
	if has_node("Label") and has_node("Border"):
		$Label.text = v
		$Border.text = v

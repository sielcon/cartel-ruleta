tool
extends Control

export (String) var value setget set_value


func set_value(v: String):
	value = v
	$Label.text = v
	$Border.text = v

tool
extends "res://skins/skin5/src/3_column_progress.gd"


# Called when the node enters the scene tree for the first time.
func _ready():
	if not Engine.editor_hint and Broker.is_connected_to_broker():
		var col1_value := 0
		var col2_value := 0
		var col3_value := 0
		var t_value := 0.0
		for i in range(Broker.data["statistics"].size()):
			if i in [0, 37]: # 0 or 00
				continue
			elif i % 3 == 1:
				col1_value += Broker.data["statistics"][i][1]
			elif i % 3 == 2:
				col2_value += Broker.data["statistics"][i][1]
			else:
				col3_value += Broker.data["statistics"][i][1]
			t_value += Broker.data["statistics"][i][1]

		set_first_value( round(col1_value / t_value * 100))
		set_second_value(round(col2_value / t_value * 100))
		set_third_value( round(col3_value / t_value * 100))


# COPIED CODE TO USE WITH EASING (ONLY FOR COLUMNS)
func set_first_value(v: int):
	first_value = v
	if has_node("VBoxContainer/Gauges/First"):
		var d = max_angle - min_angle
		$VBoxContainer/Gauges/First/TextureRect.rect_rotation = min_angle + ease(v / 100.0, -2.0) * d


func set_second_value(v: int):
	second_value = v
	if has_node("VBoxContainer/Gauges/Second"):
		var d = max_angle - min_angle
		$VBoxContainer/Gauges/Second/TextureRect.rect_rotation = min_angle + ease(v / 100.0, -2.0) * d


func set_third_value(v: int):
	third_value = v
	if has_node("VBoxContainer/Gauges/Third"):
		var d = max_angle - min_angle
		$VBoxContainer/Gauges/Third/TextureRect.rect_rotation = min_angle + ease(v / 100.0, -2.0) * d

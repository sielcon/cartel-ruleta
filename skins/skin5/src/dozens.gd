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
			elif i <= 12:
				col1_value += Broker.data["statistics"][i][1]
			elif i <= 24:
				col2_value += Broker.data["statistics"][i][1]
			else:
				col3_value += Broker.data["statistics"][i][1]
			t_value += Broker.data["statistics"][i][1]

		set_first_value( round(col1_value / t_value * 100))
		set_second_value(round(col2_value / t_value * 100))
		set_third_value( round(col3_value / t_value * 100))


func _on_Gauges_resized(column):
	var gauge = get_node("VBoxContainer/Gauges/%s/TextureRect" % column) as TextureRect
	var offset = gauge.rect_size.x / 2.0
	gauge.rect_pivot_offset = Vector2(offset, 0.0)

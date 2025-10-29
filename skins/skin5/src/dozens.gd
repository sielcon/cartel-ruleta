@tool
extends "res://skins/skin5/src/3_column_progress.gd"


# Called when the node enters the scene tree for the first time.
func _ready():
	if not Engine.is_editor_hint():
		set_first_value( Broker.data["historicalStatistics"]["d1"])
		set_second_value(Broker.data["historicalStatistics"]["d2"])
		set_third_value( Broker.data["historicalStatistics"]["d3"])


func _on_Gauges_resized(column):
	var gauge = get_node("VBoxContainer/Gauges/%s/TextureRect" % column) as TextureRect
	gauge.pivot_offset = Vector2(gauge.size.x / 2.0, 0.0)

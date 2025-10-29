@tool
extends "res://skins/skin5/src/3_column_progress.gd"


# Called when the node enters the scene tree for the first time.
func _ready():
	if not Engine.is_editor_hint():
		set_first_value( Broker.data["historicalStatistics"]["c1"])
		set_second_value(Broker.data["historicalStatistics"]["c2"])
		set_third_value( Broker.data["historicalStatistics"]["c3"])

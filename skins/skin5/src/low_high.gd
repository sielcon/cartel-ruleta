@tool
extends "res://skins/skin5/src/2_column_progress.gd"


# Called when the node enters the scene tree for the first time.
func _ready():
	if not Engine.is_editor_hint():
		set_first_value( Broker.data["historicalStatistics"]["_1_18"])
		set_second_value(Broker.data["historicalStatistics"]["_19_36"])

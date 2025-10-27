@tool
extends "res://skins/skin5/src/2_column_progress.gd"


# Called when the node enters the scene tree for the first time.
func _ready():
	if not Engine.is_editor_hint():
		set_first_value( Broker.data["historicalStatistics"]["_1_18"])
		set_second_value(Broker.data["historicalStatistics"]["_19_36"])
#		var l_value := 0
#		var h_value := 0
#		var t_value := 0.0
#		for i in range(Broker.data["statistics"].size()):
#			if i in [0, 37]: # 0 or 00
#				continue
#			elif i < 19:
#				l_value += Broker.data["statistics"][i][1]
#			else:
#				h_value += Broker.data["statistics"][i][1]
#			t_value += Broker.data["statistics"][i][1]
#
#		set_first_value( round(l_value / t_value * 100))
#		set_second_value(round(h_value / t_value * 100))

@tool
extends "res://skins/skin5/src/2_column_progress.gd"


# Called when the node enters the scene tree for the first time.
func _ready():
	if not Engine.is_editor_hint():
		set_first_value( Broker.data["historicalStatistics"]["odd"])
		set_second_value(Broker.data["historicalStatistics"]["even"])
#		var o_value := 0
#		var e_value := 0
#		var t_value := 0.0
#		for i in range(Broker.data["statistics"].size()):
#			if i in [0, 37]: # 0 or 00
#				continue
#			elif i % 2 == 0:
#				e_value += Broker.data["statistics"][i][1]
#			else:
#				o_value += Broker.data["statistics"][i][1]
#			t_value += Broker.data["statistics"][i][1]
#
#		set_first_value( round(o_value / t_value * 100))
#		set_second_value(round(e_value / t_value * 100))

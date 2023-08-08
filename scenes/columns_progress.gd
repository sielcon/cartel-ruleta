tool
extends VBoxContainer

export (int, 0, 100) var first_value setget set_first_value
export (int, 0, 100) var second_value setget set_second_value
export (int, 0, 100) var third_value setget set_third_value


func set_first_value(v: int):
	first_value = v
	if has_node("ColumnsProgressYellow/LeftColumn"):
		$ColumnsProgressYellow/LeftColumn/Control.size_flags_stretch_ratio = .5 - v / 100.0
		$ColumnsProgressYellow/LeftColumn/Center/Label.text = String(v) + "%"


func set_second_value(v: int):
	second_value = v
	if has_node("ColumnsProgressYellow/CenterColumn"):
		$ColumnsProgressYellow/CenterColumn/Control.size_flags_stretch_ratio = 1 - v / 100.0
		$ColumnsProgressYellow/CenterColumn/Center/Label.text = String(v) + "%"


func set_third_value(v: int):
	third_value = v
	if has_node("ColumnsProgressYellow/RightColumn"):
		$ColumnsProgressYellow/RightColumn/Control.size_flags_stretch_ratio = 1 - v / 100.0
		$ColumnsProgressYellow/RightColumn/Center/Label.text = String(v) + "%"

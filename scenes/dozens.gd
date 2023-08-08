tool
extends VBoxContainer

export (int, 0, 100) var first_value setget set_first_value
export (int, 0, 100) var second_value setget set_second_value
export (int, 0, 100) var third_value setget set_third_value


func set_first_value(v: int):
	first_value = v
	if has_node("ColumnsProgressCeleste/LeftColumn"):
		$ColumnsProgressCeleste/LeftColumn/Control.size_flags_stretch_ratio = 0.5 - v / 100.0
		$ColumnsProgressCeleste/LeftColumn/Center/Label.text = String(v) + "%"


func set_second_value(v: int):
	second_value = v
	if has_node("ColumnsProgressCeleste/CenterColumn"):
		$ColumnsProgressCeleste/CenterColumn/Control.size_flags_stretch_ratio = 1 - v / 100.0
		$ColumnsProgressCeleste/CenterColumn/Center/Label.text = String(v) + "%"


func set_third_value(v: int):
	third_value = v
	if has_node("ColumnsProgressCeleste/RightColumn"):
		$ColumnsProgressCeleste/RightColumn/Control.size_flags_stretch_ratio = 1 - v / 100.0
		$ColumnsProgressCeleste/RightColumn/Center/Label.text = String(v) + "%"

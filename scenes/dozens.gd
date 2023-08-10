tool
extends VBoxContainer

export (int, 0, 100) var first_value setget set_first_value
export (int, 0, 100) var second_value setget set_second_value
export (int, 0, 100) var third_value setget set_third_value

# Called when the node enters the scene tree for the first time.
func _ready():
	connect("item_rect_changed", self, "on_item_rect_changed")


func set_first_value(v: int):
	first_value = v
	if has_node("ColumnsProgressCeleste/LeftColumn"):
		var value01 = v / 100.0
		var height_ratio = rect_size.y / ProjectSettings.get("display/window/size/height")
		$ColumnsProgressCeleste/LeftColumn/Control.size_flags_stretch_ratio = (1 - value01) * height_ratio
		$ColumnsProgressCeleste/LeftColumn/Center.size_flags_stretch_ratio = value01 / height_ratio
		$ColumnsProgressCeleste/LeftColumn/Center/Label.text = String(v) + "%"


func set_second_value(v: int):
	second_value = v
	if has_node("ColumnsProgressCeleste/CenterColumn"):
		var value01 = v / 100.0
		var height_ratio = rect_size.y / ProjectSettings.get("display/window/size/height")
		$ColumnsProgressCeleste/CenterColumn/Control.size_flags_stretch_ratio = (1 - value01) * height_ratio
		$ColumnsProgressCeleste/CenterColumn/Center.size_flags_stretch_ratio = value01 / height_ratio
		$ColumnsProgressCeleste/CenterColumn/Center/Label.text = String(v) + "%"


func set_third_value(v: int):
	third_value = v
	if has_node("ColumnsProgressCeleste/RightColumn"):
		var value01 = v / 100.0
		var height_ratio = rect_size.y / ProjectSettings.get("display/window/size/height")
		$ColumnsProgressCeleste/RightColumn/Control.size_flags_stretch_ratio = (1 - value01) * height_ratio
		$ColumnsProgressCeleste/RightColumn/Center.size_flags_stretch_ratio = value01 / height_ratio
		$ColumnsProgressCeleste/RightColumn/Center/Label.text = String(v) + "%"


func on_item_rect_changed():
	if has_node("ColumnsProgressCeleste"):
		set_first_value(first_value)
		set_second_value(second_value)
		set_third_value(third_value)

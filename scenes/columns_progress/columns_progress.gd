tool
extends VBoxContainer


export (int, 0, 100) var first_value setget set_first_value
export (int, 0, 100) var second_value setget set_second_value
export (int, 0, 100) var third_value setget set_third_value

export (float, 0, 120) var tween_duration
export (float, 0, 120) var tween_delay
export (bool) var tween_values setget tween_values


# Called when the node enters the scene tree for the first time.
func _ready():
	connect("item_rect_changed", self, "on_item_rect_changed")


func set_first_value(v: int):
	first_value = v
	if has_node("ColumnsProgressYellow/LeftColumn"):
		var value01 = v / 100.0
		var height_ratio = rect_size.y / ProjectSettings.get("display/window/size/height")
		$ColumnsProgressYellow/LeftColumn/Control.size_flags_stretch_ratio = (1 - value01) * height_ratio
		$ColumnsProgressYellow/LeftColumn/Center.size_flags_stretch_ratio = value01 / height_ratio
		$ColumnsProgressYellow/LeftColumn/Center/Label.text = String(v) + "%"


func set_second_value(v: int):
	second_value = v
	if has_node("ColumnsProgressYellow/CenterColumn"):
		var value01 = v / 100.0
		var height_ratio = rect_size.y / ProjectSettings.get("display/window/size/height")
		$ColumnsProgressYellow/CenterColumn/Control.size_flags_stretch_ratio = (1 - value01) * height_ratio
		$ColumnsProgressYellow/CenterColumn/Center.size_flags_stretch_ratio = value01 / height_ratio
		$ColumnsProgressYellow/CenterColumn/Center/Label.text = String(v) + "%"


func set_third_value(v: int):
	third_value = v
	if has_node("ColumnsProgressYellow/RightColumn"):
		var value01 = v / 100.0
		var height_ratio = rect_size.y / ProjectSettings.get("display/window/size/height")
		$ColumnsProgressYellow/RightColumn/Control.size_flags_stretch_ratio = (1 - value01) * height_ratio
		$ColumnsProgressYellow/RightColumn/Center.size_flags_stretch_ratio = value01 / height_ratio
		$ColumnsProgressYellow/RightColumn/Center/Label.text = String(v) + "%"


func on_item_rect_changed():
	if has_node("ColumnsProgressYellow"):
		set_first_value(first_value)
		set_second_value(second_value)
		set_third_value(third_value)


func tween_values(v):
	if has_node("ColumnsProgressYellow/LeftColumn"):
		$ColumnsProgressYellow/LeftColumn/Control.size_flags_stretch_ratio = 1
		$ColumnsProgressYellow/LeftColumn/Center.size_flags_stretch_ratio = 0
		$ColumnsProgressYellow/LeftColumn/Center/Label.text = "0%"

	if has_node("ColumnsProgressYellow/CenterColumn"):
		$ColumnsProgressYellow/CenterColumn/Control.size_flags_stretch_ratio = 1
		$ColumnsProgressYellow/CenterColumn/Center.size_flags_stretch_ratio = 0
		$ColumnsProgressYellow/CenterColumn/Center/Label.text = "0%"

	if has_node("ColumnsProgressYellow/RightColumn"):
		$ColumnsProgressYellow/RightColumn/Control.size_flags_stretch_ratio = 1
		$ColumnsProgressYellow/RightColumn/Center.size_flags_stretch_ratio = 0
		$ColumnsProgressYellow/RightColumn/Center/Label.text = "0%"

	if has_node("Tween"):
		$Tween.interpolate_method(self, "set_first_value", 0, first_value, tween_duration, Tween.TRANS_LINEAR, Tween.EASE_IN, tween_delay)
		$Tween.interpolate_method(self, "set_second_value", 0, second_value, tween_duration, Tween.TRANS_LINEAR, Tween.EASE_IN, tween_delay)
		$Tween.interpolate_method(self, "set_third_value", 0, third_value, tween_duration, Tween.TRANS_LINEAR, Tween.EASE_IN, tween_delay)

		$Tween.start()

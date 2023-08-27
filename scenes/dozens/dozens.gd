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
	if has_node("ColumnsProgressCeleste/LeftColumn"):
		var height_ratio = rect_size.y / ProjectSettings.get("display/window/size/height")
		if height_ratio > 0.0:
			var value01 = v / 100.0
			$ColumnsProgressCeleste/LeftColumn/Control.size_flags_stretch_ratio = (1 - value01) * height_ratio
			$ColumnsProgressCeleste/LeftColumn/Center.size_flags_stretch_ratio = value01 / height_ratio
			$ColumnsProgressCeleste/LeftColumn/Center/Label.text = String(v) + "%"


func set_second_value(v: int):
	second_value = v
	if has_node("ColumnsProgressCeleste/CenterColumn"):
		var height_ratio = rect_size.y / ProjectSettings.get("display/window/size/height")
		if height_ratio > 0.0:
			var value01 = v / 100.0
			$ColumnsProgressCeleste/CenterColumn/Control.size_flags_stretch_ratio = (1 - value01) * height_ratio
			$ColumnsProgressCeleste/CenterColumn/Center.size_flags_stretch_ratio = value01 / height_ratio
			$ColumnsProgressCeleste/CenterColumn/Center/Label.text = String(v) + "%"


func set_third_value(v: int):
	third_value = v
	if has_node("ColumnsProgressCeleste/RightColumn"):
		var height_ratio = rect_size.y / ProjectSettings.get("display/window/size/height")
		if height_ratio > 0.0:
			var value01 = v / 100.0
			$ColumnsProgressCeleste/RightColumn/Control.size_flags_stretch_ratio = (1 - value01) * height_ratio
			$ColumnsProgressCeleste/RightColumn/Center.size_flags_stretch_ratio = value01 / height_ratio
			$ColumnsProgressCeleste/RightColumn/Center/Label.text = String(v) + "%"


func on_item_rect_changed():
	if has_node("ColumnsProgressCeleste"):
		set_first_value(first_value)
		set_second_value(second_value)
		set_third_value(third_value)


func tween_values(v):
	if has_node("ColumnsProgressCeleste/LeftColumn"):
		$ColumnsProgressCeleste/LeftColumn/Control.size_flags_stretch_ratio = 1
		$ColumnsProgressCeleste/LeftColumn/Center.size_flags_stretch_ratio = 0
		$ColumnsProgressCeleste/LeftColumn/Center/Label.text = "0%"

	if has_node("ColumnsProgressCeleste/CenterColumn"):
		$ColumnsProgressCeleste/CenterColumn/Control.size_flags_stretch_ratio = 1
		$ColumnsProgressCeleste/CenterColumn/Center.size_flags_stretch_ratio = 0
		$ColumnsProgressCeleste/CenterColumn/Center/Label.text = "0%"

	if has_node("ColumnsProgressCeleste/RightColumn"):
		$ColumnsProgressCeleste/RightColumn/Control.size_flags_stretch_ratio = 1
		$ColumnsProgressCeleste/RightColumn/Center.size_flags_stretch_ratio = 0
		$ColumnsProgressCeleste/RightColumn/Center/Label.text = "0%"

	if has_node("Tween"):
		$Tween.interpolate_method(self, "set_first_value", 0, first_value, tween_duration, Tween.TRANS_LINEAR, Tween.EASE_IN, tween_delay)
		$Tween.interpolate_method(self, "set_second_value", 0, second_value, tween_duration, Tween.TRANS_LINEAR, Tween.EASE_IN, tween_delay)
		$Tween.interpolate_method(self, "set_third_value", 0, third_value, tween_duration, Tween.TRANS_LINEAR, Tween.EASE_IN, tween_delay)

		$Tween.start()

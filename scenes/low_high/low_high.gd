tool
extends VBoxContainer


export (int, 0, 100) var min_value = 1

export (int, 0, 100) var low_value setget set_low_value
export (int, 0, 100) var high_value setget set_high_value

export (float, 0, 120) var tween_duration
export (float, 0, 120) var tween_delay
export (bool) var tween_values setget tween_values


# Called when the node enters the scene tree for the first time.
func _ready():
	pass


func set_low_value(v: int):
	low_value = v
	if has_node("LowHighViolet/LowCenter"):
		$LowHighViolet/LowCenter.size_flags_stretch_ratio = max(v / 100.0, min_value / 100.0)
		$LowHighViolet/LowCenter/Label.text = String(v) + "%"


func set_high_value(v: int):
	high_value = v
	if has_node("LowHighViolet/HighCenter"):
		$LowHighViolet/HighCenter.size_flags_stretch_ratio = max(v / 100.0, min_value / 100.0)
		$LowHighViolet/HighCenter/Label.text = String(v) + "%"


func tween_values(v):
	if has_node("LowHighViolet/LowCenter"):
		$LowHighViolet/LowCenter.size_flags_stretch_ratio = min_value / 100.0
		$LowHighViolet/LowCenter/Label.text = "0%"

	if has_node("LowHighViolet/HighCenter"):
		$LowHighViolet/HighCenter.size_flags_stretch_ratio = min_value / 100.0
		$LowHighViolet/HighCenter/Label.text = "0%"

	if has_node("Tween"):
		$Tween.interpolate_method(self, "set_low_value", 0, low_value, tween_duration, Tween.TRANS_LINEAR, Tween.EASE_IN, tween_delay)
		$Tween.interpolate_method(self, "set_high_value", 0, high_value, tween_duration, Tween.TRANS_LINEAR, Tween.EASE_IN, tween_delay)

		$Tween.start()

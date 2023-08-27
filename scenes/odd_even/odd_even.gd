tool
extends VBoxContainer


export (int, 0, 100) var min_value = 1

export (int, 0, 100) var even_value setget set_even_value
export (int, 0, 100) var odd_value setget set_odd_value

export (float, 0, 120) var tween_duration
export (float, 0, 120) var tween_delay
export (bool) var tween_values setget tween_values


# Called when the node enters the scene tree for the first time.
func _ready():
	pass


func set_even_value(v: int):
	even_value = v
	if has_node("OddEvenGreen/OddCenter"):
		$OddEvenGreen/OddCenter.size_flags_stretch_ratio = max(v / 100.0, min_value / 100.0)
		$OddEvenGreen/OddCenter/Label.text = String(v) + "%"


func set_odd_value(v: int):
	odd_value = v
	if has_node("OddEvenGreen/EvenCenter"):
		$OddEvenGreen/EvenCenter.size_flags_stretch_ratio = max(v / 100.0, min_value / 100.0)
		$OddEvenGreen/EvenCenter/Label.text = String(v) + "%"


func tween_values(v):
	if has_node("OddEvenGreen/OddCenter"):
		$OddEvenGreen/OddCenter.size_flags_stretch_ratio = min_value / 100.0
		$OddEvenGreen/OddCenter/Label.text = "0%"

	if has_node("OddEvenGreen/EvenCenter"):
		$OddEvenGreen/EvenCenter.size_flags_stretch_ratio = min_value / 100.0
		$OddEvenGreen/EvenCenter/Label.text = "0%"

	if has_node("Tween"):
		$Tween.interpolate_method(self, "set_even_value", 0, even_value, tween_duration, Tween.TRANS_LINEAR, Tween.EASE_IN, tween_delay)
		$Tween.interpolate_method(self, "set_odd_value", 0, odd_value, tween_duration, Tween.TRANS_LINEAR, Tween.EASE_IN, tween_delay)

		$Tween.start()

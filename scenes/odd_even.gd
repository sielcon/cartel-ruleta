tool
extends VBoxContainer


export (int, 0, 100) var min_value = 1

export (int, 0, 100) var even_value setget set_even_value
export (int, 0, 100) var odd_value setget set_odd_value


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

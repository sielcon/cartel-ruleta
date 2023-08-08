tool
extends VBoxContainer


export (int, 0, 100) var min_value = 1

export (int, 0, 100) var low_value setget set_low_value
export (int, 0, 100) var high_value setget set_high_value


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

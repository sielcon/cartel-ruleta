tool
extends VBoxContainer


export (int, 0, 100) var min_value = 1

export (int, 0, 100) var red_value setget set_red_value
export (int, 0, 100) var green_value setget set_green_value
export (int, 0, 100) var black_value setget set_black_value


# Called when the node enters the scene tree for the first time.
func _ready():
	pass


func set_red_value(v: int):
	red_value = v
	if has_node("ColoursProgress/Red"):
		$ColoursProgress/Red.size_flags_stretch_ratio = max(v / 100.0, min_value / 100.0)
		$ColoursProgress/Red/RedCenter/Label.text = String(v) + "%"


func set_green_value(v: int):
	green_value = v
	if has_node("ColoursProgress/Green"):
		$ColoursProgress/Green/Label.text = String(v) + "%"


func set_black_value(v: int):
	black_value = v
	if has_node("ColoursProgress/Black"):
		$ColoursProgress/Black.size_flags_stretch_ratio = max(v / 100.0, min_value / 100.0)
		$ColoursProgress/Black/BlackCenter/Label.text = String(v) + "%"

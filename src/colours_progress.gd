tool
extends VBoxContainer


export (int, 0, 100) var min_value = 1

export (int, 0, 100) var red_value setget set_red_value
export (int, 0, 100) var green_value setget set_green_value
export (int, 0, 100) var black_value setget set_black_value

export (float, 0, 120) var tween_duration
export (float, 0, 120) var tween_delay
export (bool) var tween_values setget _tween_values

export (float, EASE) var ease_curve = 1.0 setget set_ease_curve


var red_numbers = [2,4,6,8,10,13,15,17,19,20,22,24,26,28,31,33,35,37]


# Called when the node enters the scene tree for the first time.
func _ready():
	if not Engine.editor_hint:
		set_red_value(  Broker.data["historicalStatistics"]["red"])
		set_green_value(Broker.data["historicalStatistics"]["green"])
		set_black_value(Broker.data["historicalStatistics"]["black"])
#		var r_value := 0.0
#		var g_value := 0.0
#		var b_value := 0.0
#		var t_value := 0.0
#		for i in range(Broker.data["statistics"].size()):
#			if i in [0, 37]: # 0 or 00
#				g_value += Broker.data["statistics"][i][1]
#			elif i in red_numbers:
#				r_value += Broker.data["statistics"][i][1]
#			else:
#				b_value += Broker.data["statistics"][i][1]
#			t_value += Broker.data["statistics"][i][1]
#
#		set_red_value(  round(r_value / t_value * 100))
#		set_green_value(round(g_value / t_value * 100))
#		set_black_value(round(b_value / t_value * 100))


func set_ease_curve(v: float):
	ease_curve = v

	update_values()


func update_values():
	set_red_value(  red_value)
	set_green_value(green_value)
	set_black_value(black_value)


func set_red_value(v: int):
	red_value = v
	if has_node("ColoursProgress/Red"):
		$ColoursProgress/Red.size_flags_stretch_ratio = max(ease(v / 100.0, ease_curve), min_value / 100.0)
		$ColoursProgress/Red/RedCenter/Label.text = String(v) + "%"


func set_green_value(v: int):
	green_value = v
	if has_node("ColoursProgress/Green"):
		$ColoursProgress/Green/Label.text = String(v) + "%"


func set_black_value(v: int):
	black_value = v
	if has_node("ColoursProgress/Black"):
		$ColoursProgress/Black.size_flags_stretch_ratio = max(ease(v / 100.0, ease_curve), min_value / 100.0)
		$ColoursProgress/Black/BlackCenter/Label.text = String(v) + "%"


func _tween_values(_v):
	if has_node("ColoursProgress/Red"):
		$ColoursProgress/Red.size_flags_stretch_ratio = min_value / 100.0
		$ColoursProgress/Red/RedCenter/Label.text = "0%"

	if has_node("ColoursProgress/Green"):
		$ColoursProgress/Green/Label.text = "0%"

	if has_node("ColoursProgress/Black"):
		$ColoursProgress/Black.size_flags_stretch_ratio = min_value / 100.0
		$ColoursProgress/Black/BlackCenter/Label.text = "0%"

	if has_node("Tween"):
		$Tween.interpolate_method(self, "set_red_value", 0, red_value, tween_duration, Tween.TRANS_LINEAR, Tween.EASE_IN, tween_delay)
		$Tween.interpolate_method(self, "set_black_value", 0, black_value, tween_duration, Tween.TRANS_LINEAR, Tween.EASE_IN, tween_delay)
		$Tween.interpolate_method(self, "set_green_value", 0, green_value, tween_duration, Tween.TRANS_LINEAR, Tween.EASE_IN, tween_delay)

		$Tween.start()

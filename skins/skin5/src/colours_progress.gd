tool
extends AspectRatioContainer


export (int, 0, 100) var red_value setget set_red_value
export (int, 0, 100) var green_value setget set_green_value
export (int, 0, 100) var black_value setget set_black_value
export (int, 1, 360) var max_angle setget set_max_angle
export (float, EASE) var ease_curve = 1.0 setget set_ease_curve

export (float, 0, 120) var tween_duration
export (float, 0, 120) var tween_delay
export (bool) var tween_values setget _tween_values


var red_numbers = [2,4,6,8,10,13,15,17,19,20,22,24,26,28,31,33,35,37]


# Called when the node enters the scene tree for the first time.
func _ready():
	minimum_size_changed()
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


func set_red_value(v: int):
	red_value = v
	if has_node("VBoxContainer/Gauges/Red"):
		$VBoxContainer/Gauges/Red/TextureRect.rect_rotation = ease(v / 100.0, ease_curve) * max_angle
		$VBoxContainer/Gauges/RedLabel.text = str(v) + " %"


func set_green_value(v: int):
	green_value = v
	if has_node("VBoxContainer/Gauges/Green"):
		$VBoxContainer/Gauges/Green/TextureRect.rect_rotation = ease(v / 100.0, ease_curve) * max_angle
		$VBoxContainer/Gauges/GreenLabel.text = str(v) + " %"


func set_black_value(v: int):
	black_value = v
	if has_node("VBoxContainer/Gauges/Black"):
		$VBoxContainer/Gauges/Black/TextureRect.rect_rotation = ease(v / 100.0, ease_curve) * max_angle
		$VBoxContainer/Gauges/BlackLabel.text = str(v) + " %"


func set_max_angle(v: int):
	max_angle = v

	update_gauges()


func set_ease_curve(v: float):
	ease_curve = v

	update_gauges()


func update_gauges():
	set_red_value(  red_value)
	set_green_value(green_value)
	set_black_value(black_value)


func _tween_values(_v):
	if has_node("VBoxContainer/Gauges/Red"):
		$VBoxContainer/Gauges/Red/TextureRect.rect_rotation = 0.0
		$VBoxContainer/Gauges/RedLabel.text = "0 %"
#
	if has_node("VBoxContainer/Gauges/Green"):
		$VBoxContainer/Gauges/Green/TextureRect.rect_rotation = 0.0
		$VBoxContainer/Gauges/GreenLabel.text = "0 %"
#
	if has_node("VBoxContainer/Gauges/Black"):
		$VBoxContainer/Gauges/Black/TextureRect.rect_rotation = 0.0
		$VBoxContainer/Gauges/BlackLabel.text = "0 %"

	if has_node("Tween"):
		var step_duration = tween_duration / 3.0
		var property_names = ["red_value", "black_value", "green_value"]
		for property in property_names:
			$Tween.interpolate_method(self, "set_" + property, 0, 100, step_duration, Tween.TRANS_LINEAR, Tween.EASE_IN, tween_delay)
			$Tween.interpolate_method(self, "set_" + property, 100, max(get(property) - 10, 0.0), step_duration * 1.7, Tween.TRANS_LINEAR, Tween.EASE_IN, tween_delay + step_duration)
			$Tween.interpolate_method(self, "set_" + property, max(get(property) - 10, 0.0), get(property), step_duration * 0.3, Tween.TRANS_LINEAR, Tween.EASE_IN, tween_delay + (step_duration * 2.7))

		$Tween.start()


func _on_Gauges_resized(color):
	var gauge = get_node("VBoxContainer/Gauges/%s/TextureRect" % color) as TextureRect
	var offset = gauge.rect_size.x / 2.0
	gauge.rect_pivot_offset = Vector2(offset, -offset)

tool
extends AspectRatioContainer


export (int, 0, 100) var first_value setget set_first_value
export (int, 0, 100) var second_value setget set_second_value
export (int, 0, 100) var third_value setget set_third_value
export (int, 0, 359) var min_angle setget set_min_angle
export (int, 1, 360) var max_angle = 360 setget set_max_angle
export (float, EASE) var ease_curve = 1.0 setget set_ease_curve

export (float, 0, 120) var tween_duration
export (float, 0, 120) var tween_delay
export (bool) var tween_values setget _tween_values


# Called when the node enters the scene tree for the first time.
func _ready():
	minimum_size_changed()


func set_first_value(v: int):
	first_value = v
	if has_node("VBoxContainer/Gauges/First"):
		var d = max_angle - min_angle
		$VBoxContainer/Gauges/First/TextureRect.rect_rotation = min_angle + ease(v / 100.0, ease_curve) * d
		$VBoxContainer/Gauges/FirstLabel.text = str(v) + " %"


func set_second_value(v: int):
	second_value = v
	if has_node("VBoxContainer/Gauges/Second"):
		var d = max_angle - min_angle
		$VBoxContainer/Gauges/Second/TextureRect.rect_rotation = min_angle + ease(v / 100.0, ease_curve) * d
		$VBoxContainer/Gauges/SecondLabel.text = str(v) + " %"



func set_third_value(v: int):
	third_value = v
	if has_node("VBoxContainer/Gauges/Third"):
		var d = max_angle - min_angle
		$VBoxContainer/Gauges/Third/TextureRect.rect_rotation = min_angle + ease(v / 100.0, ease_curve) * d
		$VBoxContainer/Gauges/ThirdLabel.text = str(v) + " %"



func set_min_angle(v: int):
	min_angle = v

	if v > max_angle:
		max_angle = v

	update_gauges()


func set_max_angle(v: int):
	max_angle = v

	if v < min_angle:
		min_angle = v

	update_gauges()


func set_ease_curve(v: float):
	ease_curve = v

	update_gauges()


func update_gauges():
	set_first_value( first_value)
	set_second_value(second_value)
	set_third_value( third_value)


func _tween_values(_v):
	if has_node("VBoxContainer/Gauges/First"):
		$VBoxContainer/Gauges/First/TextureRect.rect_rotation = min_angle
		$VBoxContainer/Gauges/FirstLabel.text = "0 %"
#
	if has_node("VBoxContainer/Gauges/Second"):
		$VBoxContainer/Gauges/Second/TextureRect.rect_rotation = min_angle
		$VBoxContainer/Gauges/SecondLabel.text = "0 %"
#
	if has_node("VBoxContainer/Gauges/Third"):
		$VBoxContainer/Gauges/Third/TextureRect.rect_rotation = min_angle
		$VBoxContainer/Gauges/ThirdLabel.text = "0 %"

	if has_node("Tween"):
		var step_duration = tween_duration / 3.0
		var property_names = ["first_value", "second_value", "third_value"]
		for property in property_names:
			$Tween.interpolate_method(self, "set_" + property, 0, 100, step_duration, Tween.TRANS_LINEAR, Tween.EASE_IN, tween_delay)
			$Tween.interpolate_method(self, "set_" + property, 100, max(get(property) - 10, 0.0), step_duration * 1.7, Tween.TRANS_LINEAR, Tween.EASE_IN, tween_delay + step_duration)
			$Tween.interpolate_method(self, "set_" + property, max(get(property) - 10, 0.0), get(property), step_duration * 0.3, Tween.TRANS_LINEAR, Tween.EASE_IN, tween_delay + (step_duration * 2.7))

		$Tween.start()


func _on_Gauges_resized(column):
	var gauge = get_node("VBoxContainer/Gauges/%s/TextureRect" % column) as TextureRect
	gauge.rect_pivot_offset = Vector2(gauge.rect_size.x / 2.0, -gauge.rect_size.x)

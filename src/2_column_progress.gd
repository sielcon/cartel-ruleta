tool
extends VBoxContainer


export (int, 0, 100) var min_value = 1

export (int, 0, 100) var first_value setget set_first_value
export (int, 0, 100) var second_value setget set_second_value

export (NodePath) var first_group
export (NodePath) var second_group

export (float, 0, 120) var tween_duration
export (float, 0, 120) var tween_delay
export (bool) var tween_values setget _tween_values

export (float, EASE) var ease_curve = 1.0 setget set_ease_curve


# Called when the node enters the scene tree for the first time.
func _ready():
	pass


func set_ease_curve(v: float):
	ease_curve = v

	update_values()


func update_values():
	set_first_value(first_value)
	set_second_value(second_value)


func set_first_value(v: int):
	first_value = v
	update_value(first_group, v)


func set_second_value(v: int):
	second_value = v
	update_value(second_group, v)


func update_value(group, value):
	if has_node(group):
		var group_node = get_node(group)
		group_node.size_flags_stretch_ratio = max(ease(value / 100.0, ease_curve), min_value / 100.0)
		group_node.get_node("Label").text = String(value) + "%"


func _tween_values(_v):
	if has_node("Tween"):
		update_value(first_group, 0)
		update_value(second_group, 0)

		$Tween.interpolate_method(self, "set_first_value", 0, first_value, tween_duration, Tween.TRANS_LINEAR, Tween.EASE_IN, tween_delay)
		$Tween.interpolate_method(self, "set_second_value", 0, second_value, tween_duration, Tween.TRANS_LINEAR, Tween.EASE_IN, tween_delay)

		$Tween.start()

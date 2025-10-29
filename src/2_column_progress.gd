@tool
extends VBoxContainer


@export var min_value = 1 # (int, 0, 100)

@export var first_value : float : set = set_first_value
@export var second_value : float : set = set_second_value

@export var first_group: NodePath
@export var second_group: NodePath

@export_range(0, 120) var tween_duration
@export_range(0, 120) var tween_delay
@export var tween_values: bool: set = _tween_values

@export var ease_curve = 1.0: set = set_ease_curve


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

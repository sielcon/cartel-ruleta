@tool
extends VBoxContainer

@export var first_value : float : set = set_first_value
@export var second_value : float : set = set_second_value
@export var third_value : float : set = set_third_value

@export var first_column: NodePath
@export var second_column: NodePath
@export var third_column: NodePath

@export_range(0, 120) var tween_duration
@export_range(0, 120) var tween_delay
@export var tween_values: bool: set = _tween_values

@export var ease_curve = 1.0: set = set_ease_curve


# Called when the node enters the scene tree for the first time.
func _ready():
	# warning-ignore: RETURN_VALUE_DISCARDED
	connect("item_rect_changed", Callable(self, "on_item_rect_changed"))


func set_ease_curve(v: float):
	ease_curve = v

	update_values()


func update_values():
	set_first_value(first_value)
	set_second_value(second_value)
	set_third_value(third_value)


func set_first_value(v: int):
	first_value = v
	update_value(first_column, v)


func set_second_value(v: int):
	second_value = v
	update_value(second_column, v)


func set_third_value(v: int):
	third_value = v
	update_value(third_column, v)


func update_value(column, value):
	if has_node(column):
		var height_ratio = size.y / ProjectSettings.get("display/window/size/viewport_height")
		if height_ratio > 0.0:
			var value01 = ease(value / 100.0, ease_curve)
			var column_node = get_node(column)
			column_node.get_node("Control").size_flags_stretch_ratio = (1 - value01) * height_ratio
			column_node.get_node("Center").size_flags_stretch_ratio = value01 / height_ratio
			column_node.get_node("Center/Label").text = str(value) + "%"


func on_item_rect_changed():
	update_value(first_column, first_value)
	update_value(second_column, second_value)
	update_value(third_column, third_value)


func _tween_values(_v):
	if has_node("Tween"):
		# weird issue on screen 1 skin 4, didn't reset the values before tweening
		await get_tree().process_frame
		update_value(first_column, 0)
		update_value(second_column, 0)
		update_value(third_column, 0)

		$Tween.interpolate_method(self, "set_first_value", 0, first_value, tween_duration, Tween.TRANS_LINEAR, Tween.EASE_IN, tween_delay)
		$Tween.interpolate_method(self, "set_second_value", 0, second_value, tween_duration, Tween.TRANS_LINEAR, Tween.EASE_IN, tween_delay)
		$Tween.interpolate_method(self, "set_third_value", 0, third_value, tween_duration, Tween.TRANS_LINEAR, Tween.EASE_IN, tween_delay)

		#$Tween.start()

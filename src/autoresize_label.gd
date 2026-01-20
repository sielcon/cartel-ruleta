@tool
extends Label


@export_range(1, 192, 1, "or_greater", "suffix:px") var _min_size: int = 1 :
	set(v):
		_min_size = min(v, _max_size)
		if is_node_ready():
			_check_line_count.call_deferred()

@export_range(1, 192, 1, "or_greater", "suffix:px") var _max_size: int = 64 :
	set(v):
		#_max_size = clamp(v, _min_size, floor(size.y))
		_max_size = max(v, _min_size)
		if is_node_ready():
			_check_line_count.call_deferred()


func _ready():
	resized.connect(_on_label_rect_resized)


func _set(property: StringName, value: Variant) -> bool:
	match property:
		"text":
			text = value
			_check_line_count.call_deferred()
			return true

		"size":
			size = value
			_check_line_count.call_deferred()
			return true

		"label_settings":
			label_settings = value
			_check_line_count.call_deferred()

			if value != null:
				if not label_settings.changed.is_connected(_check_line_count):
					label_settings.changed.connect(_check_line_count)

			return true

	return false


func _check_line_count() -> void:
	var current_font_size = _max_size

	while get_label_rect(current_font_size) > \
		Vector2(
			size.x,
			min(size.y, current_font_size * text.split("\n", false).size())
		):

		current_font_size -= 1

		if current_font_size <= _min_size:
			break

	_apply_font_size(current_font_size)


func get_label_rect(font_size) -> Vector2:
	var font := _get_font()

	return font.get_multiline_string_size(
		text,
		horizontal_alignment,
		size.x,
		font_size
	)


func _on_label_rect_resized():
	_check_line_count.call_deferred()


func _apply_font_size(new_size: int) -> void:
	if label_settings != null:
		label_settings.font_size = new_size
	else:
		set("theme_override_font_sizes/font_size", new_size)


func _get_font() -> Font:
	if label_settings != null:
		return label_settings.font

	var theme_font = get("theme_override_fonts/font")
	if theme_font != null:
		return theme_font

	return get_theme_default_font()

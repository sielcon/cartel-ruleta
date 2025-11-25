@tool
extends Label


@export var fonts := [Font] : set = set_fonts


func _ready():
	# warning-ignore: RETURN_VALUE_DISCARDED
	connect("resized", Callable(self, "update_size"))
	update_size()


func set_fonts(f : Array):
	fonts = f
	update_size()


func _draw():
	update_size()


func update_size():
	if size.x > 0:
		for f in fonts:
			add_theme_font_override("font", f)
			if size.y >= f.get_height() \
				and f.get_multiline_string_size(text, size.x).y <= f.get_height() \
				and get_line_count() == 1:
					break

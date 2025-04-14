tool
extends Label


export (Array, Font) var fonts setget set_fonts


func _ready():
	# warning-ignore: RETURN_VALUE_DISCARDED
	connect("resized", self, "update_size")
	update_size()


func set_fonts(f : Array):
	fonts = f
	update_size()


func _draw():
	update_size()


func update_size():
	if rect_size.x > 0:
		for f in fonts:
			add_font_override("font", f)
			if rect_size.y >= f.get_height() \
				and f.get_wordwrap_string_size(text, rect_size.x).y <= f.get_height() \
				and get_line_count() == 1:
					break

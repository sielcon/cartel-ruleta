tool
extends Label


export (Array, DynamicFont) var fonts setget set_font


func _ready():
	connect("resized", self, "update_size")
	update_size()


func set_font(f : Array):
	fonts = f
	update_size()


func _draw():
	update_size()


func update_size():
	var size = fonts.size()
	if size > 0:
		var i = 0
		add_font_override("font", fonts[0])
		while (get_line_count() > 1):
			add_font_override("font", fonts[i])
			i += 1

tool
extends MarginContainer


enum ChipColor {
	am,
	cy,
	fu,
	na,
	raz,
	rgr,
	ro,
	rve,
}

var chip_textures = [
	preload("res://assets/sprites/chips/denom_mon_am.png"),
	preload("res://assets/sprites/chips/denom_mon_cy.png"),
	preload("res://assets/sprites/chips/denom_mon_fu.png"),
	preload("res://assets/sprites/chips/denom_mon_na.png"),
	preload("res://assets/sprites/chips/denom_mon_raz.png"),
	preload("res://assets/sprites/chips/denom_mon_rgr.png"),
	preload("res://assets/sprites/chips/denom_mon_ro.png"),
	preload("res://assets/sprites/chips/denom_mon_rve.png"),
]

export(ChipColor) var chip_color setget set_chip_color
export(int, 1, 999999999) var chip_value setget set_chip_value
export(int, 0, 999) var mesa_id setget set_mesa_id


# Called when the node enters the scene tree for the first time.
func _ready():
	Broker.connect("data_updated", self, "_on_broker_data_updated")

	if not Engine.editor_hint:
		set_chip_value(Broker.data["betConfig"]["chip"])

		if not Config.logos["header_small"].empty():
			var image = Image.new()
			image.load(Config.logos["header_small"])

			var logo = ImageTexture.new()
			logo.create_from_image(image)
			$HBoxContainer/Logo.texture = logo


func set_chip_color(v):
	chip_color = v

	if has_node("HBoxContainer/MarginContainer/Chip"):
		$HBoxContainer/MarginContainer/Chip.texture = chip_textures[v]


func set_mesa_id(v):
	mesa_id = v

	if has_node("HBoxContainer/VBoxContainer/Label"):
		$HBoxContainer/VBoxContainer/Label.text = String(v).pad_zeros(3)


func set_chip_value(v):
	chip_value = v

	if has_node("HBoxContainer/MarginContainer/Chip/Price"):
		var new_v = float(v)
		var suffix = ""

		if v >= pow(10, 6):
			new_v = v / pow(10, 6)
			suffix = " MM"
		elif v >= pow(10, 3):
			new_v = v / pow(10, 3)
			suffix = " M"

		if new_v > 10:
			$HBoxContainer/MarginContainer/Chip/Price.text = "$%d" % new_v
		else:
			var formatted_value = "$%.1f" % new_v
			$HBoxContainer/MarginContainer/Chip/Price.text = "%s" % formatted_value.trim_suffix(".0")
		$HBoxContainer/MarginContainer/Chip/Price.text += suffix

		$HBoxContainer/MarginContainer/Chip/Price.update_size()


func _on_broker_data_updated():
	set_mesa_id(Broker.data.get("tableNumber", 8))
	set_chip_value(Broker.data.get("betConfig", {"chip": 10})["chip"])

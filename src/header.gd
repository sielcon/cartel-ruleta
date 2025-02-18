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
#	Broker.connect("data_updated", self, "_on_broker_data_updated")

	if not Engine.editor_hint:
		_on_broker_data_updated()

		if not Config.logos["header_small"].empty():
			var image = Image.new()
			image.load(Config.logos["header_small"])

			var logo = ImageTexture.new()
			logo.create_from_image(image)
			$HBoxContainer/Logo.texture = logo

		if has_node("HBoxContainer/ChipContainer/Chip"):
			if not Config.CURRENCIES.empty():
				$HBoxContainer/ChipContainer/Chip/Money_bottom.text = Config.CURRENCIES[0]

				if Config.CURRENCIES.size() > 1:
					$HBoxContainer/ChipContainer2.visible = true
					$HBoxContainer/ChipContainer2/Chip/Money_bottom.text = Config.CURRENCIES[1]
					$HBoxContainer/ChipContainer2/Chip/Price.text = Config.format_price(Config.CHIP_VALUES_2[Config.paytable_index_2])
					$HBoxContainer/ChipContainer2/Chip/Price.update_size()
					$HBoxContainer/Logo.visible = false

				else:
					$HBoxContainer/ChipContainer2.visible = false
					$HBoxContainer/Logo.visible = true


func _input(event):
	if has_node("HBoxContainer/ChipContainer/Chip"):
		if event is InputEventKey and event.is_pressed() and not event.is_echo() and event.scancode in [KEY_KP_4, KEY_KP_6, KEY_KP_1, KEY_KP_3]:
			var paytable_size = Config.CHIP_VALUES.size()
			if paytable_size > 0 and event.scancode in [KEY_KP_4, KEY_KP_6]:
				match event.scancode:
					KEY_KP_4:
						Config.paytable_index = max(0, min(paytable_size - 1, Config.paytable_index - 1))
						set_chip_value(Config.CHIP_VALUES[Config.paytable_index])
					KEY_KP_6:
						Config.paytable_index = max(0, min(paytable_size - 1, Config.paytable_index + 1))
						set_chip_value(Config.CHIP_VALUES[Config.paytable_index])

			paytable_size = Config.CHIP_VALUES_2.size()
			if paytable_size > 0 and event.scancode in [KEY_KP_1, KEY_KP_3]:
				match event.scancode:
					KEY_KP_1:
						Config.paytable_index_2 = max(0, min(paytable_size - 1, Config.paytable_index_2 - 1))
						$HBoxContainer/ChipContainer2/Chip/Price.text = Config.format_price(Config.CHIP_VALUES_2[Config.paytable_index_2])
						$HBoxContainer/ChipContainer2/Chip/Price.update_size()
					KEY_KP_3:
						Config.paytable_index_2 = max(0, min(paytable_size - 1, Config.paytable_index_2 + 1))
						$HBoxContainer/ChipContainer2/Chip/Price.text = Config.format_price(Config.CHIP_VALUES_2[Config.paytable_index_2])
						$HBoxContainer/ChipContainer2/Chip/Price.update_size()


func set_chip_color(v):
	chip_color = v
	
	var chip = get_node_or_null("HBoxContainer/ChipContainer/Chip")
	
	if chip != null and is_instance_valid(chip):
		$HBoxContainer/ChipContainer/Chip.texture = chip_textures[v]


func set_mesa_id(v):
	mesa_id = v
	
	var container_label = get_node_or_null("HBoxContainer/VBoxContainer/Label")
	
	if container_label != null and is_instance_valid(container_label):
		$HBoxContainer/VBoxContainer/Label.text = String(v).pad_zeros(3)


func set_chip_value(v):
	chip_value = v
	
	var chip_price = get_node_or_null("HBoxContainer/ChipContainer/Chip/Price")
	
	if chip_price != null and is_instance_valid(chip_price):
		$HBoxContainer/ChipContainer/Chip/Price.text = Config.format_price(v)
		$HBoxContainer/ChipContainer/Chip/Price.update_size()


func _on_broker_data_updated():
	set_mesa_id(Broker.data.get("tableNumber", 8))

	if Config.paytable_index == -1:
		set_chip_value(Broker.data.get("betConfig", {"chip": 10})["chip"])
	else:
		set_chip_value(Config.CHIP_VALUES[Config.paytable_index])

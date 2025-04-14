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

onready var paytable1_size = Config.CHIP_VALUES.size()
onready var paytable2_size = Config.CHIP_VALUES_2.size()


# Called when the node enters the scene tree for the first time.
func _ready():
#	Broker.connect("data_updated", self, "_on_broker_data_updated")

	if not Engine.editor_hint:
		_on_broker_data_updated()

		set_chip_value(Broker.data["betConfig"]["chip"])

		if not Config.logos["header_small"].empty():
			var image = Image.new()
			image.load(Config.logos["header_small"])

			var logo = ImageTexture.new()
			logo.create_from_image(image)
			$HBoxContainer/Logo.texture = logo

		if not Config.CURRENCIES.empty():
			$HBoxContainer/ChipContainer/Chip/Money_bottom.text = Config.CURRENCIES[0]

			if Config.paytable_index > -1:
				$HBoxContainer/ChipContainer/Chip/Price.text = Config.format_price(Config.CHIP_VALUES[Config.paytable_index])
				$HBoxContainer/ChipContainer/Chip/Price.update_size()

			if Config.CURRENCIES.size() > 1:
				$HBoxContainer/ChipContainer2.visible = true
				$HBoxContainer/ChipContainer2/Chip/Money_bottom.text = Config.CURRENCIES[1]
				$HBoxContainer/ChipContainer2/Chip/Price.text = Config.format_price(Config.CHIP_VALUES_2[Config.paytable_index_2])
				$HBoxContainer/ChipContainer2/Chip/Price.update_size()
				$HBoxContainer/Logo.visible = false

			else:
				$HBoxContainer/ChipContainer2.visible = false
				$HBoxContainer/Logo.visible = true


func _unhandled_input(event: InputEvent):
	if event.is_action_pressed("bets1_down"):
		Config.paytable_index = clamp(Config.paytable_index - 1, 0, paytable1_size - 1)
		set_chip_value(Config.CHIP_VALUES[Config.paytable_index])
		return

	if event.is_action_pressed("bets1_up"):
		Config.paytable_index = clamp(Config.paytable_index + 1, 0, paytable1_size - 1)
		set_chip_value(Config.CHIP_VALUES[Config.paytable_index])
		return

	if event.is_action_pressed("bets2_down"):
		Config.paytable_index_2 = clamp(Config.paytable_index_2 - 1, 0, paytable2_size - 1)
		$HBoxContainer/ChipContainer2/Chip/Price.text = Config.format_price(Config.CHIP_VALUES_2[Config.paytable_index_2])
		$HBoxContainer/ChipContainer2/Chip/Price.update_size()
		return

	if event.is_action_pressed("bets2_up"):
		Config.paytable_index_2 = clamp(Config.paytable_index_2 + 1, 0, paytable2_size - 1)
		$HBoxContainer/ChipContainer2/Chip/Price.text = Config.format_price(Config.CHIP_VALUES_2[Config.paytable_index_2])
		$HBoxContainer/ChipContainer2/Chip/Price.update_size()
		return


func set_chip_color(v):
	chip_color = v

	if has_node("HBoxContainer/ChipContainer/Chip"):
		$HBoxContainer/ChipContainer/Chip.texture = chip_textures[v]


func set_mesa_id(v):
	mesa_id = v
	var str_mesa_id = String(v).pad_zeros(3)

	if has_node("HBoxContainer/VBoxContainer/Control/TextureRect/HBoxContainer"):
		for i in range(str_mesa_id.length()):
			$HBoxContainer/VBoxContainer/Control/TextureRect/HBoxContainer\
				.get_node("Label%d" % (i + 1)).text = str_mesa_id.substr(i, 1)


func set_chip_value(v):
	chip_value = v

	if has_node("HBoxContainer/ChipContainer/Chip/Price"):
		$HBoxContainer/ChipContainer/Chip/Price.text = Config.format_price(v)
		$HBoxContainer/ChipContainer/Chip/Price.update_size()


func _on_broker_data_updated():
	set_mesa_id(Broker.data.get("tableNumber", 8))

	if Config.paytable_index == -1:
		set_chip_value(Broker.data.get("betConfig", {"chip": 10})["chip"])
	else:
		set_chip_value(Config.CHIP_VALUES[Config.paytable_index])

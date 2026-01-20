@tool
extends HBoxContainer


@export var chip_value := 0 : set = set_chip_value
@export var max_bet := 0 : set = set_max_bet
@export var min_bet := 0 : set = set_min_bet


# Called when the node enters the scene tree for the first time.
func _ready():
	if not Engine.is_editor_hint():
		if Config.paytable_index == -1:
			set_chip_value(Broker.data["betConfig"]["chip"])
			set_max_bet(Broker.data["betConfig"]["max"])
			set_min_bet(Broker.data["betConfig"]["min"])
		else:
			if Config.CHIP_VALUES.size() > Config.paytable_index:
				set_chip_value(Config.CHIP_VALUES[Config.paytable_index])
			if Config.MAX_BET_VALUES.size() > Config.paytable_index:
				set_max_bet(Config.MAX_BET_VALUES[Config.paytable_index])
			if Config.MIN_BET_VALUES.size() > Config.paytable_index:
				set_min_bet(Config.MIN_BET_VALUES[Config.paytable_index])


func set_chip_value(v):
	chip_value = v

	if has_node("Chip"):
		var new_v = float(v)
		var suffix = ""

		if v >= pow(10, 6):
			new_v = v / pow(10, 6)
			suffix = " MM"
		elif v >= pow(10, 3):
			new_v = v / pow(10, 3)
			suffix = " M"

		if new_v > 10:
			$Chip.text = "$%d" % new_v
		else:
			var formatted_value = "$%.1f" % new_v
			$Chip.text = "%s" % formatted_value.trim_suffix(".0")
		$Chip.text += suffix


func set_max_bet(v):
	max_bet = v
	if has_node("VBoxContainer/Max/Value"):
		$VBoxContainer/Max/Value.text = str(int(v))


func set_min_bet(v):
	min_bet = v
	if has_node("VBoxContainer/Min/Value"):
		$VBoxContainer/Min/Value.text = str(int(v))

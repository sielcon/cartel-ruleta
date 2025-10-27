@tool
extends Control


@export var hot_numbers: PackedStringArray: set = set_hot_numbers
@export var cold_numbers: PackedStringArray: set = set_cold_numbers

@export var hot_nodes # (Array, NodePath)
@export var cold_nodes # (Array, NodePath)


# Called when the node enters the scene tree for the first time.
func _ready():
	if not Engine.is_editor_hint():
		cold_numbers = Broker.data["historicalStatistics"]["cold"].slice(0, 4)
		hot_numbers = Broker.data["historicalStatistics"]["hot"].slice(0, 4)
#		cold_numbers[i] = String(Broker.data["statistics"][i][0])
#		hot_numbers[i] = String(Broker.data["statistics"] \
#			[Broker.data["statistics"].size() - i - 1][0])

	set_hot_numbers(hot_numbers)
	set_cold_numbers(cold_numbers)


func set_hot_numbers(v: PackedStringArray):
	hot_numbers = v

	if not hot_nodes.is_empty():
		for i in range(4):
			get_node(hot_nodes[i]).text = "00" if int(hot_numbers[i]) == 37 else hot_numbers[i]


func set_cold_numbers(v: PackedStringArray):
	cold_numbers = v

	if not cold_nodes.is_empty():
		for i in range(4):
			get_node(cold_nodes[i]).text = "00" if int(cold_numbers[i]) == 37 else cold_numbers[i]

@tool
extends Control


const MQTT_SAMPLES_LENGTH = 3

enum BoardType {
	AMERICANO_00,
	FRANCES_00,
	FRANCES_0,
}

@export var board_type: BoardType: set = set_board_type
@export var hot_values: PackedStringArray: set = set_hot_values
@export var cold_values: PackedStringArray: set = set_cold_values

var numbers := [
	# AMERICANO_00
	["0","28","9","26","30","11","7","20","32","17","5","22","34","15","3","24","36","13","1","37","27","10","25","29","12","8","19","31","18","6","21","33","16","4","23","35","14","2"],

	# FRANCES_00
	["0","32","15","19","4","21","2","25","17","34","6","27","13","36","11","30","8","23","10","37","5","24","16","33","1","20","14","31","9","22","18","29","7","28","12","35","3","26"],

	# FRANCES_0
	["0","32","15","19","4","21","2","25","17","34","6","27","13","36","11","30","8","23","10","5","24","16","33","1","20","14","31","9","22","18","29","7","28","12","35","3","26"],
]

var board_textures = [
	preload("res://assets/sprites/ruleta/skin1_cilest_00_americano.png"),
	preload("res://assets/sprites/ruleta/skin1_cilest_00_frances.png"),
	preload("res://assets/sprites/ruleta/skin1_cilest_0_frances.png"),
]


# Called when the node enters the scene tree for the first time.
func _ready():
	if not Engine.is_editor_hint():
		cold_values = Broker.data["historicalStatistics"]["cold"].slice(0, MQTT_SAMPLES_LENGTH)
		hot_values = Broker.data["historicalStatistics"]["hot"].slice(0, MQTT_SAMPLES_LENGTH)
#		cold_values.resize(MQTT_SAMPLES_LENGTH)
#		hot_values.resize(MQTT_SAMPLES_LENGTH)
#		for i in range(MQTT_SAMPLES_LENGTH):
#			cold_values[i] = String(Broker.data["statistics"][i][0])
#			hot_values[i] = String(Broker.data["statistics"] \
#				[Broker.data["statistics"].size() - i - 1][0])
		set_board_type(Broker.data["roulette_type"])

	# Just in case
	$HotNeedle.set_visible(false)
	$ColdNeedle.set_visible(false)

	# warning-ignore: RETURN_VALUE_DISCARDED
	connect("item_rect_changed", Callable(self, "on_item_rect_changed"))
	on_item_rect_changed()
	update_needles()


func set_hot_values(v: PackedStringArray):
	hot_values = v
#	update_needles()


func set_cold_values(v: PackedStringArray):
	cold_values = v
#	update_needles()


func set_board_type(v):
	board_type = v
	$Table.set_texture(board_textures[v])
	update_needles()


func on_item_rect_changed():
	# Update everyones pivot point
	var center = Vector2(size.x, size.y) / 2.0
	var all_needles = $Needles.get_children()
	all_needles.append_array([$Needles, $HotNeedle, $ColdNeedle])

	for needle in all_needles:
		needle.pivot_offset = center
		needle.pivot_offset = center


func update_needles():
	if not has_node("Needles"):
		return

	clear_needles()
	populate_needles($HotNeedle, hot_values)
	populate_needles($ColdNeedle, cold_values)


func populate_needles(needle, values):
	if values.is_empty():
		return

	for number in values:
		if str(int(number)) in numbers[board_type]:
			var needle_instance = needle.duplicate(DUPLICATE_USE_INSTANTIATION)
			var number_position = numbers[board_type].find(str(int(number)))
			var number_space = 360.0 / numbers[board_type].size()
			needle_instance.set_rotation(deg_to_rad(number_position * number_space))
			needle_instance.set_visible(true)
			$Needles.add_child(needle_instance)


func clear_needles():
	for needle in $Needles.get_children():
		needle.queue_free()

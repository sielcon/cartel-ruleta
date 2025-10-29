@tool
extends Control


const number_strings = {
  "0": "cero",
  "1": "uno",
  "2": "dos",
  "3": "tres",
  "4": "cuatro",
  "5": "cinco",
  "6": "seis",
  "7": "siete",
  "8": "ocho",
  "9": "nueve",
  "10": "diez",
  "11": "once",
  "12": "doce",
  "13": "trece",
  "14": "catorce",
  "15": "quince",
  "16": "dieciseis",
  "17": "diecisiete",
  "18": "dieciocho",
  "19": "diecinueve",
  "20": "veinte",
  "21": "veintiuno",
  "22": "veintidos",
  "23": "veintitres",
  "24": "veinticuatro",
  "25": "veinticinco",
  "26": "veintiseis",
  "27": "veintisiete",
  "28": "veintiocho",
  "29": "veintinueve",
  "30": "treinta",
  "31": "treintaiuno",
  "32": "treintaidos",
  "33": "treintaitres",
  "34": "treintaicuatro",
  "35": "treintaicinco",
  "36": "treintaiseis",
  "37": "doble cero",
}
const RED_NUMBERS = ["1", "3", "5", "7", "9", "12", "14", "16", "18", "19", "21", "23", "25", "27", "30", "32", "34", "36"]


@export var last_positions: Dictionary: set = set_last_positions
@export var row_nodes : Array[NodePath] # (Array, NodePath)
@export var car_nodes : Array[NodePath] # (Array, NodePath)
@export var car_icons : Array[Texture2D] # (Array, Texture2D)


class CustomSorter:
	static func sort_descending(a, b):
		return a[1] > b[1]


# Called when the node enters the scene tree for the first time.
func _ready():
	set_last_positions(last_positions)


func set_last_positions(v: Dictionary):
	last_positions = v

	var sorted = dict_to_array(v)
	sorted.sort_custom(Callable(CustomSorter, "sort_descending"))

	for i in range(last_positions.size()):
		if i < row_nodes.size():
			var number = sorted[i][0]
			var bonus = sorted[i][1]
			var row_node = get_node(row_nodes[i])
			var car_node = get_node(car_nodes[i])

			# this is not needed. We leave it to check everything's OK
			row_node.get_node("Number").text = str(38 - i)
			row_node.get_node("Text").text = number_strings[number]
			row_node.get_node("Bonus").text = "%dX" % bonus

			car_node.get_node("Label").text = number
			if int(number) < 1:
				car_node.texture = car_icons[1] # Green
			elif number in RED_NUMBERS:
				car_node.texture = car_icons[0] # Red
			else:
				car_node.texture = car_icons[2] # Black


func dict_to_array(dict: Dictionary) -> Array:
	var array := []
	for key in dict:
		array.push_back([key, dict[key]])

	return array

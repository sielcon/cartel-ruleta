tool
extends VBoxContainer


export (SpriteFrames) var numbers setget set_numbers
export (PoolStringArray) var history setget set_history
var number_nodes = [

	# main number
	"HBoxContainer/Control/TextureRect",

	# top row numbers
	"HBoxContainer/VBoxContainer/HBoxContainer/TextureRect",
	"HBoxContainer/VBoxContainer/HBoxContainer/TextureRect2",
	"HBoxContainer/VBoxContainer/HBoxContainer/TextureRect3",
	"HBoxContainer/VBoxContainer/HBoxContainer/TextureRect4",

	# middle row numbers
	"HBoxContainer/VBoxContainer/HBoxContainer2/TextureRect",
	"HBoxContainer/VBoxContainer/HBoxContainer2/TextureRect2",
	"HBoxContainer/VBoxContainer/HBoxContainer2/TextureRect3",
	"HBoxContainer/VBoxContainer/HBoxContainer2/TextureRect4",

	# bottom row numbers
	"HBoxContainer2/TextureRect",
	"HBoxContainer2/TextureRect2",
	"HBoxContainer2/TextureRect3",
	"HBoxContainer2/TextureRect4",
	"HBoxContainer2/TextureRect5",
	"HBoxContainer2/TextureRect6",
]


# Called when the node enters the scene tree for the first time.
func _ready():
	if not Engine.editor_hint and Broker.is_connected_to_broker():
		var updated_history: PoolStringArray
		updated_history.resize(number_nodes.size())

		for i in range(updated_history.size()):
			if Broker.data["last_numbers"].size() > i:
				updated_history[i] = String(Broker.data["last_numbers"][i])

		set_history(updated_history)


func set_numbers(v):
	numbers = v
	set_history(history)


func set_history(v):
	var number_nodes_size = number_nodes.size()
	var anim_name = numbers.get_animation_names()[0]
	v.resize(number_nodes_size)
	history = v

	if is_inside_tree():
		for i in range(number_nodes_size):
			var h = history[i]
			var number_index = 0 if h == "00" else int(min(numbers.get_frame_count(anim_name), max(1, int(h) + 1)))
			get_node(number_nodes[i]).visible = not h.empty()
			get_node(number_nodes[i]).texture = numbers.get_frame(anim_name, number_index)

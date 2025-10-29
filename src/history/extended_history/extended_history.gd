@tool
extends VBoxContainer


@export var numbers: SpriteFrames: set = set_numbers
@export var history: PackedStringArray: set = set_history
@export var number_nodes : Array[Texture2D] # (Array, Texture2D)


# Called when the node enters the scene tree for the first time.
func _ready():
	if not Engine.is_editor_hint():
		var updated_history := PackedStringArray([])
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
			var number_index = 0 if h == "37" else int(min(numbers.get_frame_count(anim_name), max(1, int(h) + 1)))
			number_nodes[i].visible = not h.is_empty()
			number_nodes[i].texture = numbers.get_frame(anim_name, number_index)

tool
extends HBoxContainer


export (SpriteFrames) var numbers setget set_numbers


export (PoolStringArray) var history = ["10", "9", "2", "18", "31", "30", "8", "14", "0", "26", "16"] setget set_history

var current = "23"


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


func set_numbers(v):
	numbers = v

	if has_node("InformationNumber"):
		for child in $InformationNumber.get_children():
			child.numbers = numbers


func set_history(v):
	v.resize($InformationNumber.get_child_count() + 1)
	history = v


func update_history_numbers():
	if has_node("InformationNumber"):
		var h = history.duplicate()
		h.invert()
		for i in range(1, history.size()):
			$InformationNumber.get_child(i).value = h[i]


func update_big_number():
	var anim_name = numbers.get_animation_names()[0]
	var number_index = 0 if current == "00" else min(numbers.get_frame_count(anim_name), max(1, int(current) + 1))
	$Number.texture = numbers.get_frame(anim_name, number_index)

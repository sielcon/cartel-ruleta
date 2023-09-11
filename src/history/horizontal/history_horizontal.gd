tool
extends HBoxContainer


export (SpriteFrames) var numbers setget set_numbers


export (PoolStringArray) var history = PoolStringArray(["10", "9", "00", "18", "31"]) setget set_history


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


func set_numbers(v):
	numbers = v

	if has_node("InformationNumber"):
		for child in $InformationNumber.get_children():
			child.numbers = numbers


func set_history(v):
	if has_node("InformationNumber"):
		v.resize($InformationNumber.get_child_count() + 1)
		history = v
		update_history_numbers()
		update_big_number()


func update_history_numbers():
	if has_node("InformationNumber"):
		var h = PoolStringArray(history)
		h.invert()
		for i in range(1, history.size()):
			$InformationNumber.get_child(i - 1).value = h[i]


func update_big_number():
	if has_node("Number") and numbers:
		var anim_name = numbers.get_animation_names()[0]
		var number_index = 0 if history[-1] == "00" else int(min(numbers.get_frame_count(anim_name), max(1, int(history[-1]) + 1)))
		$Number.texture = numbers.get_frame(anim_name, number_index)

tool
extends VBoxContainer


export (String) var value setget set_value
export (SpriteFrames) var numbers


var red_numbers = [2,4,6,8,10,13,15,17,19,20,22,24,26,28,31,33,35,37]


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


func set_value(v: String):
	value = v

	if not has_node("RedNumber") and v.is_valid_integer() or not is_instance_valid(numbers):
		return

	var anim_name = numbers.get_animation_names()[0]
	var number_index = 0 if v == "00" else int(min(numbers.get_frame_count(anim_name), max(1, int(v) + 1)))
	if number_index < 2:
		$GreenNumber.get_node("TextureRect").texture = numbers.get_frame(anim_name, number_index)
		show_number($GreenNumber)
	else:
		var node = $RedNumber if number_index in red_numbers else $BlackNumber
		node.get_node("TextureRect").texture = numbers.get_frame(anim_name, number_index)
		show_number(node)

func show_number(node: Node):
	for n in [$RedNumber, $GreenNumber, $BlackNumber]:
		n.get_node("TextureRect").set_visible(node == n)

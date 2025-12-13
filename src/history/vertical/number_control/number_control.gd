@tool
extends HBoxContainer


@export var value: String: set = set_value
@export var numbers: SpriteFrames


var red_numbers = [2,4,6,8,10,13,15,17,19,20,22,24,26,28,31,33,35]


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


func set_value(v: String):
	value = v

	if v.is_empty():
		for n in [$RedNumber, $GreenNumber, $BlackNumber]:
			n.get_node("TextureRect").set_visible(false)

		return

	if not has_node("RedNumber") and v.is_valid_int():
		return

	var anim_name = numbers.get_animation_names()[0]
	var number_index = 0 if v == "37" else int(min(numbers.get_frame_count(anim_name), max(1, int(v) + 1)))
	if number_index < 2:
		$GreenNumber.get_node("TextureRect").texture = numbers.get_frame_texture(anim_name, number_index)
		show_number($GreenNumber)
	else:
		var node = $RedNumber if number_index in red_numbers else $BlackNumber
		node.get_node("TextureRect").texture = numbers.get_frame_texture(anim_name, number_index)
		show_number(node)

func show_number(node: Node):
	for n in [$RedNumber, $GreenNumber, $BlackNumber]:
		n.get_node("TextureRect").set_visible(node == n)

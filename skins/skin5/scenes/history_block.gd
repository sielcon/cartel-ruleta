tool
extends VBoxContainer


const RED_NUMBERS = ["2","4","6","8","10","13","15","17","19","20","22","24","26","28","31","33","35","37"]

export (String) var next_number setget set_next_number
export (SpriteFrames) var numbers setget set_numbers
export (bool) var animate_next_number setget _animate_next_number
export (PoolStringArray) var history setget set_history


var current: String


# Called when the node enters the scene tree for the first time.
func _ready():
	if not Engine.editor_hint and Broker.is_connected_to_broker():
		pass


func set_history(v):
	history = v
	if has_node("MarginContainer/VBoxContainer"):
		v.resize($MarginContainer/VBoxContainer.get_child_count() + 1)

		update_history_numbers()


func set_next_number(v):
	next_number = v
	if has_node("CenterContainer/Number") and int(v) < 36:
		$CenterContainer/Number.text = v + " "

		if int(v) < 1:
			set_next_base("Green")
		elif v in RED_NUMBERS:
			set_next_base("Red")
		else:
			set_next_base("Black")


func set_next_base(node_name):
	for c in $CenterContainer/Base.get_children():
		c.modulate = Color.white if c.name == node_name else Color.transparent


func set_numbers(v):
	numbers = v
	if has_node("MarginContainer/VBoxContainer"):
		for i in range(1, history.size()):
			$MarginContainer/VBoxContainer.get_child(i).numbers = v

		update_history_numbers()


func update_history_numbers():
	if has_node("MarginContainer/VBoxContainer"):
		$MarginContainer/VBoxContainer.get_child(0).value = history[0]
		for i in range(1, history.size()):
			$MarginContainer/VBoxContainer.get_child(i - 1).value = history[i]


func _animate_next_number(_v):
	var before_last = history[1]
	if int(before_last) < 1:
		set_next_base("Green")
	elif before_last in RED_NUMBERS:
		set_next_base("Red")
	else:
		set_next_base("Black")

	$CenterContainer/Number.text = before_last + " "
	$AnimationPlayer2.play(str(1 + randi() % 3))
	$AnimationPlayer.play("RESET")
	$NewNumber.start()


func _on_Number_redraw():
	$CenterContainer/Number.rect_pivot_offset = Vector2($CenterContainer/Number.rect_size.x / 2.0, $CenterContainer/Number.rect_pivot_offset.y)


func _on_NewNumber_timeout():
	if has_node("AnimationPlayer"):
		$AnimationPlayer.play("new_number")
		$UpdateBigNumber.start()


func _on_UpdateBigNumber_timeout():
	set_next_number(history[0])
#	var last = history[0]
#	$CenterContainer/Number.text = last + " "
#	if int(last) < 1:
#		set_next_base("Green")
#	elif last in RED_NUMBERS:
#		set_next_base("Red")
#	else:
#		set_next_base("Black")

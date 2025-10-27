@tool
extends VBoxContainer


const RED_NUMBERS = ["1", "3", "5", "7", "9", "12", "14", "16", "18", "19", "21", "23", "25", "27", "30", "32", "34", "36"]

@export var next_number: String: set = set_next_number
@export var numbers: SpriteFrames: set = set_numbers
@export var animate_next_number: bool: set = _animate_next_number
@export var history: PackedStringArray: set = set_history


var current: String


# Called when the node enters the scene tree for the first time.
func _ready():
	if not Engine.is_editor_hint():
		var updated_history := PackedStringArray([])
		updated_history.resize($MarginContainer/VBoxContainer.get_child_count() + 1)
		updated_history.fill("")

		for i in range(updated_history.size()):
			if Broker.data["last_numbers"].size() > i:
				updated_history[i] = String(Broker.data["last_numbers"][i])

		set_history(updated_history)
		next_number = updated_history[0]

		$AnimationPlayer2.play(str(1 + randi() % 3))

	update_history_numbers()
	set_next_number(history[1])


func set_history(v):
	if has_node("MarginContainer/VBoxContainer"):
		v.resize($MarginContainer/VBoxContainer.get_child_count() + 1)
		history = v
		update_history_numbers()


func set_next_number(v):
	next_number = v
	if has_node("CenterContainer/Number") and int(v) < 38:
		$CenterContainer/Number.text = "00" if int(v) == 37 else v
		$CenterContainer/Number.text += " "

		if int(v) == 0 or int(v) == 37:
			set_next_base("Green")
		elif v in RED_NUMBERS:
			set_next_base("Red")
		else:
			set_next_base("Black")


func set_next_base(node_name):
	for c in $CenterContainer/Base.get_children():
		c.modulate = Color.WHITE if c.name == node_name else Color.TRANSPARENT


func set_numbers(v):
	numbers = v
	if has_node("MarginContainer/VBoxContainer"):
		for i in range(1, history.size()):
			$MarginContainer/VBoxContainer.get_child(i).numbers = v


func update_history_numbers():
	if has_node("MarginContainer/VBoxContainer") and not history.is_empty():
		$MarginContainer/VBoxContainer.get_child(0).value = history[0]
		for i in range(1, history.size()):
			$MarginContainer/VBoxContainer.get_child(i - 1).value = history[i]


func _animate_next_number(_v):
	if not history.is_empty():
		var before_last = history[1]
		if int(before_last) < 1:
			set_next_base("Green")
		elif before_last in RED_NUMBERS:
			set_next_base("Red")
		else:
			set_next_base("Black")

		$CenterContainer/Number.text = before_last + " "
		$AnimationPlayer.play("RESET")
		$NewNumber.start()


func _on_Number_redraw():
	$CenterContainer/Number.pivot_offset = Vector2($CenterContainer/Number.size.x / 2.0, $CenterContainer/Number.pivot_offset.y)


func _on_NewNumber_timeout():
	if has_node("AnimationPlayer"):
		$AnimationPlayer.play("new_number")
		$UpdateBigNumber.start()


func _on_UpdateBigNumber_timeout():
	set_next_number(history[0])


func show_old_number():
	$MarginContainer.add_theme_constant_override("offset_bottom", -280)
	$MarginContainer.add_theme_constant_override("offset_top", -50)
	current = next_number
	set_next_number(history[0])

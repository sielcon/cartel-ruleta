tool
extends VBoxContainer

export (String) var next_number
export (bool) var animate_next_number setget _animate_next_number
export (SpriteFrames) var numbers setget set_numbers


export (PoolStringArray) var history = PoolStringArray(["11", "00", "10", "9", "2", "18", "31", "30", "8", "14", "0", "26", "16"]) setget set_history

var current = "23"


# Called when the node enters the scene tree for the first time.
func _ready():
	if not Engine.editor_hint and Broker.is_connected_to_broker():
		var updated_history: PoolStringArray
		updated_history.resize(13)
		updated_history.fill("")

		for i in range(updated_history.size()):
			if Broker.data["last_numbers"].size() > i:
				updated_history[i] = String(Broker.data["last_numbers"][i])

		history = updated_history
		next_number = updated_history[0]

	update_history_numbers()
	current = history[-1]
	update_big_number()


func set_history(v):
	if has_node("MarginContainer/VBoxContainer"):
		v.resize($MarginContainer/VBoxContainer.get_child_count())
		history = v
		update_history_numbers()
		update_big_number()


func update_big_number():
	if has_node("Number"):
		var anim_name = numbers.get_animation_names()[0]
		var number_index = 0 if current == "00" else int(min(numbers.get_frame_count(anim_name), max(1, int(current) + 1)))
		$Number.texture = numbers.get_frame(anim_name, number_index)


func update_history_numbers():
	if has_node("MarginContainer/VBoxContainer"):
		for i in range(1, history.size()):
			$MarginContainer/VBoxContainer.get_child(i - 1).value = history[i]


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _animate_next_number(_v):
	if not has_node("AnimationPlayer"):
		return

	current = history[1]
	update_history_numbers()
	update_big_number()
	$AnimationPlayer.play("RESET")

	yield(get_tree().create_timer(2), "timeout")
	$AnimationPlayer.play("new_number")

	yield(get_tree().create_timer(1), "timeout")
	current = next_number
	update_big_number()


func set_numbers(v):
	numbers = v

	if has_node("MarginContainer/VBoxContainer"):
		for child in $MarginContainer/VBoxContainer.get_children():
			child.numbers = numbers

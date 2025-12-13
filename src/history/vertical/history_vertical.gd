@tool
extends VBoxContainer

@export var next_number: String
@export var animate_next_number: bool: set = _animate_next_number
@export var numbers: SpriteFrames: set = set_numbers


@export var history: PackedStringArray = PackedStringArray(["11", "37", "10", "9", "2", "18", "31", "30", "8", "14", "0", "26", "16"]): set = set_history

var current = "23"


# Called when the node enters the scene tree for the first time.
func _ready():
	if not Engine.is_editor_hint():
		var updated_history := PackedStringArray()
		updated_history.resize(12)
		updated_history.fill("")

		for i in range(updated_history.size()):
			if Broker.data["last_numbers"].size() > i:
				updated_history[i] = str(Broker.data["last_numbers"][i])

		history = updated_history
		next_number = updated_history[0]

	update_history_numbers()
	current = history[1]
	update_big_number()


func set_history(v):
	history = v
	if has_node("MarginContainer/VBoxContainer"):
		v.resize($MarginContainer/VBoxContainer.get_child_count())
		update_history_numbers()
		update_big_number()


func update_big_number():
	if has_node("Number"):
		var anim_name = numbers.get_animation_names()[0]
		var number_index = 0 if current == "37" else int(min(numbers.get_frame_count(anim_name), max(1, int(current) + 1)))
		$Number.texture = numbers.get_frame_texture(anim_name, number_index)


func update_history_numbers():
	if has_node("MarginContainer/VBoxContainer"):
		for i in range(1, history.size()):
			$MarginContainer/VBoxContainer.get_child(i).value = history[i]


func set_numbers(v):
	numbers = v

	if has_node("MarginContainer/VBoxContainer"):
		for child in $MarginContainer/VBoxContainer.get_children():
			child.numbers = numbers


func _animate_next_number(_v):
	if not has_node("AnimationPlayer"):
		return

	current = history[1]
	update_history_numbers()
	update_big_number()
	$AnimationPlayer.play("RESET")

func _on_update_big_number_timeout():
	current = next_number
	update_big_number()


func show_old_number():
	$AnimationPlayer.play("no new number")
	current = next_number
	update_big_number()
	$MarginContainer/VBoxContainer.get_child($MarginContainer/VBoxContainer.get_child_count() - 1).value = ""

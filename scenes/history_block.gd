tool
extends VBoxContainer

export (String) var next_number
export (bool) var animate_next_number setget animate_next_number
export (Array, StreamTexture) var numbers


var history: PoolStringArray setget set_history

var current = "23"


# Called when the node enters the scene tree for the first time.
func _ready():
	history = ["10", "9", "2", "18", "31", "30", "8", "14", "0", "26", "16"]
	update_history_numbers()
	update_big_number()


func set_history(v):
	history = v
	update_history_numbers()


func update_big_number():
	current = next_number
	var number_index = 0 if current == "00" else min(numbers.size(), max(1, int(current) + 1))
	$Number.texture = numbers[number_index]


func update_history_numbers():
	for i in range(history.size()):
		$MarginContainer/VBoxContainer.get_child(i).value = history[history.size() - i - 1]


# Called every frame. 'delta' is the elapsed time since the previous frame.
func animate_next_number(_v):
	history.push_back(current)
	if history.size() > $MarginContainer/VBoxContainer.get_child_count():
		history.remove(0)

	update_history_numbers()
	$AnimationPlayer.play("RESET")

	yield(get_tree().create_timer(2), "timeout")
	$AnimationPlayer.play("new_number")

	yield(get_tree().create_timer(1), "timeout")
	update_big_number()

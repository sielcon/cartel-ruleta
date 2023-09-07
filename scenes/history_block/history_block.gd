tool
extends VBoxContainer

export (String) var next_number
export (bool) var animate_next_number setget animate_next_number
export (Array, StreamTexture) var numbers


export (PoolStringArray) var history = ["10", "9", "2", "18", "31", "30", "8", "14", "0", "26", "16"] setget set_history

var current = "23"


# Called when the node enters the scene tree for the first time.
func _ready():
	update_history_numbers()
	current = history[-1]
	update_big_number()


func set_history(v):
	history = v
	update_history_numbers()


func update_big_number():
	var number_index = 0 if current == "00" else min(numbers.size(), max(1, int(current) + 1))
	$Number.texture = numbers[number_index]


func update_history_numbers():
	if has_node("MarginContainer/VBoxContainer"):
		for i in range(history.size()):
			$MarginContainer/VBoxContainer.get_child(i).value = history[history.size() - i - 1]


# Called every frame. 'delta' is the elapsed time since the previous frame.
func animate_next_number(_v):
	update_history_numbers()
	$AnimationPlayer.play("RESET")

	yield(get_tree().create_timer(2), "timeout")
	$AnimationPlayer.play("new_number")

	yield(get_tree().create_timer(1), "timeout")
	current = next_number
	update_big_number()

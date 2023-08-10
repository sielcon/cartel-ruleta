tool
extends Node


export var starting_item: int
export var time_per_item: float = 1.0 setget set_time_per_item
export var is_on = false setget set_is_on
export(Array) var items


var current_item = 0
var timer = Timer.new()


# Called when the node enters the scene tree for the first time.
func _ready():
	timer.connect("timeout", self, "_on_Timer_timeout")
	add_child(timer)

	if items.size() > 0:
		for item in items:
			if item:
				get_node(item).visible = false

		current_item = max(0, min(items.size() - 1, starting_item))
		var item = items[current_item]
		if item:
			get_node(item).visible = true

		set_is_on(is_on)

	else:
		is_on = false


func set_is_on(v: bool):
	is_on = v
	if timer.is_inside_tree():
		if v:
			timer.start()
		else:
			timer.stop()


func set_time_per_item(v: float):
	time_per_item = v
	timer.wait_time = v


func _on_Timer_timeout():
	if items[current_item]:
		get_node(items[current_item]).visible = false

	var next_item = (current_item + 1) % items.size()
	if items[next_item]:
		get_node(items[next_item]).visible = true

	current_item = next_item

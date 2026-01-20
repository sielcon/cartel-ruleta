@tool
extends Node


@export var starting_item: int
@export var time_per_item: float = 1.0: set = set_time_per_item
@export var is_on = false: set = set_is_on
@export var items : Array[NodePath]

@onready var tween := $Tween


var current_item = 0
var timer = Timer.new()


# Called when the node enters the scene tree for the first time.
func _ready():
	timer.connect("timeout", Callable(self, "_on_Timer_timeout"))
	add_child(timer)

	if not Engine.is_editor_hint():
		if items.size() > 0:
			for item in items:
				if item:
					get_node(item).visible = false
					get_node(item).modulate = Color.TRANSPARENT

			current_item = max(0, min(items.size() - 1, starting_item))
			var item = items[current_item]
			if item:
				get_node(item).visible = true
				get_node(item).modulate = Color.WHITE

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
		var n = get_node(items[current_item])
		n.visible = false
		tween.interpolate_property(n, "position", n.position, n.position + Vector2(20, 0), 0.24, Tween.TRANS_SINE, Tween.EASE_IN)
		tween.interpolate_property(n, "modulate", Color.WHITE, Color.TRANSPARENT, 0.24, Tween.TRANS_SINE, Tween.EASE_IN)
		tween.interpolate_property(n, "visible", true, false, 0.001, Tween.TRANS_LINEAR, Tween.EASE_IN_OUT, 0.24)
#
	var next_item = (current_item + 1) % items.size()
	if items[next_item]:
		var n = get_node(items[next_item])
		n.visible = true
		tween.interpolate_property(n, "position", n.position, n.position - Vector2(20, 0), 0.24, Tween.TRANS_BACK, Tween.EASE_OUT, 0.24)
		tween.interpolate_property(n, "modulate", Color.TRANSPARENT, Color.WHITE, 0.24, Tween.TRANS_SINE, Tween.EASE_OUT, 0.24)
#
	#tween.start()
	current_item = next_item

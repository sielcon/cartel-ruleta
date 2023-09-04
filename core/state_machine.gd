tool
extends Node


export var states: Dictionary # Dictionary<String, State>
export var next: String

# Debug controls
export var switch_to_next: bool setget debug_switch_to_next


var current: Node


func _ready():
	if not Engine.editor_hint:

	# Auto-enter first state
		if states.size() > 0:
			next = states.keys()[0]
			enter_state()


func enter_state():
	if states.has(next):
		current = states[next].instance()
		add_child(current)
		current.transition_in(true)


func exit_state():
	if next != null:
		var old = current
		current.transition_out(true)
		enter_state()

		yield(old, "exited")
		old.queue_free()


func switch_state(state, exit_current = false):
	next = state

	if exit_current:
		exit_state()


func debug_switch_to_next(_v: bool):
	if not next.empty():
		enter_state()

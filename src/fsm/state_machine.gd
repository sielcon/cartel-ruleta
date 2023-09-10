tool
extends Node


export var states: Dictionary # Dictionary<String, State>
export var next: String

# Debug controls
export var switch_to_next: bool setget debug_switch_to_next


var current: Node


func _ready():
	if not Engine.editor_hint:
		VisualServer.set_default_clear_color(Color.black)

		# Auto-enter first state
		if states.size() > 0:
			next = states.keys()[0]
			enter_state()


func enter_state():
	if states.has(next):
		# do this to refresh cache
		var scene = ResourceLoader.load(states[next].resource_path, "PackedScene", true)
		current = scene.instance()
		add_child(current)
		current.transition_in(true)


func exit_state():
	if next != null:
		var old = current
		enter_state()

		if old:
			old.transition_out(true)
			yield(old, "exited")
			old.queue_free()


func switch_state(state, exit_current = false):
	next = state
	exit_state()


func debug_switch_to_next(_v: bool):
	if not next.empty():
		switch_state(next)

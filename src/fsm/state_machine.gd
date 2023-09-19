tool
extends Node


const states = [
	{
		"1": "res://skins/skin1/screens/first_screen.tscn",
		"2": "res://skins/skin1/screens/second_screen.tscn",
		"3": "res://skins/skin1/screens/third_screen.tscn",
		"4": "res://skins/skin1/screens/fourth_screen.tscn",
	},
	{
		"1": "res://skins/skin2/screens/first_screen.tscn",
		"2": "res://skins/skin2/screens/second_screen.tscn",
		"3": "res://skins/skin2/screens/third_screen.tscn",
		"4": "res://skins/skin2/screens/fourth_screen.tscn",
	},
	{
		"1": "res://skins/skin3/screens/first_screen.tscn",
		"2": "res://skins/skin3/screens/second_screen.tscn",
		"3": "res://skins/skin3/screens/third_screen.tscn",
		"4": "res://skins/skin3/screens/fourth_screen.tscn",
	},
	{
		"1": "res://skins/skin4/screens/first_screen.tscn",
		"2": "res://skins/skin4/screens/second_screen.tscn",
		"3": "res://skins/skin4/screens/third_screen.tscn",
		"4": "res://skins/skin4/screens/fourth_screen.tscn",
	},
]

enum Skin {
	skin_1,
	skin_2,
	skin_3,
	skin_4,
}


export (Skin) var skin
export var next: String

# Debug controls
export var switch_to_next: bool setget debug_switch_to_next


var current: Node
var old: Node
var thread: Thread
var next_scene: PackedScene

# MQTT
const MQTT_TOPIC = "test"
const MQTT_QOS = 0
var mqtt_data: Array = []


func _ready():
	if not Engine.editor_hint:
		$PahoClient.initialise()
		VisualServer.set_default_clear_color(Color.black)

		# configurable arguments
		var cmdline_args = get_cmdline_arguments()
		if not cmdline_args.empty():
			set_meta("use_spacebar", cmdline_args.has("use_spacebar"))

			# Auto-enter first state of the selected skin
			skin = int(cmdline_args.get("skin", 0))
			if states[skin].size() > 0:
				next = states[skin].keys()[0]
				load_next_scene()

			if cmdline_args.has("loop_time"):
				var t = Timer.new()
				t.wait_time = int(cmdline_args["loop_time"])
				t.one_shot = false
				t.connect("timeout", self, "goto_next_scene")
				add_child(t)
				t.start()


func _process(_delta):
	if not mqtt_data.empty():
		for d in mqtt_data:
			skin = d.skin
			switch_state(d.screen)
		mqtt_data.clear()


func _input(event):
	if not Engine.editor_hint:
		if event is InputEventKey and event.pressed:
			if event.scancode == KEY_ESCAPE:
				get_tree().quit(0)
			if event.scancode == KEY_SPACE and get_meta("use_spacebar", false):
				goto_next_scene()


func load_next_scene():
	thread = Thread.new()
	if thread.start(self, "scene_load", states[skin][next]) != OK:
		printerr("cant create thread")


func scene_load(path):
	var ril = ResourceLoader.load_interactive(path)
	while true:
		var err = ril.poll()
		if err == ERR_FILE_EOF:
			next_scene = ril.get_resource()
			break
		elif err != OK:
			printerr("error loading ", path)
			break
	call_deferred("enter_state")


func enter_state():
	# Always wait for threads to finish, this is required on Windows.
	thread.wait_to_finish()

	current = next_scene.instance()
	if old:
		add_child_below_node(old, current)
	else:
		add_child(current)

	current.call_deferred("_transition_in", true)
	if old:
		old._transition_out(true)
		yield(old, "exited")
		old.queue_free()


func exit_state():
	if next != null and states[skin].has(next):
		if not is_instance_valid(thread) or not thread.is_alive():
			old = current
			load_next_scene()


func switch_state(state):
	next = state
	exit_state()


func debug_switch_to_next(_v: bool):
	if not next.empty():
		switch_state(next)


func get_cmdline_arguments() -> Dictionary:
	var arguments = {}
	for argument in OS.get_cmdline_args():
		if argument.find("=") > -1:
			var key_value = argument.split("=")
			arguments[key_value[0].lstrip("--")] = key_value[1]
		else:
			# Options without an argument will be present in the dictionary,
			# with the value set to an empty string.
			arguments[argument.lstrip("--")] = ""

	return arguments


func goto_next_scene():
	var current_index = states[skin].keys().find(next)
	switch_state(states[skin].keys()[(current_index + 1) % states[skin].size()])


func _on_PahoClient_received(_topic, payload):
	var json = JSON.parse(payload)
	if json.error == OK:
		mqtt_data.push_back(json.result)


func _on_PahoClient_connected(_reason_code):
	$PahoClient.subscribe(MQTT_TOPIC, MQTT_QOS)

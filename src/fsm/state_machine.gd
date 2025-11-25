@tool
extends Node


const states = [
	[
		"res://skins/skin1/screens/first_screen.tscn",
		"res://skins/skin1/screens/second_screen.tscn",
		"res://skins/skin1/screens/third_screen.tscn",
		preload("res://skins/skin1/screens/fourth_screen.tscn"),
	],
	[
		"res://skins/skin2/screens/first_screen.tscn",
		"res://skins/skin2/screens/second_screen.tscn",
		"res://skins/skin2/screens/third_screen.tscn",
		preload("res://skins/skin2/screens/fourth_screen.tscn"),
	],
	[
		"res://skins/skin3/screens/first_screen.tscn",
		"res://skins/skin3/screens/second_screen.tscn",
		"res://skins/skin3/screens/third_screen.tscn",
		preload("res://skins/skin3/screens/fourth_screen.tscn"),
	],
	[
		"res://skins/skin4/screens/first_screen.tscn",
		"res://skins/skin4/screens/second_screen.tscn",
		"res://skins/skin4/screens/third_screen.tscn",
		preload("res://skins/skin4/screens/fourth_screen.tscn"),
	],
	[
		"res://skins/skin5/screens/first_screen.tscn",
		"res://skins/skin5/screens/second_screen.tscn",
		"res://skins/skin5/screens/third_screen.tscn",
		preload("res://skins/skin5/screens/fourth_screen.tscn"),
	],
]

enum UISkin {
	skin_1,
	skin_2,
	skin_3,
	skin_4,
}


@export var skin: UISkin
@export var next := -1

# Debug controls
@export var switch_to_next: bool: set = debug_switch_to_next


var current: Node
var old: Node
var thread: Thread
var next_scene: PackedScene
var just_spinned := false
var just_opened := false
var is_spinning := false
var is_transitioning := false


func _ready():
	$LoadingSpinner.visible = OS.is_debug_build()
	var cmdline_args = get_cmdline_arguments()
	if not Engine.is_editor_hint():
		if Broker.is_connected_to_broker():
			_on_broker_connected(0)
			_on_broker_data_updated()
		else:
			# warning-ignore: RETURN_VALUE_DISCARDED
			Broker.connect("connected", Callable(self, "_on_broker_connected"))
		# warning-ignore: RETURN_VALUE_DISCARDED
		Broker.connect("data_updated", Callable(self, "_on_broker_data_updated"))
		RenderingServer.set_default_clear_color(Color.BLACK)
		$Timer.wait_time = Config.SCREEN_TIMEOUT

		set_meta("demo_mode", cmdline_args.has("demo_mode"))
		ProjectSettings.set("debug/settings/stdout/print_fps", cmdline_args.has("print_fps"))

		if cmdline_args.has("clear_cache"):
			DirAccess.remove_absolute(Config.CACHE_FILE)
			Config.paytable_index = -1
			Config.paytable_index_2 = 0

		# configurable arguments
		if OS.is_debug_build():
			if not cmdline_args.is_empty():
				set_meta("use_spacebar", cmdline_args.has("use_spacebar"))

				get_window().mode = Window.MODE_EXCLUSIVE_FULLSCREEN if (not cmdline_args.has("use_windowed")) else Window.MODE_WINDOWED

				# Auto-enter first state of the selected skin
				if cmdline_args.has("skin"):
					skin = int(cmdline_args.get("skin", 0)) as UISkin
					if states[skin].size() > 0:
						next = 0
						load_next_scene()


	if not Config.logos["screen"].is_empty():
		var image = Image.new()
		image.load(Config.logos["screen"])

		var logo = ImageTexture.create_from_image(image)
		$Overlay/ClosedTable/TextureRect.texture = logo
		$Overlay/ClosedTable/TextureRect.visible = true


func _input(event):
	if not Engine.is_editor_hint():
		if event is InputEventKey and event.pressed:
			if event.keycode == KEY_ESCAPE:
				get_tree().quit(0)

			if get_meta("use_spacebar", false):
				if event.keycode == KEY_SPACE and not event.echo:
					goto_next_scene()


func load_next_scene():
#	scene_load(states[skin][next])
	if thread and thread.is_started():
		thread.wait_to_finish()

	match typeof(states[skin][next]):
		TYPE_STRING:
			$LoadingSpinner.move_to_front()
			thread = Thread.new()
			if thread.start(scene_load.bind(states[skin][next])) != OK:
				printerr("cant create thread")
		TYPE_OBJECT:
			next_scene = states[skin][next]
			enter_state()


func scene_load(path):
	if ResourceLoader.load_threaded_request(path) == OK:
		while true:
			var err = ResourceLoader.load_threaded_get_status(path)
			if err == ResourceLoader.THREAD_LOAD_LOADED:
				next_scene = ResourceLoader.load_threaded_get(path)
				break
			elif err != ResourceLoader.THREAD_LOAD_IN_PROGRESS:
				printerr("error loading ", path)
				break

		call_deferred("enter_state")


func enter_state():
	# Always wait for threads to finish, this is required on Windows.
	if thread and thread.is_alive():
		thread.wait_to_finish()

	if next_scene.can_instantiate():
		current = next_scene.instantiate()
		add_child(current)
		if is_instance_valid(old):
			old.move_to_front()

	# Always have this node on top
	$Overlay.move_to_front()

	# Transition new and old screens simultaneusly
	is_transitioning = true
	current.call_deferred("_transition_in", true)
	if is_instance_valid(old):
		old._transition_out(true)
		await old.exited
		old.queue_free()

	is_transitioning = false
	$Timer.start()


func exit_state():
	# Avoid transition interruptions
	if is_transitioning:
		if is_instance_valid(old):
			await old.exited
		else:
			await current.entered

	if next != null and states.size() > skin and states[skin].size() > next:
		if is_instance_valid(thread) and thread.is_alive():
			thread.wait_to_finish()

		old = current
		load_next_scene()


func switch_state(state):
	if next != state:
		next = state
		exit_state()


func debug_switch_to_next(_v: bool):
	if not next != null:
		exit_state()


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
	switch_state((next + 1) % 3)


func _on_broker_connected(_reason_code):
	$Overlay/NoConnection.hide()
	$Overlay/NoInfo.visible = true


func _on_broker_data_updated():
	var has_info = Broker.data.has("table_state") and Broker.data.has("skin")
	var show_overlay = false
	if has_info:
		skin = Broker.data.get("skin", 0)
		match int(Broker.data["table_state"]):
			0:
				if just_opened:
					just_opened = false
					switch_state(0)

				if is_spinning:
					just_spinned = true
					is_spinning = false

			2:
				if not is_spinning:
					switch_state(3)
					$Timer.stop()
					next = -1 # reset screen counter
					is_spinning = true

			3:
				$Timer.stop()
				next = -1 # reset screen counter
				just_opened = true

				if Broker.data["openTime"]["limit"] == 0 and Broker.data["openTime"]["left"] == 0:
						$Overlay/ClosedTable/Time.hide()
						$Overlay/ClosedTable/Label.text = """La mesa %s
			está cerrada""" % Broker.data.get("tableNumber", 8)
				else:
					if Broker.data["openTime"]["limit"] < Broker.data["openTime"]["left"]:
						var hours_left = floor(Broker.data["openTime"]["left"] / 3600.0)
						var minutes_left = floor(Broker.data["openTime"]["left"] / 60.0)
						var seconds_left = Broker.data["openTime"]["left"] - (minutes_left * 60)
						$Overlay/ClosedTable/Time.text = "%02d:%02d:%02d" % [hours_left, minutes_left, seconds_left]
						$Overlay/ClosedTable/Label.text = "La mesa comenzará en breve"
					else:
						$Overlay/ClosedTable/Time.hide()
						$Overlay/ClosedTable/Label.text = "La mesa comenzará proximamente"

				$Overlay/ClosedTable.show()
				show_overlay = true

		if not is_instance_valid(current):
			if thread == null or not thread.is_alive():
				next = 0
				load_next_scene()

	$Overlay/NoInfo.visible = !has_info

	$Overlay.visible = show_overlay or not has_info

	if Broker.data.has("services"):
		var services = ""
		for i in range(Broker.data["services"].length()):
			var _char = Broker.data["services"].substr(i, 1)
			if _char == _char.to_lower():
				services += _char.to_upper()
		$Services.text = services


func _on_child_entered_tree(_node):
	$Services.call_deferred("move_to_front")

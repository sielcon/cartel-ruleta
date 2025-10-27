extends Control


@export var skip_splash := false


var ril: ResourceLoader
var main_scene: PackedScene


# Called when the node enters the scene tree for the first time.
func _ready():
	if not OS.is_debug_build():
		skip_splash = false

	ril = ResourceLoader.load_threaded_request("res://main.tscn")
	$VideoStreamPlayer.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if is_instance_valid(ril):
		var err = ril.poll()
		set_process(err == OK)
		if err == ERR_FILE_EOF:
			main_scene = ril.get_resource()

			if skip_splash:
				# warning-ignore: RETURN_VALUE_DISCARDED
				get_tree().change_scene_to_packed(main_scene)



func _on_Timer_timeout():
	var t = get_tree().create_tween().set_parallel(true)
	t.tween_property($TextureRect, "modulate", Color.TRANSPARENT, .24).from(Color.WHITE)
	t.tween_property($VideoStreamPlayer, "modulate", Color.WHITE, .24).from(Color.TRANSPARENT)
	t.chain().tween_callback(Callable($VideoStreamPlayer, "play"))

	$VideoStreamPlayer.visible = true


func _on_VideoPlayer_finished():
	if is_instance_valid(main_scene):
		# warning-ignore: RETURN_VALUE_DISCARDED
		ril.wait()

	# warning-ignore: RETURN_VALUE_DISCARDED
	get_tree().change_scene_to_packed(main_scene)

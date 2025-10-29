extends Control


@export_file("*.tscn") var main_scene
@export var skip_splash := false


var main_packed_scene : PackedScene


# Called when the node enters the scene tree for the first time.
func _ready():
	if not OS.is_debug_build():
		skip_splash = false

	ResourceLoader.load_threaded_request(main_scene)
	$VideoStreamPlayer.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	var status = ResourceLoader.load_threaded_get_status(main_scene)
	set_process(status == ResourceLoader.THREAD_LOAD_IN_PROGRESS)
	if status == ResourceLoader.THREAD_LOAD_LOADED:
		main_packed_scene = ResourceLoader.load_threaded_get(main_scene)

		if skip_splash:
			get_tree().change_scene_to_packed(main_packed_scene)



func _on_Timer_timeout():
	var t = get_tree().create_tween().set_parallel(true)
	t.tween_property($TextureRect, "modulate", Color.TRANSPARENT, .24).from(Color.WHITE)
	t.tween_property($VideoStreamPlayer, "modulate", Color.WHITE, .24).from(Color.TRANSPARENT)
	t.chain().tween_callback(Callable($VideoStreamPlayer, "play"))

	$VideoStreamPlayer.visible = true


func _on_VideoPlayer_finished():
	if is_instance_valid(main_packed_scene):
		main_packed_scene = ResourceLoader.load_threaded_get(ResourceUID.uid_to_path(main_scene))

	get_tree().change_scene_to_packed(main_packed_scene)

@tool
extends "res://src/fsm/state.gd"


func _ready():
#	Broker.connect("data_updated", self, "_on_broker_data_updated")

	if not Engine.is_editor_hint():
		_on_broker_data_updated()
		var videos := Config.get_video_for(2)
		var streams = [VideoStreamTheora.new(), VideoStreamTheora.new()]
		for i in range(streams.size()):
			streams[i].set_file(videos[i])

		$FirstVideo.stream = streams[0]
		$SecondVideo.stream = streams[1]
		streams.clear()

		if not Config.logos["screen"].is_empty():
			var image = Image.new()
			image.load(Config.logos["screen"])

			var logo = ImageTexture.new()
			logo.create_from_image(image)
			$CentralFrame/LogoInformation/Logo.texture = logo


func _on_broker_data_updated():
	if Broker.data["table_state"] == 1 and \
		$AnimationPlayer.assigned_animation != "show_msg" and \
		not get_tree().current_scene.get_meta("demo_mode", false):
			$AnimationPlayer.play("show_msg")


func _transition_in(_v):
	if not Engine.is_editor_hint():
		if get_tree().current_scene.get_meta("demo_mode", false):
			$Message.text = "Modo de prueba"
			$Message.percent_visible = 1
		else:
			$Message.percent_visible = 1 if Broker.data["table_state"] == 1 else 0

	$AnimationPlayer.play("in")
	await $AnimationPlayer.animation_finished

	$CentralFrame.is_on = true
	$FirstVideo.play()
	$SecondVideo.play()

	emit_signal("entered")


func _transition_out(_v):
	$FirstVideo.stop()
	$SecondVideo.stop()
	$AnimationPlayer.play("out")
	$CentralFrame.is_on = false
	await $AnimationPlayer.animation_finished

	emit_signal("exited")


func _notification(what):
	match what:
		Node.NOTIFICATION_EXIT_TREE:
			$CentralFrame/LogoInformation/Logo.texture = null

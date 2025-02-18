tool
extends "res://src/fsm/state.gd"


func _ready():
#	Broker.connect("data_updated", self, "_on_broker_data_updated")

	if not Engine.editor_hint:
		_on_broker_data_updated()
		var stream := VideoStreamTheora.new()
		stream.set_file(Config.get_video_for(3)[0])
		$VideoPlayer.stream = stream
		Config.show_compiled_videos = false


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
	yield($AnimationPlayer, "animation_finished")

	$VideoPlayer.play()

	emit_signal("entered")


func _transition_out(_v):
	$VideoPlayer.stop()
	$AnimationPlayer.play("out")
	yield($AnimationPlayer, "animation_finished")

	emit_signal("exited")

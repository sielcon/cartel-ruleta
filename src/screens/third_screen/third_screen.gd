tool
extends "res://src/fsm/state.gd"


func _ready():
	Broker.connect("data_updated", self, "_on_broker_data_updated")

	if not Engine.editor_hint:
		var stream := VideoStreamTheora.new()
		stream.set_file(Config.get_video_for(3)[0])
		$VideoPlayer.stream = stream
		Config.show_compiled_videos = false


func _on_broker_data_updated():
	if Broker.data["table_state"] != 0 and $AnimationPlayer.assigned_animation != "show_msg":
		$AnimationPlayer.play("show_msg")


func _transition_in(_v):
	if not Engine.is_editor_hint():
		$Message.percent_visible = 1 if Broker.data["table_state"] != 0 else 0

	$AnimationPlayer.play("in")
	yield($AnimationPlayer, "animation_finished")

	$VideoPlayer.play()

	emit_signal("entered")


func _transition_out(_v):
	$VideoPlayer.stop()
	$AnimationPlayer.play("out")
	yield($AnimationPlayer, "animation_finished")

	emit_signal("exited")

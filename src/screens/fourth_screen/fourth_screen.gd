tool
extends "res://src/fsm/state.gd"


func _transition_in(_v):
	$AnimationPlayer.play("in")
	Config.show_compiled_videos = false

	emit_signal("entered")


func _transition_out(_v):
	$AnimationPlayer.play("out")
	yield($AnimationPlayer, "animation_finished")

	emit_signal("exited")

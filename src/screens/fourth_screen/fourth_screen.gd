tool
extends "res://src/fsm/state.gd"


func transition_in(v):
	$AnimationPlayer.play("in")


func transition_out(v):
	$AnimationPlayer.play("out")
	yield($AnimationPlayer, "animation_finished")

	emit_signal("exited")

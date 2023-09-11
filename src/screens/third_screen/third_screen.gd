tool
extends "res://src/fsm/state.gd"


func _transition_in(_v):
	$AnimationPlayer.play("in")
	yield($AnimationPlayer, "animation_finished")

	$VideoPlayer.play()
	$Timer.start()


func _transition_out(_v):
	$VideoPlayer.stop()
	$AnimationPlayer.play("out")
	yield($AnimationPlayer, "animation_finished")

	emit_signal("exited")

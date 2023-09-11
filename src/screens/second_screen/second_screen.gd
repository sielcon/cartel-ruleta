tool
extends "res://src/fsm/state.gd"


func _transition_in(_v):
	$AnimationPlayer.play("in")
	yield($AnimationPlayer, "animation_finished")

	$CentralFrame.is_on = true
	$FirstVideo.play()
	$SecondVideo.play()
	$Timer.start()


func _transition_out(_v):
	$FirstVideo.stop()
	$SecondVideo.stop()
	$AnimationPlayer.play("out")
	$CentralFrame.is_on = false
	yield($AnimationPlayer, "animation_finished")

	emit_signal("exited")

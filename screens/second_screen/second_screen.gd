tool
extends "res://screens/screens.gd"


func transition_in(v):
	$AnimationPlayer.play("in")
	yield($AnimationPlayer, "animation_finished")

	$CentralFrame.is_on = true
	$FirstVideo.play()
	$SecondVideo.play()
	$Timer.start()


func transition_out(v):
	$AnimationPlayer.play("out")
	$CentralFrame.is_on = false
	yield($AnimationPlayer, "animation_finished")

	emit_signal("exited")

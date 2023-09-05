tool
extends "res://screens/screens.gd"


func transition_in(v):
	$CentralFrame.is_on = true
	$FirstVideo.play()
	$SecondVideo.play()
	$AnimationPlayer.play("in")


func transition_out(v):
	$AnimationPlayer.play("out")
	yield($AnimationPlayer, "animation_finished")
	emit_signal("exited")

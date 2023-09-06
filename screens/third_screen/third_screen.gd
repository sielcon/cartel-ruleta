tool
extends "res://screens/screens.gd"


func transition_in(v):
	$AnimationPlayer.play("in")
	yield($AnimationPlayer, "animation_finished")
	
	$VideoPlayer.play()
	$Timer.start()


func transition_out(v):
	$AnimationPlayer.play("out")
	yield($AnimationPlayer, "animation_finished")
	
	emit_signal("exited")

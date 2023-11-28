tool
extends "res://src/fsm/state.gd"


func _ready():
	Broker.connect("data_updated", self, "_on_broker_data_updated")


func _on_broker_data_updated():
	if Broker.bets_closed and $AnimationPlayer.assigned_animation != "show_msg":
		$AnimationPlayer.play("show_msg")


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

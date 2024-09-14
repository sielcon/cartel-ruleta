tool
extends "res://src/fsm/state.gd"


func _transition_in(_v):
	$AnimationPlayer.play("in")
	# dont wait or the widgets will show their final values
#	yield($AnimationPlayer, "animation_finished")

	$SecondBlock/Colores._tween_values(true)
	$SecondBlock/Columnas._tween_values(true)
	$SecondBlock/LowHigh._tween_values(true)
	$SecondBlock/Docenas._tween_values(true)
	$SecondBlock/ParImpar._tween_values(true)

	if get_tree().current_scene.just_spinned:
		$History/NewNumber.start()
		get_tree().current_scene.just_spinned = false
	else:
		$History.show_old_number()

	emit_signal("entered")


func _transition_out(_v):
	$AnimationPlayer.play("out")
	yield($AnimationPlayer, "animation_finished")

	emit_signal("exited")

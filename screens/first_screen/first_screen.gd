tool
extends "res://screens/screens.gd"


func transition_in(v):
	$AnimationPlayer.play("in")
	# dont wait or the widgets will show their final values
#	yield($AnimationPlayer, "animation_finished")

	$SecondBlock/Colores.tween_values(true)
	$SecondBlock/Columnas.tween_values(true)
	$SecondBlock/LowHigh.tween_values(true)
	$SecondBlock/Docenas.tween_values(true)
	$SecondBlock/ParImpar.tween_values(true)
	$History.animate_next_number(true)


func transition_out(v):
	$AnimationPlayer.play("out")
	yield($AnimationPlayer, "animation_finished")
	
	emit_signal("exited")

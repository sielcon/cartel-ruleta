tool
extends "res://screens/screens.gd"


func transition_in(v):
	$SecondBlock/Colores.tween_values(true)
	$SecondBlock/Columnas.tween_values(true)
	$SecondBlock/LowHigh.tween_values(true)
	$SecondBlock/Docenas.tween_values(true)
	$SecondBlock/ParImpar.tween_values(true)
	$History.animate_next_number(true)

	$AnimationPlayer.play("in")


func transition_out(v):
	$AnimationPlayer.play("out")
	$AnimationPlayer.connect("animation_finished", self, "emit_signal", ["exited"])

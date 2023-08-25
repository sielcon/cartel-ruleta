tool
extends Control


export (bool) var transition_in setget transition_in


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


func transition_in(v):
	$SecondBlock/Colores.tween_values(true)
	$SecondBlock/Columnas.tween_values(true)
	$SecondBlock/LowHigh.tween_values(true)
	$SecondBlock/Docenas.tween_values(true)
	$SecondBlock/ParImpar.tween_values(true)
	$History.animate_next_number(true)

	$AnimationPlayer.play("in")

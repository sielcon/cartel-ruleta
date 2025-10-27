@tool
extends Control


# warning-ignore: UNUSED_SIGNAL
signal entered
# warning-ignore: UNUSED_SIGNAL
signal exited


@export var transition_in: bool: set = _transition_in
@export var transition_out: bool: set = _transition_out


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


func _transition_in(_v):
	pass # Replace with function body.


func _transition_out(_v):
	pass # Replace with function body.

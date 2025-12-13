extends Node
class_name TweenNode

var tweens : Array[Tween]

## Called when the node enters the scene tree for the first time.
#func _ready() -> void:
	#pass # Replace with function body.
#
#
## Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass

func interpolate_method(object: Node, method: String, initial_val, final_val, duration: float, trans_type = 0, ease_type = 2, delay = 0):
	var tween = object.create_tween()
	tween.tween_method(Callable(object, method), initial_val, final_val, duration) \
		.set_trans(trans_type) \
		.set_ease(ease_type) \
		.set_delay(delay)
	tweens.push_back(tween)

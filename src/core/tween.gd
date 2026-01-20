@tool
extends Node
class_name TweenNode

var tweens : Array[Tween]

func interpolate_method(object: Node, method: String, initial_val, final_val, duration: float, trans_type = 0, ease_type = 2, delay = 0):
	var tween = object.create_tween()
	tween.tween_method(Callable(object, method), initial_val, final_val, duration) \
		.set_trans(trans_type) \
		.set_ease(ease_type) \
		.set_delay(delay)
	tweens.push_back(tween)

	tween.finished.connect(_on_tween_finished.bind(tween))


func interpolate_property(object: Node, property: String, initial_val, final_val, duration: float, trans_type = 0, ease_type = 2, delay = 0):
	var tween = create_tween()

	object.set(property, initial_val)
	tween.tween_property(object, property, final_val, duration) \
		.set_trans(trans_type) \
		.set_ease(ease_type) \
		.set_delay(delay)
	tweens.push_back(tween)

	tween.finished.connect(_on_tween_finished.bind(tween))


func _on_tween_finished(t: Tween):
	tweens.erase(t)

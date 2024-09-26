tool
extends HBoxContainer


export (PoolStringArray) var hot_numbers setget set_hot_numbers
export (PoolStringArray) var cold_numbers setget set_cold_numbers


# Called when the node enters the scene tree for the first time.
func _ready():
	if not Engine.editor_hint:
		cold_numbers = Broker.data["historicalStatistics"]["cold"].slice(0, 3)
		hot_numbers = Broker.data["historicalStatistics"]["hot"].slice(0, 3)
#		for i in range(3):
#			cold_numbers[i] = String(Broker.data["statistics"][i][0])
#			hot_numbers[i] = String(Broker.data["statistics"] \
#				[Broker.data["statistics"].size() - i - 1][0])

	set_hot_numbers(hot_numbers)
	set_cold_numbers(cold_numbers)
	$Hot/LabelFX/AnimationPlayer.play("heat_beat")
	$Cold/AnimationPlayer.play("cold_beat")
	$Hot/LabelFX.material.set_shader_param("screen_texture", $Hot/LabelFX/Viewport.get_texture())
	$Cold/LabelFX.material.set_shader_param("screen_texture", $Cold/LabelFX/Viewport.get_texture())
	$Cold/LabelFX/Glow.texture = $Cold/LabelFX/Glow/Viewport.get_texture()

	#$Hot/LabelFX/Label.connect("resized", $Hot/LabelFX/Viewport, "set_size", [$Hot/LabelFX/Label.get_rect_size()])


func set_hot_numbers(v: PoolStringArray):
	v.resize(3)
	hot_numbers = v

	if has_node("Hot"):
		var number_nodes = [$Hot/HBoxContainer/FirstNumberHot, $Hot/HBoxContainer/SecondNumberHot, $Hot/HBoxContainer/ThirdNumberHot]
		for i in range(3):
			if v[i].is_valid_integer():
				number_nodes[i].value = v[i]


func set_cold_numbers(v: PoolStringArray):
	v.resize(3)
	cold_numbers = v

	if has_node("Cold"):
		var number_nodes = [$Cold/VBoxContainer/FirstNumberCold, $Cold/VBoxContainer/SecondNumberCold, $Cold/VBoxContainer/ThirdNumberCold]
		for i in range(3):
			if v[i].is_valid_integer():
				number_nodes[i].value = v[i]

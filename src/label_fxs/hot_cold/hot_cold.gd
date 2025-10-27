@tool
extends HBoxContainer


@export var hot_numbers: PackedStringArray: set = set_hot_numbers
@export var cold_numbers: PackedStringArray: set = set_cold_numbers


# Called when the node enters the scene tree for the first time.
func _ready():
	if not Engine.is_editor_hint():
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
	$Hot/LabelFX.material.set_shader_parameter("screen_texture", $Hot/LabelFX/SubViewport.get_texture())
	$Cold/LabelFX.material.set_shader_parameter("screen_texture", $Cold/LabelFX/SubViewport.get_texture())
	$Cold/LabelFX/Glow.texture = $Cold/LabelFX/Glow/SubViewport.get_texture()

	#$Hot/LabelFX/Label.connect("resized", $Hot/LabelFX/Viewport, "set_size", [$Hot/LabelFX/Label.get_rect_size()])


func set_hot_numbers(v: PackedStringArray):
	v.resize(3)
	hot_numbers = v

	if has_node("Hot"):
		var number_nodes = [$Hot/HBoxContainer/FirstNumberHot, $Hot/HBoxContainer/SecondNumberHot, $Hot/HBoxContainer/ThirdNumberHot]
		for i in range(3):
			if v[i].is_valid_int():
				number_nodes[i].value = v[i]


func set_cold_numbers(v: PackedStringArray):
	v.resize(3)
	cold_numbers = v

	if has_node("Cold"):
		var number_nodes = [$Cold/VBoxContainer/FirstNumberCold, $Cold/VBoxContainer/SecondNumberCold, $Cold/VBoxContainer/ThirdNumberCold]
		for i in range(3):
			if v[i].is_valid_int():
				number_nodes[i].value = v[i]

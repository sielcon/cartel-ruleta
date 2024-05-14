tool
extends "res://src/fsm/state.gd"


func _ready():
	Broker.connect("data_updated", self, "_on_broker_data_updated")

	if not Engine.editor_hint:

		if not Config.logos["header_big"].empty():
			var image = Image.new()
			image.load(Config.logos["header_big"])

			var logo = ImageTexture.new()
			logo.create_from_image(image)
			$Header/HBoxContainer/Logo.texture = logo


func _transition_in(_v):
	$AnimationPlayer.play("in")
	Config.show_compiled_videos = false

	emit_signal("entered")


func _transition_out(_v):
	$AnimationPlayer.play("out")
	yield($AnimationPlayer, "animation_finished")

	emit_signal("exited")

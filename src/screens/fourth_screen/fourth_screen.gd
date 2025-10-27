@tool
extends "res://src/fsm/state.gd"


func _ready():
	if not Engine.is_editor_hint():

		if not Config.logos["header_big"].is_empty():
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
	await $AnimationPlayer.animation_finished

	emit_signal("exited")

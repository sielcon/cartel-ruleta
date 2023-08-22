tool
extends MarginContainer


enum ChipColor {
	am,
	cy,
	cy,
	na,
	raz,
	rgr,
	ro,
	rve,
}
export(ChipColor) var chip_color setget set_chip_color

var chip_textures = [
	preload("res://assets/sprites/texture_number/chips/denom_mon_am.png"),
	preload("res://assets/sprites/texture_number/chips/denom_mon_cy.png"),
	preload("res://assets/sprites/texture_number/chips/denom_mon_cy.png"),
	preload("res://assets/sprites/texture_number/chips/denom_mon_na.png"),
	preload("res://assets/sprites/texture_number/chips/denom_mon_raz.png"),
	preload("res://assets/sprites/texture_number/chips/denom_mon_rgr.png"),
	preload("res://assets/sprites/texture_number/chips/denom_mon_ro.png"),
	preload("res://assets/sprites/texture_number/chips/denom_mon_rve.png"),
]


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func set_chip_color(v):
	chip_color = v

	$HBoxContainer/Chip.texture = chip_textures[v]

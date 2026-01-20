@tool
extends Control


enum BoardType {
	AMERICANO_00,
	FRANCES_00,
	FRANCES_0,
}

@export var board_type : BoardType: set = set_board_type
@export var winner : String: set = set_winner
@export var board_textures : Array[Texture2D] : set = set_board_textures


var numbers := [
	# AMERICANO_00
	["0","28","9","26","30","11","7","20","32","17","5","22","34","15","3","24","36","13","1","37","27","10","25","29","12","8","19","31","18","6","21","33","16","4","23","35","14","2"],

	# FRANCES_00
	["0","32","15","19","4","21","2","25","17","34","6","27","13","36","11","30","8","23","10","37","5","24","16","33","1","20","14","31","9","22","18","29","7","28","12","35","3","26"],

	# FRANCES_0
	["0","32","15","19","4","21","2","25","17","34","6","27","13","36","11","30","8","23","10","5","24","16","33","1","20","14","31","9","22","18","29","7","28","12","35","3","26"],
]

var black_numbers = [2,4,6,8,10,11,13,15,17,20,22,24,26,28,29,31,33,35]


# Called when the node enters the scene tree for the first time.
func _ready():
	if not Engine.is_editor_hint():
		set_board_type(Broker.data["roulette_type"])
		set_winner(str(int(Broker.data["last_numbers"][0])))


func set_board_type(v):
	board_type = v
	$Numbers/TextureRect.set_texture(board_textures[v])
	update_winner()


func set_winner(v):
	winner = v
	if not has_node("Numbers"):
		return
	update_winner()


func set_board_textures(v):
	v.resize(3)
	board_textures = v


func update_winner():
	if numbers[board_type].has(winner):
		var w = int(winner)
		var number_position = numbers[board_type].find(winner)
		var number_space = 360.0 / numbers[board_type].size()
		$Numbers/TextureRect.set_rotation(-deg_to_rad(number_position * number_space))
		if winner in ["0", "37"]:
			$Information/Color.text = tr("number_zero") if winner == "0" else tr("number_double_zero")
			$Information/Color.visible = false
			$Information/OddEven.visible = false
		else:
			$Information/Color.text = tr("number_black") if w in black_numbers else tr("number_red")
			$Information/OddEven.text = tr("number_even") if w % 2 == 0 else tr("number_odd")
			$Information/Color.visible = true
			$Information/OddEven.visible = true

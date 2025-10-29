@tool
extends Node


var ENV_FILE = OS.get_executable_path().get_base_dir().path_join(".env")
var CACHE_FILE = "user://.cache"

var APP_ID : String
var APP_CLIENT_ID : String
var HEALTH_TIMEOUT : float
var PROTOCOL : String
var HOST : String
var PORT : int
var USERNAME : String
var PASSWORD : String
var SCREEN_TIMEOUT : float


# DEBERIA SACAR ESTOS EN EL FUTURO
var CHIP_VALUES = []
var CHIP_VALUES_2 = []
var MIN_BET_VALUES = []
var MAX_BET_VALUES = []
var paytable_index = -1: set = set_paytable_index
var paytable_index_2 = 0: set = set_paytable_index_2

var CURRENCIES = []


var logos = {
	"header_big"	: "",
	"header_small"	: "",
	"screen"		: "",
}
var videos = {
	"screen2" : [],
	"screen3" : [],
}
var number_of_videos = {
	2: 2,
	3: 1,
}
var show_compiled_videos = true


# Called when the node enters the scene tree for the first time.
func _ready():

	load_cache()

	var config := ConfigFile.new()
	if not FileAccess.file_exists(ENV_FILE):
		var file = FileAccess.open(ENV_FILE, FileAccess.WRITE)
		if FileAccess.get_open_error() != OK:
			printerr("Unable to create super.env file.")
#			return

		file.close()

	if config.load(ENV_FILE) != OK:
		printerr("Config file not setup correctly. Check super.env.example file")
		return

	PROTOCOL = config.get_value("connection", "PROTOCOL", "tcp").to_lower()
	HOST = config.get_value("connection", "HOST", "localhost")
	PORT = config.get_value("connection", "PORT", 9000)
	USERNAME = config.get_value("connection", "USERNAME", "")
	PASSWORD = config.get_value("connection", "PASSWORD", "")
	APP_ID = config.get_value("app", "ID", "")
	APP_CLIENT_ID = config.get_value("app", "CLIENT_ID", OS.get_unique_id())
	HEALTH_TIMEOUT = config.get_value("app", "HEALTH_TIMEOUT", 5.0)
	SCREEN_TIMEOUT = config.get_value("app", "SCREEN_TIMEOUT", 5.0)

	if config.has_section("videos"):
		videos["screen2"] = config.get_value("videos", "16_9", [])
		videos["screen3"] = config.get_value("videos", "1_1", [])

	if config.has_section("logos"):
		logos["header_big"] 	= config.get_value("logos", "header_big", "")
		logos["header_small"]	= config.get_value("logos", "header_small", "")
		logos["screen"] 		= config.get_value("logos", "screen", "")


	if config.has_section("paytable"):
		CHIP_VALUES = config.get_value("paytable", "chip_values_0", [])
		CHIP_VALUES_2 = config.get_value("paytable", "chip_values_1", [])
		MIN_BET_VALUES = config.get_value("paytable", "min_bet_values", [])
		MAX_BET_VALUES = config.get_value("paytable", "max_bet_values", [])
		CURRENCIES = config.get_value("paytable", "currencies", [])


func get_video_for(screen_id: int) -> PackedStringArray:
	var k = "screen%d" % screen_id
	var v := PackedStringArray()
	if not show_compiled_videos and not videos[k].is_empty():
		var possible_videos := PackedStringArray(videos[k])
		var dir = OS.get_executable_path().get_base_dir()
		for _i in range(number_of_videos[screen_id]):
			var idx = randi() % possible_videos.size()
			v.push_back(dir.plus_file(possible_videos[idx]))
			possible_videos.remove_at(idx)
	else:
		match screen_id:
			2:
				v = ["res://videos/video1.ogv", "res://videos/video2.ogv"]
			3:
				v = ["res://videos/video3.ogv"]
	return v


func format_price(value: int) -> String:
	var formatted_string: String
	var fvalue = float(value)
	var suffix = ""

	if value >= pow(10, 6):
		fvalue = value / pow(10, 6)
		suffix = " MM"
	elif value >= pow(10, 3):
		fvalue = value / pow(10, 3)
		suffix = " M"

	if fvalue > 10:
		formatted_string = "$%d" % fvalue
	else:
		# if less than 10, leave a decimal number
		var formatted_value = "$%.1f" % fvalue

		# remove decimal value if its x.0
		formatted_string = "%s" % formatted_value.trim_suffix(".0")
	formatted_string += suffix

	return formatted_string


func load_cache():
	if FileAccess.file_exists(CACHE_FILE):
		var file := FileAccess.open(CACHE_FILE, FileAccess.READ)
		if FileAccess.get_open_error() == OK:
			paytable_index = file.get_var(0)
			paytable_index_2 = file.get_var(0)
			file.close()

func save_cache():
	if FileAccess.file_exists(CACHE_FILE):
		var file := FileAccess.open(CACHE_FILE, FileAccess.WRITE)
		if FileAccess.get_open_error() == OK:
			file.store_var(paytable_index)
			file.store_var(paytable_index_2)
			file.close()

func set_paytable_index(v):
	paytable_index = v
	save_cache()

func set_paytable_index_2(v):
	paytable_index_2 = v
	save_cache()

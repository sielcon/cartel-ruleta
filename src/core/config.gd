extends Node


var ENV_FILE = OS.get_executable_path().get_base_dir().plus_file(".env")

var APP_ID
var APP_CLIENT_ID
var HEALTH_TIMEOUT
var PROTOCOL
var HOST
var PORT
var USERNAME
var PASSWORD
var SCREEN_TIMEOUT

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
	var config := ConfigFile.new()
	var file := File.new()
	if not file.file_exists(ENV_FILE):
		if file.open(ENV_FILE, File.WRITE) != OK:
			printerr("Unable to create .env file.")
			return

		file.close()

	if config.load(ENV_FILE) != OK:
		printerr("Config file not setup correctly. Check .env.example file")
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
		logos["header_big"]		= config.get_value("logos", "header_big", "")
		logos["header_small"]	= config.get_value("logos", "header_small", "")
		logos["screen"]			= config.get_value("logos", "screen", "")


func get_video_for(screen_id: int) -> PoolStringArray:
	var k = "screen%d" % screen_id
	var v := PoolStringArray()
	if not show_compiled_videos and not videos[k].empty():
		var possible_videos := PoolStringArray(videos[k])
		var dir = OS.get_executable_path().get_base_dir()
		for i in range(number_of_videos[screen_id]):
			var idx = randi() % possible_videos.size()
			v.push_back(dir.plus_file(possible_videos[idx]))
			possible_videos.remove(idx)
	else:
		match screen_id:
			2:
				v = ["res://videos/video1.ogv", "res://videos/video2.ogv"]
			3:
				v = ["res://videos/video3.ogv"]
	return v

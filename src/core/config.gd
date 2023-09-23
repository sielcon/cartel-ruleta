extends Node


#const ENV_FILE = "res://.env"
var ENV_FILE = OS.get_executable_path().get_base_dir().plus_file(".env")

var APP_ID
var HEALTH_TIMEOUT
var HOST
var PORT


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
		printerr("Unable to load .env file.")
		return

	if config.has_section("connection"):
		var section_keys = config.get_section_keys("connection")
		if not section_keys.has("HOST") or not section_keys.has("PORT"):
			printerr("Config file not setup correctly. Check .env.example file")
			return

	APP_ID = config.get_value("app", "ID", "")
	HEALTH_TIMEOUT = config.get_value("app", "HEALTH_TIMEOUT", 5.0)
	HOST = config.get_value("connection", "HOST")
	PORT = config.get_value("connection", "PORT")

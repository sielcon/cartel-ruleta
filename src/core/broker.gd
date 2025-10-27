extends "res://addons/GDPaho/PahoClient.gd"


signal data_updated

const MQTT_QOS = 0

@onready var MQTT_TOPIC = "sts/%s/s/%s/#" % [Config.APP_ID, Config.APP_CLIENT_ID]
var _mqtt_data:= []
var data: Dictionary


# Called when the node enters the scene tree for the first time.
func _ready():
	printt("Device id", Config.APP_CLIENT_ID)

	if Config.HOST != null and Config.PORT != null:
		# warning-ignore: RETURN_VALUE_DISCARDED
		connect("connected", Callable(self, "_on_PahoClient_connected"))
		# warning-ignore: RETURN_VALUE_DISCARDED
		connect("received", Callable(self, "_on_PahoClient_received"))

		broker_protocol = Config.PROTOCOL
		broker_address = Config.HOST
		broker_port = Config.PORT
		username = Config.USERNAME
		password = Config.PASSWORD

		initialize()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if not _mqtt_data.is_empty():
		for d in _mqtt_data:
			data.merge(_process_data(d.values()[0]), true)
		_mqtt_data.clear()
		emit_signal("data_updated")


func _process_data(raw_data: Dictionary):
	if raw_data.has("statistics"):
		var statistics := []
		var statistics_size = raw_data["statistics"].size()
		for i in range(statistics_size):
			statistics.push_back([i, raw_data["statistics"][i]])

		statistics.sort_custom(Callable(self, "sort_array_by_value"))
		raw_data["statistics"] = statistics

	return raw_data


func _on_PahoClient_received(topic, payload):
	if payload.is_empty():
		return

	var test_json_conv = JSON.new()
	test_json_conv.parse(payload)
	var json = test_json_conv.get_data()
	if json.error == OK:
		_mqtt_data.push_back({topic: json.result})


func _on_PahoClient_connected(_reason_code):
	print("Connected to the broker!")
	# warning-ignore: RETURN_VALUE_DISCARDED
	subscribe(MQTT_TOPIC, MQTT_QOS)

	var healthcheck = Timer.new()
	add_child(healthcheck)
	healthcheck.connect("timeout", Callable(self, "_healthcheck_timeout"))
	healthcheck.wait_time = Config.HEALTH_TIMEOUT
	healthcheck.one_shot = false
	healthcheck.start()
	_healthcheck_timeout()

func _healthcheck_timeout():
	# warning-ignore: RETURN_VALUE_DISCARDED
	publish("sts/%s/c/%s/alive" % [Config.APP_ID, Config.APP_CLIENT_ID], \
		JSON.stringify({
			"status": "OK",
			"ts": OS.get_system_time_msecs(),
		}))


func sort_array_by_value(a, b):
	return a[1] < b[1]


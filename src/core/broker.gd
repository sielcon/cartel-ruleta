extends "res://addons/GDPaho/PahoClient.gd"


signal data_updated

const MQTT_QOS = 0
onready var MQTT_TOPIC = "%s/s/%s/#" % [Config.APP_ID, OS.get_unique_id()]

var _mqtt_data:= []
var data: Dictionary


# Called when the node enters the scene tree for the first time.
func _ready():
	printt("Device id", OS.get_unique_id())
	connect("connected", self, "_on_PahoClient_connected")
	connect("received", self, "_on_PahoClient_received")

	broker_address = Config.HOST
	broker_port = Config.PORT
	initialize()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if not _mqtt_data.empty():
		for d in _mqtt_data:
			data.merge(d.values()[0], true)
		_mqtt_data.clear()
		emit_signal("data_updated")


func _on_PahoClient_received(topic, payload):
	var json = JSON.parse(payload)
	if json.error == OK:
		_mqtt_data.push_back({topic: json.result})


func _on_PahoClient_connected(_reason_code):
	subscribe(MQTT_TOPIC, MQTT_QOS)

	var healthcheck = Timer.new()
	add_child(healthcheck)
	healthcheck.connect("timeout", self, "_healthcheck_timeout")
	healthcheck.wait_time = Config.HEALTH_TIMEOUT
	healthcheck.one_shot = false
	healthcheck.start()
	_healthcheck_timeout()

func _healthcheck_timeout():
	publish("%s/c/alive/%s" % [Config.APP_ID, OS.get_unique_id()], \
		JSON.print({
			"status": "OK",
			"ts": OS.get_system_time_msecs(),
		}))

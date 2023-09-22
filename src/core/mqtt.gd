extends "res://addons/GDPaho/PahoClient.gd"


# MQTT
const MQTT_TOPIC = "cartelrul/1"
const MQTT_QOS = 0
var mqtt_data: Array = []

onready var _parent = get_parent()

# Called when the node enters the scene tree for the first time.
func _ready():
	initialize()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if not mqtt_data.empty():
		for d in mqtt_data:
			_parent.skin = d.skin
			_parent.switch_state(d.screen)
		mqtt_data.clear()


func _on_PahoClient_received(_topic, payload):
	var json = JSON.parse(payload)
	if json.error == OK:
		mqtt_data.push_back(json.result)


func _on_PahoClient_connected(_reason_code):
	subscribe(MQTT_TOPIC, MQTT_QOS)

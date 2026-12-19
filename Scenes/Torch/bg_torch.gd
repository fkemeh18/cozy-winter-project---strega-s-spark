extends Area2D

@onready var light = %PointLight2D

func _ready() -> void:
	light.enabled = false

func _physics_process(delta):
	_light_up()

func _light_up():
	if has_overlapping_bodies():
		light.enabled = true
		print("present!")

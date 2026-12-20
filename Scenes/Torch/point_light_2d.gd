class_name LightFX
extends PointLight2D

var flicker_speed : float = 1.5
var max : float = 1.1
var min : float = 0.5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	energy = 0
	var tween = create_tween().set_loops()
	tween.tween_property(self, "energy", max, flicker_speed)
	tween.tween_property(self, "energy", min, flicker_speed)

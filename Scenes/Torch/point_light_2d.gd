class_name LightFX
extends PointLight2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	energy = 0
	var tween = create_tween().set_loops()
	tween.tween_property(self, "energy", 1.1, 1.5)
	tween.tween_property(self, "energy", 0, 1.5)

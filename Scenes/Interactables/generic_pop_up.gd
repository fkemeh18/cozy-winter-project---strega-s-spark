extends Control

@onready var label: Label = $Label
signal closed

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	label.visible_ratio = 0
	var tween = create_tween()
	tween.tween_property(label, "visible_ratio", 1, 1)

func _on_close_pressed() -> void:
	closed.emit()
	queue_free()

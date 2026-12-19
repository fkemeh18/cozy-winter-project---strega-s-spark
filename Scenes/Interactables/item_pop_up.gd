extends Control

@onready var label: Label = $CanvasLayer/Label
signal closed
signal collect

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	label.visible_ratio = 0
	var tween = create_tween()
	tween.tween_property(label, "visible_ratio", 1, 1)

func _on_collect_button_pressed() -> void:
	collect.emit()
	queue_free()

func _on_close_pressed() -> void:
	closed.emit()
	queue_free()

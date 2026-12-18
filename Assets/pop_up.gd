extends Control

@onready var label: Label = $Label
signal closed
signal collect

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	label.visible_ratio = 0
	var tween = create_tween()
	tween.tween_property(label, "visible_ratio", 1, 1)
	Globals.player_can_move = false

func _on_collect_button_pressed() -> void:
	collect.emit()
	Globals.player_can_move = true
	queue_free()

func _on_close_pressed() -> void:
	closed.emit()
	Globals.player_can_move = true
	queue_free()

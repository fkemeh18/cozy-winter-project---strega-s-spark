extends Control

signal closed
@onready var label: Label = $CanvasLayer/Label
@onready var texture_rect: TextureRect = $CanvasLayer/TextureRect
@onready var close: Button = $CanvasLayer/Close

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	label.visible_ratio = 0
	var tween = create_tween()
	tween.tween_property(label, "visible_ratio", 1, 0.7)
	close.icon = texture_rect.texture
			
func _on_close_pressed() -> void:
	closed.emit()
	queue_free()

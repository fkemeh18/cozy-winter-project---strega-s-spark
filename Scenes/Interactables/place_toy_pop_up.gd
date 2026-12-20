extends Control

signal closed
@onready var label: Label = $CanvasLayer/Label
@onready var texture_rect: TextureRect = $CanvasLayer/TextureRect
var toy : Globals.TOYS
@onready var close: Button = $CanvasLayer/Close

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	label.visible_ratio = 0
	var tween = create_tween()
	tween.tween_property(label, "visible_ratio", 1, 0.7)
	
	match toy:
		Globals.TOYS.WATER_TOY:
			texture_rect.texture = preload("res://Assets/Textures/crafting items/Water-Toy-Sprite.png")
		Globals.TOYS.SOFT_TOY:
			texture_rect.texture = preload("res://Assets/Textures/crafting items/Soft-Toy-Sprite.png")
		Globals.TOYS.LIGHT_TOY:
			texture_rect.texture = preload("res://Assets/Textures/crafting items/Light-Toy-Sprite.png")
	close.icon = texture_rect.texture
			
func _on_close_pressed() -> void:
	closed.emit()
	queue_free()

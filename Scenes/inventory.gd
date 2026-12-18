extends Control
class_name Inventory 

signal inv_closed

enum ITEMS {
	FLOWER,
	BUTTON,
	RIBBON,
	BALL
}

@onready var items: GridContainer = $Items
var player_items : Array = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for item in player_items:
		add_item(item)

func add_item(item_name) -> void:
	var inv_item_inst = TextureRect.new()
	var texture = preload("res://Assets/Textures/icon.svg")
	
	match item_name:
		ITEMS.FLOWER:
			texture = preload("res://Assets/Textures/icon.svg") # TODO change to flower, etc
		ITEMS.RIBBON:
			texture = preload("res://Assets/Textures/icon.svg")
	
	inv_item_inst.texture = texture
	items.add_child(inv_item_inst)

func _on_close_button_pressed() -> void:
	inv_closed.emit()
	queue_free()

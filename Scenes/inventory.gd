extends Control
class_name Inventory 

signal inv_closed

@onready var items: GridContainer = $CanvasLayer/Items
var player_items : Array[Globals.ITEMS] = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for item in player_items:
		add_item(item)

func add_item(item_name) -> void:
	var inv_item_inst = TextureRect.new()
	var texture = preload("res://Assets/Textures/icon.svg")
	
	match item_name:
		Globals.ITEMS.ALGAE:
			texture = preload("res://Assets/Textures/crafting items/Algae-Item.png")
		Globals.ITEMS.COTTON:
			texture = preload("res://Assets/Textures/crafting items/Cotton-Item.png")
		Globals.ITEMS.GEM:
			texture = preload("res://Assets/Textures/crafting items/Gem-Item.png")
		Globals.ITEMS.SAP:
			texture = preload("res://Assets/Textures/crafting items/Sap-Item.png")
		Globals.ITEMS.VINE:
			texture = preload("res://Assets/Textures/crafting items/Vine-Item.png")
		Globals.ITEMS.WOOD:
			texture = preload("res://Assets/Textures/crafting items/Wood-Item.png")
	
	inv_item_inst.texture = texture
	items.add_child(inv_item_inst)

func _on_close_button_pressed() -> void:
	inv_closed.emit()
	queue_free()

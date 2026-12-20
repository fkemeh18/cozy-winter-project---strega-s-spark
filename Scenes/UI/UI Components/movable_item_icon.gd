extends Node2D

signal placed
var mouse_is_in : bool = false
var is_dragging : bool = false
@onready var area_2d: Area2D = $Area2D
var anchor : Vector2 
var item_type : Globals.ITEMS
@onready var sprite_2d: Sprite2D = $Sprite2D
var was_placed = false

func _ready() -> void:
	anchor = global_position
	match item_type:
		Globals.ITEMS.ALGAE:
			sprite_2d.texture = preload("res://Assets/Textures/crafting items/Algae-Item.png")
		Globals.ITEMS.COTTON:
			sprite_2d.texture = preload("res://Assets/Textures/crafting items/Cotton-Item.png")
		Globals.ITEMS.GEM:
			sprite_2d.texture = preload("res://Assets/Textures/crafting items/Gem-Item.png")
		Globals.ITEMS.SAP:
			sprite_2d.texture = preload("res://Assets/Textures/crafting items/Sap-Item.png")
		Globals.ITEMS.VINE:
			sprite_2d.texture = preload("res://Assets/Textures/crafting items/Vine-Item.png")
		Globals.ITEMS.WOOD:
			sprite_2d.texture = preload("res://Assets/Textures/crafting items/Wood-Item.png")
		_:
			sprite_2d.texture = preload("res://Assets/Textures/crafting items/Wood-Item.png")
			
# Called when the node enters the scene tree for the first time.
func _process(delta) -> void:
	if is_dragging && !was_placed:
		global_position = get_viewport().get_mouse_position()

func _on_area_2d_mouse_entered() -> void:
	mouse_is_in = true

func _on_area_2d_mouse_exited() -> void:
	mouse_is_in = false
func _input(event: InputEvent) -> void:
	if event.is_action("left_click") and mouse_is_in:
		is_dragging = true
	
	if event.is_action_released("left_click"):
		is_dragging = false
		if area_2d.get_overlapping_areas().size() == 1:
			global_position = area_2d.get_overlapping_areas().get(0).global_position
			placed.emit(item_type)
			was_placed = true
		else:
			global_position = anchor

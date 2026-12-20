extends Node2D

signal remove_player_item
@onready var craft_slot_1: Area2D = $CanvasLayer/CraftSlot1
@onready var craft_slot_2: Area2D = $CanvasLayer/CraftSlot2
@onready var recipe: Sprite2D = $CanvasLayer/Recipe
@onready var success: Sprite2D = $CanvasLayer/Success
@onready var movable_items: Node2D = $CanvasLayer/MovableItems
@onready var anchors: Node2D = $CanvasLayer/Anchors
@onready var chimes: AudioStreamPlayer = $Chimes
@onready var achieve_craft: AudioStreamPlayer = $AchieveCraft
@onready var nope: AudioStreamPlayer = $Nope

var player_items : Array[Globals.ITEMS]
var MOVABLE_ITEM_ICON : PackedScene = preload("res://Scenes/UI/UI Components/movable_item_icon.tscn")
var recipe_images : Array[Texture] = [preload("res://Assets/Textures/crafting/Recipe_duckie.PNG"), preload("res://Assets/Textures/crafting/Horsey.recipe.PNG"), preload("res://Assets/Textures/crafting/Lamp.recipe.PNG")]
var recipe_idx : int = 0

func _ready() -> void:
	var count = 0
	for item in player_items:
		var instance = MOVABLE_ITEM_ICON.instantiate()
		instance.global_position = anchors.get_child(count).global_position
		instance.item_type = item
		instance.connect("placed", update_placed_items)
		movable_items.add_child(instance)
		count += 1

func _on_next_recipe_pressed() -> void:
	recipe_idx += 1
	if recipe_idx == 3:
		recipe_idx = 0
	recipe_idx = clamp(recipe_idx, 0, 2)
	recipe.texture = recipe_images[recipe_idx]

func _on_previous_recipe_pressed() -> void:
	recipe_idx -= 1
	if recipe_idx == -1:
		recipe_idx = 2
	recipe_idx = clamp(recipe_idx, 0, 2)
	recipe.texture = recipe_images[recipe_idx]

func _on_reset_pressed() -> void:
	for child in movable_items.get_children():
		movable_items.remove_child(child)
	_ready()
	placed = []
	
var recipes : Dictionary[String, Array] = {
	"duckie": [Globals.ITEMS.ALGAE, Globals.ITEMS.SAP], 
	"light": [Globals.ITEMS.GEM, Globals.ITEMS.VINE], 
	"soft": [Globals.ITEMS.COTTON, Globals.ITEMS.WOOD]
	} 
	
signal give_toy
var successful_images : Array[Texture] = [preload("res://Assets/Textures/crafting/Success.horsey.PNG"),preload("res://Assets/Textures/crafting/Successful.Lamp.PNG"),preload("res://Assets/Textures/crafting/Successful.duckie.PNG")]

func _on_craft_pressed() -> void:
	placed.sort()
	
	if placed.size() == 2:
		if placed == recipes["duckie"]:
			success.texture =  successful_images[2]
			give_toy.emit(Globals.TOYS.WATER_TOY)
			success.visible = true
		elif placed == recipes["soft"]:
			success.texture =  successful_images[0]
			give_toy.emit(Globals.TOYS.SOFT_TOY)
			success.visible = true
		elif placed == recipes["light"]:
			success.texture =  successful_images[1]
			give_toy.emit(Globals.TOYS.LIGHT_TOY)
			success.visible = true
	
	if success.visible == true:
		for i in 2:
			var item_idx = player_items.find(placed[i])
			player_items.remove_at(item_idx) #this access the actual player.items in memory???????
			remove_player_item.emit(item_idx)
		_on_reset_pressed()
		achieve_craft.play()
	else:
		nope.play()
		_on_reset_pressed()
		
var placed : Array[Globals.ITEMS]
func update_placed_items(item_type):
	if item_type not in placed:
		placed.push_back(item_type)

func _on_close_pressed() -> void:
	queue_free()

func _on_grab_pressed() -> void:
	success.visible = false

class_name Workbench
extends Control

@export_category("Crafting Recipes")
@export var recipes:Array[Recipe]
@export_category("Nodes")
@export var combine_btn:BaseButton

var current_items:Dictionary[Item.ITEMS,int]
var current_products:Dictionary[Product,int]

func _ready() -> void:
	combine_btn.pressed.connect(combine)

func add(item:Variant,count:int) -> void:
	if item is Item.ITEMS: current_items[item] = count + current_items[item] if current_items.has(item) else count
	if item is Product: current_products[item] = count + current_products[item] if current_products.has(item) else count

func remove(item:Variant,count:int) -> void:
	if item is Item.ITEMS and current_items.has(item):
		if current_items[item] - count <= 0: current_items.erase(item); return
		current_items[item] = current_items[item] - count
	if item is Product and current_products.has(item):
		if current_products[item] - count <= 0: current_products.erase(item); return
		current_products[item] = current_products[item] - count

func combine() -> void:
	get_recipe_if_any()

func get_recipe_if_any() -> Recipe:
	for recipe in recipes:
		if recipe.check_ingredients_equality(current_items,current_products): return recipe
	return null

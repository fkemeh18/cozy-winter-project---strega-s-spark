class_name Workbench
extends Control

@export_category("Crafting Recipes")
@export var recipes:Array[Recipe]
@export_category("Nodes - Recipe")
@export var product_icon:TextureRect
@export var product_title:Label
@export var ingredients:RecipeIngredients
@export_category("Nodes - Item Bars")
@export var inv:WorkbenchInventoryBar
@export var workbench_items:WorkbenchItems

var current_recipe:int = 0
var current_items:Dictionary[Globals.ITEMS,int]

var player_inventory:Array[Globals.ITEMS]

func _unhandled_input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("Previous Recipe"): previous_recipe()
	if Input.is_action_just_pressed("Next Recipe"): next_recipe()

func add(item:Variant,count:int) -> void:
	if item is Globals.ITEMS: current_items[item] = count + current_items[item] if current_items.has(item) else count

func remove(item:Variant,count:int) -> void:
	if item is Globals.ITEMS and current_items.has(item):
		if current_items[item] - count <= 0: current_items.erase(item); return
		current_items[item] = current_items[item] - count

#func get_recipe_if_any() -> Recipe:
#	for recipe in recipes:
#		if recipe.check_ingredients_equality(current_items): return recipe
#	return null

func update_recipe() -> void:
	show_recipe(recipes[current_recipe])

func show_recipe(recipe:Recipe) -> void:
	product_icon.texture = recipe.final_product.texture
	product_title.text = recipe.final_product.title
	ingredients.set_ingredients_to(recipe.item_ingredients)

func previous_recipe() -> void:
	current_recipe += -1 if current_recipe > 0 else recipes.size()-1
	update_recipe()

func next_recipe() -> void:
	current_recipe = (current_recipe + 1) % recipes.size()
	update_recipe()

func reset() -> void:
	workbench_items.reset()

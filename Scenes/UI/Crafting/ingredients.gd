class_name RecipeIngredients
extends Control

@export_category("Nodes")
@export var template_ingredient:RecipeIngredient

func set_ingredients_to(items:Dictionary[Globals.ITEMS,int]) -> void:
	for child in get_children():
		if child != template_ingredient: child.queue_free()
	template_ingredient.hide()
	for item in items:
		var new = template_ingredient.duplicate()
		add_child(new)
		new.set_to(item,items[item])
		new.show()

class_name Recipe
extends Resource

@export var item_ingredients:Dictionary[Globals.ITEMS,int]
@export var final_product:Toy

func check_ingredients_equality(other_item_ingredients:Dictionary[Globals.ITEMS,int]) -> bool:
	for item in other_item_ingredients:
		if not item_ingredients.has(item) or item_ingredients[item] != other_item_ingredients[item]:
			return false
	return true

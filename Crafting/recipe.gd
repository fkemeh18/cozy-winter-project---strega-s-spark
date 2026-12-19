class_name Recipe
extends Resource

@export var item_ingredients:Dictionary[Item.ITEMS,int]
@export var product_ingredients:Dictionary[Product,int]
@export var final_product:Product

func check_ingredients_equality(other_item_ingredients:Dictionary[Item.ITEMS,int],other_product_ingredients:Dictionary[Product,int]) -> bool:
	for item in other_item_ingredients:
		if not item_ingredients.has(item) or item_ingredients[item] != other_item_ingredients[item]:
			return false
	for product in other_product_ingredients:
		if not product_ingredients.has(product) or product_ingredients[product] != other_product_ingredients[product]:
			return false
	return true

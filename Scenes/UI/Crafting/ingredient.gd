class_name RecipeIngredient
extends Control

@export_category("Nodes")
@export var count_lbl:Label
@export var texture:TextureRect

func set_to(item:Globals.ITEMS,count:int) -> void:
	texture.texture = Item.get_icon(item)
	count_lbl.text = str(count) + "x"

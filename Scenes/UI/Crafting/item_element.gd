class_name WorkbenchItem
extends Control

@export_category("Nodes")
@export var item_btn:TextureButton

var item
var item_index:int

func _ready() -> void:
	item_btn.pressed.connect(hide_item)

func update_to(i:Globals.ITEMS, index:int) -> void:
	item_btn.texture_normal = Item.get_icon(i)
	item = i
	item_index = index

func hide_item() -> void:
	item_btn.hide()

func show_item() -> void:
	item_btn.show()

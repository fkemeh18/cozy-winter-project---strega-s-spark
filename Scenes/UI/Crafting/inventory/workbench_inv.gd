class_name WorkbenchInventoryBar
extends Control

@export_category("Nodes")
@export var items_nodes:Array[WorkbenchItem]

func update_to_items(items:Array[Globals.ITEMS]) -> void:
	var index = 0
	for node in items_nodes:
		if index >= items.size():
			node.hide_item()
			continue
		node.update_to(items[index])
		index += 1

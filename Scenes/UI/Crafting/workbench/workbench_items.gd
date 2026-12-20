class_name WorkbenchItems
extends Control

@export_category("Nodes")
@export var items_nodes:Array[WorkbenchItem]

func _ready() -> void:
	reset()

func reset() -> void:
	for node in items_nodes:
		node.hide_item()

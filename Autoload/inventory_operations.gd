extends Node

var curr_selected_slots = 0
var max_selectable_slots = 1
var inventory_items : Array[Variant]

func are_selectable_slots_available() -> bool:
	return curr_selected_slots < max_selectable_slots

func add_inventory_item(item):
	inventory_items.append(item)

func update_inventory_slot_icons(slots: Array[InventorySlot]):
	var current_item_index = 0
	var max_item_index = inventory_items.size() - 1
	
	print(inventory_items.size())
	
	for slot in slots:
		if slot is InventorySlot && current_item_index <= max_item_index:
			slot.item_texture = inventory_items[current_item_index] as TextureRect
			current_item_index += 1
			print("an item is here")

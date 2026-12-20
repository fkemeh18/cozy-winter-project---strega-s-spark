extends Node

var curr_selected_slots = 0
var max_selectable_slots = 1
var inventory_items : Array[Variant]

func are_selectable_slots_available() -> bool:
	return curr_selected_slots < max_selectable_slots

func add_inventory_item(item):
	inventory_items.append(item)

func update_inventory_slot_icons(slots: Array[InventorySlot]):
	clear_inventory_slots(slots)
	var current_item_index = 0
	var max_item_index = inventory_items.size() - 1
	
	print(inventory_items.size())
	
	for slot in slots:
		if slot is InventorySlot && current_item_index <= max_item_index:
			slot.item_texture = inventory_items[current_item_index] as TextureRect
			current_item_index += 1
			print("an item is here")

func discard_inventory_slot(slots: Array[InventorySlot], index: int):
	inventory_items.remove_at(index)
	slots[index].item_texture = null
	
	update_inventory_slot_icons(slots)

func clear_inventory_slots(slots: Array[InventorySlot]):
	for slot in slots:
		slot.item_texture = null

class_name InventorySlot
extends PanelContainer

@export var item_texture: TextureRect
var is_selected = false

func _unhandled_input(event):
	var mouse_pos = get_global_mouse_position()
	if Input.is_action_just_pressed("left_click") && _is_mouse_over_slot(mouse_pos):
		_handle_slot_pressed()
	
func _handle_slot_pressed():
	if !is_selected && InventoryOperations.are_selectable_slots_available():
		InventoryOperations.curr_selected_slots += 1
		is_selected = true
		theme_type_variation = &"PanelContainerAlt"
	elif is_selected:
		InventoryOperations.curr_selected_slots -= 1
		is_selected = false
		theme_type_variation = &""
	else:
		print("Max number of slots selected")

func _is_mouse_over_slot(pos: Vector2):
	return get_global_rect().has_point(pos)

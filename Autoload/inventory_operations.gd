extends Node

var curr_selected_slots = 0
var max_selectable_slots = 1

func are_selectable_slots_available() -> bool:
	return curr_selected_slots < max_selectable_slots

extends Interactable

var CRAFTING : PackedScene = preload("res://Scenes/UI/UI Components/crafting.tscn")
var player_p 
signal give_player_toy
func spawn_pop_up(player : Player) -> void:
	var instance = CRAFTING.instantiate()
	instance.player_items = player.items
	instance.connect("remove_player_item", remove_player_item)
	instance.connect("give_toy", give_toy)
	
	add_child(instance)
	player_p = player

func remove_player_item(item_idx): # OMEGA SCUFFED
	pass #if player_p != null:
		#player_p.items.remove_at(item_idx)
		
func give_toy(toy):
	give_player_toy.emit(toy)

extends Area2D

var _show_interaction_label = false

func _process(delta):
	var overlaps = _check_for_overlaping_player()
	if overlaps is Player:
		print("I'm covered by the player!")
	else: pass

func _check_for_overlaping_player() -> Player:
	var player = get_overlapping_bodies().filter(func(node):
		return node is Player
		).front() as Player
	
	return player if player != null else null

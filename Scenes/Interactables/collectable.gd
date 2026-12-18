extends Interactable
class_name Collectable

func _ready() -> void:
	POP_UP_SCENE = preload("res://Scenes/Interactables/item_pop_up.tscn")
	
func spawn_pop_up(player : Player) -> void:
	player.can_move = false
	var pop_up_instance = POP_UP_SCENE.instantiate()
	pop_up_instance.connect("closed", pop_up_closed.bind(player))
	pop_up_instance.connect("collect", collect.bind(player))
	add_child(pop_up_instance)
	can_interact = false
	
func collect(player : Player):
	pass

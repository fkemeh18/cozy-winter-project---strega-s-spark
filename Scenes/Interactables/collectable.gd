extends Interactable
class_name Collectable

func _ready() -> void:
	POP_UP_SCENE = preload("res://Scenes/Interactables/item_pop_up.tscn")
	
func collect(player : Player):
	pass

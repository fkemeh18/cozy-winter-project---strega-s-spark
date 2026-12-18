extends Node2D

@onready var player: Player = $Player

func _on_item_picked_up(item) -> void:
	player.items.push_back(item)

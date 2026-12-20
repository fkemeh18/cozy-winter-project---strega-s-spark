extends Node2D

signal transition
signal give_player_toy

@onready var spawn: Marker2D = $Spawn

func _on_interactable_closed() -> void:
	transition.emit()

func _on_craft_give_player_toy(toy) -> void:
	give_player_toy.emit(toy)

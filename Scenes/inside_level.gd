extends Node2D

signal transition
@onready var door: Sprite2D = $"Props/DoorNoOverlay(gnomeInt)"
@onready var interactable: Interactable = $Interactable
@onready var spawn: Marker2D = $Spawn

func _on_interactable_closed() -> void:
	transition.emit()

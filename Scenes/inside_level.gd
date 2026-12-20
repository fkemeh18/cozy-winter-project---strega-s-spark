extends Node2D

signal transition
@onready var spawn: Marker2D = $Spawn

func _on_interactable_closed() -> void:
	transition.emit()

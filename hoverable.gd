extends Area2D

func _on_body_entered(body: Node2D) -> void:
	get_parent().scale = Vector2(1.01, 1.01)

func _on_body_exited(body: Node2D) -> void:
	get_parent().scale = Vector2(1, 1)

extends Area2D
class_name Tentacle
signal player_hit

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

func _ready() -> void:
	animated_sprite_2d.frame = 0
	animated_sprite_2d.stop()

func attack():
	animated_sprite_2d.play("attack")

func _on_animated_sprite_2d_animation_finished() -> void:
	if animated_sprite_2d.animation == "attack":
		if get_overlapping_bodies().size() > 0:
			player_hit.emit()
		animated_sprite_2d.play_backwards("attack_backwards")

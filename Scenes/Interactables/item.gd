class_name Item
extends Collectable

signal picked_up

enum ITEMS {
	FLOWER,
	BUTTON,
	RIBBON,
	BALL
}

var item_type : ITEMS = ITEMS.FLOWER
@onready var sprite_2d: Sprite2D = $Sprite2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	match item_type:
		ITEMS.FLOWER:
			sprite_2d.texture = preload("res://Assets/Textures/icon.svg")
		ITEMS.BUTTON:
			sprite_2d.texture = preload("res://Assets/Textures/icon.svg")
		ITEMS.RIBBON:
			sprite_2d.texture = preload("res://Assets/Textures/icon.svg")
		ITEMS.BALL:
			sprite_2d.texture = preload("res://Assets/Textures/icon.svg")

func collect(player : Player):
	player.can_move = true
	picked_up.emit(item_type)
	queue_free()
	

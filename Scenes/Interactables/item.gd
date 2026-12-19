class_name Item
extends Collectable

signal picked_up

@export var item_type : Globals.ITEMS = Globals.ITEMS.FLOWER
@onready var sprite_2d: Sprite2D = $Sprite2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	match item_type:
		Globals.ITEMS.FLOWER:
			sprite_2d.texture = preload("res://Assets/Textures/icon.svg")
		Globals.ITEMS.BUTTON:
			sprite_2d.texture = preload("res://Assets/Textures/icon.svg")
		Globals.ITEMS.RIBBON:
			sprite_2d.texture = preload("res://Assets/Textures/icon.svg")
		Globals.ITEMS.BALL:
			sprite_2d.texture = preload("res://Assets/Textures/icon.svg")

func collect(player : Player):
	player.can_move = true
	picked_up.emit(item_type)
	queue_free()
	

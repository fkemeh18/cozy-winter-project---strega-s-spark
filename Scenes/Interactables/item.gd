class_name Item
extends Collectable

signal picked_up

@export var item_type : Globals.ITEMS = Globals.ITEMS.FLOWER
@onready var sprite_2d: Sprite2D = $Sprite2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	sprite_2d.texture = get_icon(item_type)

func collect(player : Player):
	player.can_move = true
	picked_up.emit(item_type)
	queue_free()
	

static func get_icon(it:Globals.ITEMS) -> Texture2D:
	match it:
		Globals.ITEMS.FLOWER:
			return preload("res://Assets/Textures/icon.svg")
		Globals.ITEMS.BUTTON:
			return preload("res://Assets/Textures/icon.svg")
		Globals.ITEMS.RIBBON:
			return preload("res://Assets/Textures/icon.svg")
		Globals.ITEMS.BALL:
			return preload("res://Assets/Textures/icon.svg")
	return null

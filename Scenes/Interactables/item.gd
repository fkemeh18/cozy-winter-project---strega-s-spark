class_name Item
extends Collectable

signal picked_up

@export var item_type : Globals.ITEMS = Globals.ITEMS.ALGAE
@onready var sprite_2d: Sprite2D = $Sprite2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	sprite_2d.texture = get_icon(item_type)

func collect(player : Player):
	player.can_move = true
	picked_up.emit(item_type)
	queue_free()
	

static func get_icon(it:Globals.ITEMS) -> Texture2D:
	match item_type:
		Globals.ITEMS.ALGAE:
			sprite_2d.texture = preload("res://Assets/Textures/crafting items/Algae-Item.png")
		Globals.ITEMS.COTTON:
			sprite_2d.texture = preload("res://Assets/Textures/crafting items/Cotton-Item.png")
		Globals.ITEMS.GEM:
			sprite_2d.texture = preload("res://Assets/Textures/crafting items/Gem-Item.png")
		Globals.ITEMS.SAP:
			sprite_2d.texture = preload("res://Assets/Textures/crafting items/Sap-Item.png")
		Globals.ITEMS.VINE:
			sprite_2d.texture = preload("res://Assets/Textures/crafting items/Vine-Item.png")
		Globals.ITEMS.WOOD:
			sprite_2d.texture = preload("res://Assets/Textures/crafting items/Wood-Item.png")
	return null

func spawn_pop_up(player : Player) -> void:
	player.can_move = false
	var pop_up_instance = POP_UP_SCENE.instantiate()
	pop_up_instance.connect("closed", pop_up_closed.bind(player))
	pop_up_instance.connect("collect", collect.bind(player))
	pop_up_instance.item_texture = sprite_2d.texture
	pop_up_instance.item_type = item_type 
	add_child(pop_up_instance)
	can_interact = false

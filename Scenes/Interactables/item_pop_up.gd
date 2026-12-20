extends Control

@onready var label: Label = $CanvasLayer/Label
signal closed
signal collect
@onready var texture_rect: TextureRect = $CanvasLayer/TextureRect
var item_texture : Texture
var item_type : Globals.ITEMS

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	label.visible_ratio = 0
	label.text = "You found: "
	match item_type:
		Globals.ITEMS.ALGAE:
			label.text += "ALGAE."
		Globals.ITEMS.COTTON:
			label.text += "COTTON."
		Globals.ITEMS.GEM:
			label.text += "GEM."
		Globals.ITEMS.SAP:
			label.text += "SAP."
		Globals.ITEMS.VINE:
			label.text += "VINE."
		Globals.ITEMS.WOOD:
			label.text += "WOOD."
			
	var tween = create_tween()
	
	tween.tween_property(label, "visible_ratio", 1, 1)
	texture_rect.texture = item_texture

func _on_collect_button_pressed() -> void:
	collect.emit()
	queue_free()

func _on_close_pressed() -> void:
	closed.emit()
	queue_free()

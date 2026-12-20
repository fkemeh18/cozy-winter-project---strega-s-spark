extends Node2D

@onready var player: Player = $Player
@onready var dark: Sprite2D = $Dark
var OUTSIDE : PackedScene = preload("res://Scenes/outside_level.tscn")
var INSIDE : PackedScene = preload("res://Scenes/inside_level.tscn")
var END_SCENE : PackedScene = preload("res://Scenes/end_scene.tscn")
var lake_monster_is_calm : bool = false
var moth_monster_is_calm : bool = false
var grabber_monster_is_calm : bool = false

func _ready():
	QuestBook.player = player
	QuestBook.book = player.QUESTBOOK

func _on_inside_level_transition() -> void:
	var curr_level = get_node("InsideLevel")
	remove_child(curr_level)
	
	player.light_fx.enabled = true
	player.camera_2d.enabled = true
	player.camera_2d.zoom = Vector2(0.9, 0.9)
	player.scale = Vector2(1.5,1.5)
	var instance = OUTSIDE.instantiate()
	instance.name = "OutsideLevel"
	instance.connect("transition", _on_outside_level_transition)
	instance.connect("lake_monster_is_calm", set_lake_monster_is_calm)
	instance.connect("moth_monster_is_calm", set_moth_monster_is_calm)
	instance.connect("grabber_monster_is_calm", set_grabber_monster_is_calm)
	instance.player = player
	add_child(instance)
	
	Globals.is_outside = true
	
	if lake_monster_is_calm:
		instance.lake_monster.become_calm()
	if moth_monster_is_calm:
		instance.moth_monster.become_calm()
	if grabber_monster_is_calm:
		instance.grabber_monster.become_calm()
		
	player.global_position = instance.spawn.global_position
	
func _on_outside_level_transition() -> void:
	var curr_level = get_node("OutsideLevel")
	remove_child(curr_level)
	player.scale = Vector2(2.5,2.5)
	player.camera_2d.zoom = Vector2(0.9, 0.9)
	player.camera_2d.enabled = false
	player.light_fx.enabled = false
	var instance = INSIDE.instantiate()
	instance.name = "InsideLevel"
	instance.connect("transition", _on_inside_level_transition)
	instance.connect("give_player_toy", give_player_toy)
	add_child(instance)
	Globals.is_outside = false
	player.global_position = instance.spawn.global_position

func set_lake_monster_is_calm():
	lake_monster_is_calm = true
	check_ending()
	
func set_moth_monster_is_calm():
	moth_monster_is_calm = true
	check_ending()
	
func set_grabber_monster_is_calm():
	grabber_monster_is_calm = true
	check_ending()

func check_ending():
	if lake_monster_is_calm == true && moth_monster_is_calm == true && grabber_monster_is_calm == true:
		var tween = create_tween().set_parallel()
		tween.tween_property(player.camera_2d, "zoom", Vector2(2,2), 4)
		tween.tween_property(dark, "modulate", Color.BLACK, 4)
		await tween.finished
		get_tree().change_scene_to_packed(END_SCENE)
		
@onready var first: TextureRect = $UI/Slots/First
@onready var second: TextureRect = $UI/Slots/Second
@onready var third: TextureRect = $UI/Slots/Third

func give_player_toy(toy):
	player.toys.push_back(toy)
	var idx = player.toys.size() - 1
	var texture
	
	match toy:
		Globals.TOYS.WATER_TOY:
			texture = preload("res://Assets/Textures/crafting items/Water-Toy-Sprite.png")
		Globals.TOYS.SOFT_TOY:
			texture = preload("res://Assets/Textures/crafting items/Soft-Toy-Sprite.png")
		Globals.TOYS.LIGHT_TOY:
			texture = preload("res://Assets/Textures/crafting items/Light-Toy-Sprite.png")
			
	match idx:
		0:
			first.texture = texture
		1:
			second.texture = texture
		2:
			third.texture = texture

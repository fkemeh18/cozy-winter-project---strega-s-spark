extends Node2D

@onready var player: Player = $Player
var OUTSIDE : PackedScene = preload("res://Scenes/outside_level.tscn")
var INSIDE : PackedScene = preload("res://Scenes/inside_level.tscn")
var lake_monster_is_calm : bool = false
var moth_monster_is_calm : bool = false
var grabber_monster_is_calm : bool = false

func _on_inside_level_transition() -> void:
	var curr_level = get_node("InsideLevel")
	remove_child(curr_level)
	
	player.light_fx.enabled = true
	player.camera_2d.enabled = true
	player.camera_2d.zoom = Vector2(0.6, 0.6)
	player.scale = Vector2(3.5,3.5)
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
	
	player.camera_2d.enabled = false
	player.light_fx.enabled = false
	var instance = INSIDE.instantiate()
	instance.name = "InsideLevel"
	instance.connect("transition", _on_inside_level_transition)
	add_child(instance)
	Globals.is_outside = false
	player.global_position = instance.spawn.global_position

func set_lake_monster_is_calm():
	lake_monster_is_calm = true
	
func set_moth_monster_is_calm():
	moth_monster_is_calm = true
	
func set_grabber_monster_is_calm():
	grabber_monster_is_calm = true

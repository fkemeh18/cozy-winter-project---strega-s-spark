extends Node2D

signal transition
signal lake_monster_is_calm
signal moth_monster_is_calm
signal grabber_monster_is_calm

@onready var lake_monster: Monster = $Lake/LakeMonster
@onready var moth_monster: Monster = $MothArea/MothMonster
@onready var grabber_monster: Monster = $GrabberArea/GrabberMonster
@onready var spawn: Marker2D = $Spawn
@export var player : Player

func _on_item_picked_up(item) -> void:
	player.items.push_back(item)

func _on_toy_placement_toy_placed(toy : Globals.TOYS) -> void:
	match toy:

		Globals.TOYS.WATER_TOY:
			lake_monster.become_calm()
			lake_monster_is_calm.emit()
						
		Globals.TOYS.MOTH_TOY:
			moth_monster.become_calm()
			moth_monster_is_calm.emit()
			
		Globals.TOYS.LIGHT_TOY:
			grabber_monster.become_calm()
			grabber_monster_is_calm.emit()

func _on_back_to_hut_closed() -> void:
	transition.emit()

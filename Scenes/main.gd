extends Node2D

@onready var player: Player = $Player
@onready var lake_monster: LakeMonster = $LakeMonster

func _on_item_picked_up(item) -> void:
	player.items.push_back(item)

func _on_toy_placement_toy_placed(toy : Globals.TOYS) -> void:
	match toy:

		Globals.TOYS.WATER_TOY:
			lake_monster.become_calm()
						
		Globals.TOYS.MOTH_TOY:
			pass
			
		Globals.TOYS.LIGHT_TOY:
			pass

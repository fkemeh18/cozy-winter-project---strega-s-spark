extends Node2D

signal transition
signal lake_monster_is_calm
signal moth_monster_is_calm
signal grabber_monster_is_calm

@onready var fail: AudioStreamPlayer = $GameOver/Fail
@onready var lake_monster: Monster = $Lake/LakeMonster
@onready var moth_monster: Monster = $MothArea/MothMonster
@onready var grabber_monster: Monster = $GrabberArea/GrabberMonster
@onready var spawn: Marker2D = $Spawn
@onready var game_over: CanvasLayer = $GameOver
@export var player : Player
@onready var wind: AudioStreamPlayer = $Wind
@onready var background_music: AudioStreamPlayer = $BackgroundMusic

func _on_item_picked_up(item) -> void:
	player.update_items(item)

func _on_toy_placement_toy_placed(toy : Globals.TOYS) -> void:
	match toy:

		Globals.TOYS.WATER_TOY:
			lake_monster.become_calm()
			lake_monster_is_calm.emit()
						
		Globals.TOYS.LIGHT_TOY:
			moth_monster.become_calm()
			moth_monster_is_calm.emit()
			
		Globals.TOYS.SOFT_TOY:
			grabber_monster.become_calm()
			grabber_monster_is_calm.emit()

func _on_back_to_hut_closed() -> void:
	transition.emit()
	
@onready var button: Button = $GameOver/Control/Button

func _on_player_was_hit() -> void:
	wind.stop()
	background_music.pitch_scale = 0.8
	background_music.volume_db = -5.0
	fail.play()
	lake_monster.set_physics_process(false)
	moth_monster.set_physics_process(false)
	grabber_monster.set_physics_process(false)
	player.died()
	game_over.show()
	await get_tree().create_timer(2).timeout
	button.show()
	
func _on_respawn_pressed() -> void:
	transition.emit()
	player.can_move = true
	player.modulate = Color.WHITE

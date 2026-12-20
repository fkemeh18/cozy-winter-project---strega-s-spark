extends Control

@onready var _new_game_button = %PlayButton
@onready var _options_button = %OptionButton
@onready var _quit_button = %QuitButton
@onready var start: Marker2D = $Start
@onready var settings: Marker2D = $Settings
@onready var quit_game: Marker2D = $QuitGame
@onready var sprite_2d: Sprite2D = $Sprite2D

var OPTIONS: PackedScene = preload("res://Scenes/inventory.tscn")

func _ready():
	_new_game_button.pressed.connect(_on_new_game_button_pressed)
	_options_button.pressed.connect(_on_options_button_pressed)
	_quit_button.pressed.connect(_on_quit_button_pressed)

func _on_new_game_button_pressed() -> void:
	get_tree().change_scene_to_file(Globals.MAIN_SCENE)

func _on_options_button_pressed() -> void:
	var instance = OPTIONS.instantiate()
	add_child(instance)

func _on_quit_button_pressed() -> void:
	get_tree().quit()

func _on_play_button_focus_entered() -> void:
	sprite_2d.global_position = start.global_position

func _on_option_button_focus_entered() -> void:
	sprite_2d.global_position = settings.global_position

func _on_quit_button_focus_entered() -> void:
	sprite_2d.global_position = quit_game.global_position

func _on_play_button_mouse_entered() -> void:
	sprite_2d.global_position = start.global_position

func _on_option_button_mouse_entered() -> void:
	sprite_2d.global_position = settings.global_position

func _on_quit_button_mouse_entered() -> void:
	sprite_2d.global_position = quit_game.global_position

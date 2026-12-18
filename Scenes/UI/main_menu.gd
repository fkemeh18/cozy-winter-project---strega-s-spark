extends Control

@onready var _new_game_button = %PlayButton
@onready var _load_game_button = %QuitButton
@onready var _options_button = %OptionButton
@onready var _quit_button = %QuitButton

func _ready():
	_new_game_button.pressed.connect(_on_new_game_button_pressed)
	_load_game_button.pressed.connect(_on_load_game_button_pressed)
	_options_button.pressed.connect(_on_options_button_pressed)
	_quit_button.pressed.connect(_on_quit_button_pressed)

func _on_new_game_button_pressed() -> void:
	get_tree().change_scene_to_file(Globals.MAIN_SCENE)

func _on_load_game_button_pressed() -> void:
	get_tree().change_scene_to_file(Globals.MAIN_SCENE)

func _on_options_button_pressed() -> void:
	pass

func _on_quit_button_pressed() -> void:
	get_tree().quit()

extends Control

@onready var _play_button = %PlayButton
@onready var _options_button = %OptionButton
@onready var _quit_button = %QuitButton

func _ready():
	_play_button.pressed.connect(_on_play_button_pressed)
	_options_button.pressed.connect(_on_options_button_pressed)
	_quit_button.pressed.connect(_on_quit_button_pressed)

func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file(Globals.MAIN_SCENE)

func _on_options_button_pressed() -> void:
	pass

func _on_quit_button_pressed() -> void:
	get_tree().quit()

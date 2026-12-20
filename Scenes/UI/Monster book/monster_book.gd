extends Control

@onready var first_page:  = %MonsterPage1
@onready var second_page: TextureRect = %MonsterPage2
@onready var third_page: TextureRect = %MonsterPage3
@export var return_button : Button

func _ready():
	first_page.visible = true
	second_page.visible = false
	third_page.visible = false
	
	return_button.pressed.connect(on_return_button_pressed)

func on_return_button_pressed():
	QuestBook.free_player()
	queue_free()

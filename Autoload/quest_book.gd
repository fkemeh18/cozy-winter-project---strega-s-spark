extends Node

var player : Player
var book : PackedScene
var questbook : Control
var is_questbook_open = false
# Called when the node enters the scene tree for the first time.

func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if Input.is_action_just_pressed("QuestBook") && !is_questbook_open:
		is_questbook_open = true
		player.can_move = false
		questbook = book.instantiate() as Control
		get_tree().root.add_child(questbook)
	elif Input.is_action_just_pressed("QuestBook") && is_questbook_open:
		questbook.on_return_button_pressed()
		is_questbook_open = false

func free_player():
	player.can_move = true

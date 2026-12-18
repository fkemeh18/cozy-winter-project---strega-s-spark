extends Area2D

var _show_interaction_label = false
var can_interact : bool = true 
var POP_UP_SCENE = preload("res://Assets/Scenes/Interactables/pop_up.tscn")
@onready var label: Label = $Label

func _process(delta):
	var overlaps = _check_for_overlaping_player()
	if overlaps is Player:
		if _check_for_input() && can_interact:
			spawn_pop_up()
			print("I'm selected by the player!")
	else: pass

func _check_for_overlaping_player() -> Player:
	if get_overlapping_bodies().size() > 0:
		var player = get_overlapping_bodies().filter(func(node):
			return node is Player
			).front() as Player
	
		return player if player != null else null
	return null

func _check_for_input() -> bool:
	return Input.is_action_just_pressed("Interact")

func spawn_pop_up() -> void:
	var pop_up_instance = POP_UP_SCENE.instantiate()
	pop_up_instance.connect("closed", pop_up_closed)
	pop_up_instance.connect("collect", pop_up_collect)
	add_child(pop_up_instance)
	can_interact = false
	
func pop_up_closed():
	can_interact = true

func pop_up_collect():
	queue_free()

func _on_proximity_body_entered(body: Node2D) -> void:
	if body is Player:
		label.visible = true
	
func _on_proximity_body_exited(body: Node2D) -> void:
	if body is Player:
		label.visible = false

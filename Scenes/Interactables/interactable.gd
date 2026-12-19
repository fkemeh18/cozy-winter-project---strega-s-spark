extends Area2D
class_name Interactable

signal closed

var _show_interaction_label = false
var can_interact : bool = true 
@export var POP_UP_SCENE = preload("res://Scenes/Interactables/generic_pop_up.tscn")
@onready var label: Label = $Label

func _process(delta):
	var overlaps = _check_for_overlaping_player()
	if overlaps is Player:
		if _check_for_input() && can_interact:
			if POP_UP_SCENE != null:
				spawn_pop_up(overlaps)
			else:
				pop_up_closed(overlaps)
			
	else: pass

func _check_for_overlaping_player() -> Player:
	if get_overlapping_bodies().size() > 0:
		var player = get_overlapping_bodies().filter(func(node):
			return node is Player
			).front() as Player
	
		return player if player != null else null
	return null

func _check_for_input() -> bool:
	return  Input.is_action_just_pressed("Interact")

func spawn_pop_up(player : Player) -> void:
	if player.can_move:
		player.can_move = false
		var pop_up_instance = POP_UP_SCENE.instantiate()
		pop_up_instance.connect("closed", pop_up_closed.bind(player))
		add_child(pop_up_instance)
		can_interact = false
		
func pop_up_closed(player : Player):
	player.can_move = true
	can_interact = true
	closed.emit()

func _on_proximity_body_entered(body: Node2D) -> void:
	if body is Player:
		label.visible = true
	
func _on_proximity_body_exited(body: Node2D) -> void:
	if body is Player:
		label.visible = false

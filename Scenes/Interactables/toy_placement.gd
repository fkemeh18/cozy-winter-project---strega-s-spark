extends Interactable

signal toy_placed

@export var toy : Globals.TOYS = Globals.TOYS.WATER_TOY
var toy_is_placed : bool = false
@onready var arrow: Sprite2D = $Arrow

func spawn_pop_up(player : Player) -> void:
	player.can_move = false
	var pop_up_instance = POP_UP_SCENE.instantiate()
	pop_up_instance.connect("closed", pop_up_closed.bind(player))
	pop_up_instance.toy = toy
	add_child(pop_up_instance)
	can_interact = false
	
func pop_up_closed(player : Player):
	player.can_move = true
	var toy_idx = player.toys.find(toy)
	player.toys.remove_at(toy_idx)
	modulate = Color.GREEN
	label.visible = false
	toy_placed.emit(toy)
	queue_free()

func _on_proximity_body_entered(body: Node2D) -> void:
	if body is Player:
		if toy in body.toys && !toy_is_placed:
			label.visible = true
			can_interact = true
		else:
			can_interact = false

func _on_proximity_body_exited(body: Node2D) -> void:
	if body is Player:
		label.visible = false
		can_interact = false


func _on_arrow_proximity_body_entered(body: Node2D) -> void:
	arrow.visible = true
	var tween = create_tween().set_loops()
	tween.tween_property(arrow, "offset", Vector2(0, -50), 1)
	tween.tween_property(arrow, "offset", Vector2(0, 20), 1)

func _on_arrow_proximity_body_exited(body: Node2D) -> void:
	arrow.visible = false	

extends Monster

@onready var tentacles: Node2D = $Tentacles

func _ready() -> void:
	max_speed = 250.0
	min_speed = 50.0
	speed = min_speed
	acceleration = 30.0
	direction = Vector2.DOWN
	target_pos_offset = Vector2.ZERO
	
func _process(delta: float) -> void:
	if direction:
		var movement_dir = "Up"
		
		if direction.x > 0:
			movement_dir = "Right"
		elif direction.x < 0:
			movement_dir = "Left"
			
		match movement_dir:
			"Left":
				animated_sprite_2d.flip_h = true
			"Right":
				animated_sprite_2d.flip_h = false
	
	if is_calm:
		animated_sprite_2d.play("lake_fren")
		speed = 50
	else:				
		if current_state == States.WANDER || current_state == States.CHASE || current_state == States.RETURN:
			animated_sprite_2d.play("lake_chase")
		elif current_state == States.ATTACK:
			animated_sprite_2d.play("lake_attack")

func attack():
	for tentacle : Tentacle in tentacles.get_children():
		tentacle.attack()
		await get_tree().create_timer(0.15).timeout

func _on_tentacle_player_hit() -> void:
	player_was_hit.emit()

extends Monster

func _ready() -> void:
	max_speed = 350.0
	min_speed = 200.0
	speed = min_speed
	acceleration = 50.0
	direction = Vector2.DOWN
	target_pos_offset = Vector2(0, -100)
	
func _process(delta: float) -> void:
	if is_calm:
		animated_sprite_2d.play("moth_fren")
		speed = 50
	else:				
		if current_state == States.WANDER || current_state == States.CHASE || current_state == States.RETURN:
			animated_sprite_2d.play("moth_chase")
		elif current_state == States.ATTACK:
			animated_sprite_2d.play("moth_attack")

func _physics_process(delta: float) -> void:
	circle.rotate(0.25*delta)
	
	if !is_calm:
		var distance_to_player = global_position.distance_to(Globals.player_global_pos)
		
		match current_state:
			States.WANDER:
				#modulate = Color.YELLOW
				
				label.text = "wander"
				if wander_timer.is_stopped():
					wander_timer.start()
					direction = [Vector2.LEFT, Vector2.RIGHT, Vector2(0.5,0.5), Vector2(-0.5,-0.5)].pick_random()			
					speed = min_speed / 2
					
			States.CHASE:
				label.text = "chase"
				#modulate = Color.ORANGE
				
				speed += acceleration * delta
				direction = global_position.direction_to(Globals.player_global_pos + target_pos_offset)
				
				if speed > max_speed:
					speed = max_speed
					
				if global_position.distance_to(anchor.global_position) > 1000:
					current_state = States.RETURN
			States.ATTACK:
				label.text = "attack"
				#modulate = Color.RED
				speed = min_speed / 5
				if attack_timer.is_stopped():
					attack_timer.start()
					attack()
				
			States.RETURN:
				label.text = "return"
				#modulate = Color.GRAY
				
				speed = min_speed / 2
				direction = global_position.direction_to(anchor.global_position)
				if global_position.distance_to(anchor.global_position) < 300:
					current_state = States.WANDER

	else:
		
		#modulate = Color.YELLOW
				
		label.text = "wander"
		if wander_timer.is_stopped():
			wander_timer.start()
			direction = [Vector2.LEFT, Vector2.RIGHT, Vector2(0.5,0.5), Vector2(-0.5,-0.5)].pick_random()			
			speed = min_speed / 2
	
	if !freeze:	
		position += direction * speed * delta

func attack():
	await get_tree().create_timer(0.45).timeout
	if attack_area.get_overlapping_bodies().size() > 0:
		player_was_hit.emit()
	

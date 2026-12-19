extends Monster

func _process(delta: float) -> void:
	if direction:
		var movement_dir = "Up"
		
		if abs(direction.x) > abs(direction.y):
			if direction.x > 0:
				movement_dir = "Right"
			
			elif direction.x < 0:
				movement_dir = "Left"
		else:
			if direction.y > 0:
				movement_dir = "Down"
			elif direction.y < 0:
				movement_dir = "Up"
		
		if current_state == States.WANDER || current_state == States.CHASE || current_state == States.RETURN:
			match movement_dir:
				"Left":
					animated_sprite_2d.play("grabber_chase_side")
					animated_sprite_2d.flip_h = false
				"Right":
					animated_sprite_2d.play("grabber_chase_side")
					animated_sprite_2d.flip_h = true
				"Up":
					animated_sprite_2d.play("grabber_chase_up")
				"Down":
					animated_sprite_2d.play("grabber_chase_down")
		elif current_state == States.ATTACK:
			match movement_dir:
				"Left":
					animated_sprite_2d.play("grabber_attack_side")
					animated_sprite_2d.flip_h = false
				"Right":
					animated_sprite_2d.play("grabber_attack_side")
					animated_sprite_2d.flip_h = true
				"Up":
					animated_sprite_2d.play("grabber_attack_up")
				"Down":
					animated_sprite_2d.play("grabber_attack_down")
		

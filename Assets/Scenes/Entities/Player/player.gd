class_name Player
extends CharacterBody2D

const SPEED = 400.0

func _physics_process(delta):
	movement_input()
	move_and_slide()

func movement_input():
	var input_dir = Input.get_vector("Left", "Right", "Up", "Down")
	velocity= input_dir * SPEED

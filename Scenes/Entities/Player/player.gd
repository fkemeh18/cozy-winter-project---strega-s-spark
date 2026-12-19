class_name Player
extends CharacterBody2D

const SPEED = 400.0
var items : Array = []
var INVENTORY = preload("res://Scenes/inventory.tscn")
var can_move : bool = true
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

func _ready():
	animated_sprite_2d.play("idle")
	
func _physics_process(delta):
	Globals.player_global_pos = global_position
	if can_move:
		movement_input()
		move_and_slide()

func movement_input():
	var input_dir = Input.get_vector("Left", "Right", "Up", "Down")
	velocity= input_dir * SPEED

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("Inventory") && can_move:
		spawn_inventory()
		
func spawn_inventory():
	can_move = false
	var inv_inst : Inventory = INVENTORY.instantiate()
	inv_inst.player_items = items
	inv_inst.connect("inv_closed", inv_closed)
	add_child(inv_inst)

func inv_closed():
	can_move = true

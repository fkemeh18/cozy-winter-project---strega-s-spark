class_name Player
extends CharacterBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var light_fx: PointLight2D = $PlayerTorch
@onready var camera_2d: Camera2D = $Camera2D
@onready var walking: AudioStreamPlayer = $Walking
@onready var collecting_gathering: AudioStreamPlayer = $CollectingGathering

const SPEED = 200.0
<<<<<<< Updated upstream
var items : Array[Globals.ITEMS] = [Globals.ITEMS.ALGAE, Globals.ITEMS.GEM, Globals.ITEMS.SAP, Globals.ITEMS.WOOD, Globals.ITEMS.VINE,  Globals.ITEMS.COTTON]
var toys : Array[Globals.TOYS] = [ ]
=======
const QUESTBOOK = preload("res://Scenes/UI/Monster book/monster_book.tscn")
var items : Array[Globals.ITEMS] = []
var toys : Array[Globals.TOYS] = [ Globals.TOYS.SOFT_TOY, Globals.TOYS.LIGHT_TOY]
>>>>>>> Stashed changes
var INVENTORY = preload("res://Scenes/inventory.tscn")
var can_move : bool = true
var _movement_dir : String
var walk_inside = preload("res://Assets/Audio/Home Walking.wav")
var walk_outside = preload("res://Assets/Audio/Outside Walking.wav")

func _ready():
	camera_2d.enabled = false
	light_fx.enabled = false
	_movement_dir = "Down"
	animated_sprite_2d.play("idle_side")
	
func _physics_process(_delta):
	Globals.player_global_pos = global_position
	if can_move:
		movement_input()
		movement_direction()
		move_and_slide()

func movement_input():
	var input_dir = Input.get_vector("Left", "Right", "Up", "Down")
	velocity = input_dir * SPEED

func movement_direction():
	if Input.is_action_pressed("Up"):
		_movement_dir = "Up"
		
		if Input.is_action_pressed("Left"):
				_movement_dir = "Up_Left"
		elif Input.is_action_pressed("Right"):
				_movement_dir = "Up_Right"
				
	elif Input.is_action_pressed("Left"):
			_movement_dir = "Left"
	elif Input.is_action_pressed("Right"):
			_movement_dir = "Right"
	elif Input.is_action_pressed("Down"):
			_movement_dir = "Down"
			
	play_movement_animation()

func play_movement_animation():
	if velocity:
		if !walking.playing:
			if Globals.is_outside:
				walking.stream = walk_outside
				walking.volume_db = 5
			else:
				walking.stream = walk_inside
				walking.volume_db = 0
				
			walking.play()
		match _movement_dir:
			"Left":
				animated_sprite_2d.play("walk_right")
				animated_sprite_2d.flip_h = true
			"Right":
				animated_sprite_2d.play("walk_right")
				animated_sprite_2d.flip_h = false
			"Up":
				animated_sprite_2d.play("walk_up")
			"Down":
				animated_sprite_2d.play("walk_down")
			"Up_Right":
				animated_sprite_2d.play("walk_sideways_up")
				animated_sprite_2d.flip_h = false
			"Up_Left":
				animated_sprite_2d.play("walk_sideways_up")
				animated_sprite_2d.flip_h = true
	else:
		walking.stop()
		
		match _movement_dir:
			"Left":
				animated_sprite_2d.play("idle_side")
				animated_sprite_2d.flip_h = true
			"Right":
				animated_sprite_2d.play("idle_side")
				animated_sprite_2d.flip_h = false
			"Up":
				animated_sprite_2d.play("idle_up")
			"Down":
				animated_sprite_2d.play("idle_down")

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

func update_items(new_item):
	items.push_back(new_item)
	collecting_gathering.pitch_scale = randf_range(0.9, 1.1)
	collecting_gathering.play()
	
func died():
	can_move = false
	var tween = create_tween()
	tween.tween_property(camera_2d, "zoom", Vector2(1.5,1.5), 2)
	animated_sprite_2d.play("dead")

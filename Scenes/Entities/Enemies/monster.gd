extends CharacterBody2D
class_name Monster

enum States {
	WANDER,
	CHASE,
	ATTACK,
	RETURN
}
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var wander_timer: Timer = $WanderTimer
@onready var attack_timer: Timer = $AttackTimer
@onready var label: Label = $Label
@onready var hearts: CPUParticles2D = $Hearts
@export var anchor : Marker2D
@export var attack_controller : AttackController

var current_state : States = States.WANDER
var speed : float = 0.0
var direction : Vector2 = Vector2.DOWN
var acceleration : float = 60.0
var max_speed : float = 450.0
var min_speed : float = 250.0
var is_calm : bool = false

func _ready() -> void:
	max_speed = 450.0
	min_speed = 200.0
	speed = min_speed
	acceleration = 80.0
	direction = Vector2.DOWN
	
func _physics_process(delta: float) -> void:
	if !is_calm:
		match current_state:
			
			States.WANDER:
				modulate = Color.YELLOW
				
				label.text = "wander"
				if wander_timer.is_stopped():
					wander_timer.start()
					direction = [Vector2.LEFT, Vector2.RIGHT, Vector2(0.5,0.5), Vector2(-0.5,-0.5)].pick_random()			
					speed = min_speed / 2
					
			States.CHASE:
				label.text = "chase"
				modulate = Color.ORANGE
				
				speed += acceleration * delta
				direction = global_position.direction_to(Globals.player_global_pos)
				var distance_to_player = global_position.distance_to(Globals.player_global_pos)
				
				if distance_to_player < 200:
					current_state = States.ATTACK
					
				if speed > max_speed:
					speed = max_speed
				
			States.ATTACK:
				label.text = "attack"
				modulate = Color.RED
				speed = min_speed / 5
				if attack_timer.is_stopped():
					attack_timer.start()
					attack()
				
			States.RETURN:
				label.text = "return"
				modulate = Color.GRAY
				
				speed = min_speed / 2
				direction = global_position.direction_to(anchor.global_position)
				if global_position.distance_to(anchor.global_position) < 300:
					current_state = States.WANDER

	else:
		
		modulate = Color.YELLOW
				
		label.text = "wander"
		if wander_timer.is_stopped():
			wander_timer.start()
			direction = [Vector2.LEFT, Vector2.RIGHT, Vector2(0.5,0.5), Vector2(-0.5,-0.5)].pick_random()			
			speed = min_speed / 2
		
	position += direction * speed * delta
	
func attack():
	pass #attack_controller.attack()

func _on_wander_timer_timeout() -> void:
	wander_timer.stop()

func _on_attack_timer_timeout() -> void:
	attack_timer.stop()

func _on_alert_area_body_entered(body: Node2D) -> void:
	current_state = States.CHASE

func _on_alert_area_body_exited(body: Node2D) -> void:
	current_state = States.RETURN

func _on_attack_area_body_entered(body: Node2D) -> void:
	current_state = States.ATTACK
		
func _on_attack_area_body_exited(body: Node2D) -> void:
	current_state = States.CHASE

func become_calm():
	is_calm = true
	hearts.emitting = true

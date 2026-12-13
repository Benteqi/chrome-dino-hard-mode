extends CharacterBody2D

class_name Player

@export var gravity := 100
@export var jump_force := 50
@onready var ducking_collider := $"ColliderDucking"
@onready var normal_collider := $"ColliderNormal"
@onready var ducking_sprite := $"SpriteDucking"
@onready var normal_sprite := $"SpriteNormal"

func _ready():
	velocity.x = Globals.game_speed
	
func toggle_duck(ducking : bool):
	ducking_collider.disabled = !ducking;
	ducking_sprite.visible = ducking;
	normal_collider.disabled = ducking;
	normal_sprite.visible = !ducking;
	if ducking:
		ducking_sprite.frame = normal_sprite.frame
		ducking_sprite.frame_progress = normal_sprite.frame_progress
	else:
		normal_sprite.frame = ducking_sprite.frame 
		normal_sprite.frame_progress = ducking_sprite.frame_progress 
		

func _physics_process(delta: float) -> void:
	if !Globals.player_alive: 
		return
	if !is_on_floor():
		velocity.y += gravity * delta
	elif Input.is_action_just_pressed("jump"):
		velocity.y = -jump_force
	if Input.is_action_just_pressed("duck"):
		toggle_duck(true)
	if Input.is_action_just_released("duck"):
		toggle_duck(false)
	
	
	move_and_slide()

func die():
	Globals.game_speed = 0
	velocity = Vector2.ZERO
	Globals.player_alive = false
	normal_sprite.pause()
	ducking_sprite.pause()
	print("Died!")

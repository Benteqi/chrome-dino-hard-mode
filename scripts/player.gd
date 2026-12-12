extends CharacterBody2D

class_name Player

@export var gravity := 100
@export var jump_force := 50


func _ready():
	velocity.x = Globals.game_speed
	


func _physics_process(delta: float) -> void:
	if !Globals.player_alive: 
		return
	if !is_on_floor():
		velocity.y += gravity * delta
	elif Input.is_action_just_pressed("jump"):
		velocity.y = -jump_force
	
	move_and_slide()

func die():
	Globals.game_speed = 0
	velocity = Vector2.ZERO
	Globals.player_alive = false
	print("Died!")

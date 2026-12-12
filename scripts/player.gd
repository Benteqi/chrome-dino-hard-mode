extends CharacterBody2D

@export var gravity := 100
@export var jump_force := 50
@export var speed := 300


func _ready():
	velocity.x = speed
	


func _physics_process(delta: float) -> void:
	if !is_on_floor():
		velocity.y += gravity * delta
	elif Input.is_action_just_pressed("jump"):
		velocity.y = -jump_force
	
	move_and_slide()

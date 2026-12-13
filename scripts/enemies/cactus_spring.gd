extends CharacterBody2D


@export var jump_force := 1000
@export var gravity := 2000
@export var jump_toggle_distance := 180
var jumped := false

func _ready():
	$"Area2D".connect("body_entered", collision)
	
func collision(other: Node2D):
	if other is Player:
		velocity.y = 0
		other.die()

func _physics_process(delta: float) -> void:
	if Globals.camera_position.x + jump_toggle_distance > position.x && !jumped:
		velocity.y = -jump_force
		jumped = true
	if Globals.player_alive:
		velocity.y += gravity * delta
	move_and_slide()

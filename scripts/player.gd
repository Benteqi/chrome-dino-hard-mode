extends CharacterBody2D

class_name Player

@export var gravity := 100
@export var jump_force := 50
@onready var ducking_collider := $"ColliderDucking"
@onready var normal_collider := $"ColliderNormal"
@onready var ducking_sprite := $"SpriteDucking"
@onready var normal_sprite := $"SpriteNormal"

var health := 5
var damaged := false

func undamage():
	await get_tree().create_timer(0.5).timeout
	damaged = false

func _ready():
	velocity.x = Globals.game_speed
	SignalBus.connect("speed_up", speed_up)
	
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
	if damaged:
		return
	health -= 1
	if health <= 0: 
		Globals.game_speed = 0
		velocity = Vector2.ZERO
		Globals.player_alive = false
		normal_sprite.pause()
		ducking_sprite.pause()
		SignalBus.emit_signal("player_died")
	else:
		damaged = true;
		undamage()
	SignalBus.emit_signal("player_damaged")

func speed_up(new_speed):
	velocity.x = new_speed

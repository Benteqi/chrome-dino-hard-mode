extends Camera2D


@export var player : CharacterBody2D 


func _ready() -> void:
	Globals.camera_position = position

func _process(_delta: float) -> void:
	position.x = max(player.position.x + 480, position.x)
	Globals.camera_position = position - Vector2(480, 0)
	

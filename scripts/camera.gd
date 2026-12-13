extends Camera2D


@export var player : CharacterBody2D 



func _process(_delta: float) -> void:
	position.x = max(player.position.x, position.x)

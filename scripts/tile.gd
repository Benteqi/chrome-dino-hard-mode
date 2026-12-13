extends StaticBody2D

func _ready():
	$"Sprite2D".texture = load("res://assets/sprites/tile" + str(randi_range(0,2)) + ".tres")
	

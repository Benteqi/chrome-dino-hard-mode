extends Area2D
func _ready():
	connect("body_entered", collision)
	
func collision(other: Node2D):
	if other is Player:
		other.die()

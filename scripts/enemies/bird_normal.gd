extends Area2D
func _ready():
	connect("body_entered", collision)
	SignalBus.connect("player_died", func(): $"Sprite".pause())

func collision(other: Node2D):
	if other is Player:
		other.die()

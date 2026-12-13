extends Node2D

var hearts : Array[Sprite2D]
var heart_index := 0

func _ready():
	SignalBus.connect("player_damaged", take_damage)
	for i in range(5):
		var heart = Sprite2D.new()
		heart.texture = preload("res://assets/sprites/heart_in.tres")
		heart.position.x = hearts.size() * (heart.texture.get_width() + 4)
		heart.centered = false
		hearts.push_back(heart)
		add_child(heart)
	
func take_damage():
	hearts[heart_index].texture = preload("res://assets/sprites/heart_out.tres")
	heart_index += 1

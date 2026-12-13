extends Control

func _ready():
	$"Play".connect("pressed", func(): get_tree().change_scene_to_file("res://scenes/game.tscn"))
	$"Settings".connect("pressed", func(): get_tree().change_scene_to_file("res://scenes/game.tscn"))

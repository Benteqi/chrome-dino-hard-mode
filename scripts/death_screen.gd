extends Control

var score := 0

func _process(delta: float):
	score += Globals.game_speed * delta

func _ready():
	visible = false
	SignalBus.connect("player_died", show_screen)
	$"Menu".connect("pressed", restart)
 
func show_screen():
	$"Score".text = "Score: " + str(score)
	Globals.high_score = max(score, Globals.high_score)
	$"Highscore".text = "High score: " + str( Globals.high_score)
	visible = true

func restart():
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
	Globals.game_speed = 480
	Globals.player_alive = true

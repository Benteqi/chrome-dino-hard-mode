extends Label

@export var target_speed = Globals.game_speed * 5

func _ready():
	SignalBus.connect("speed_up", change_speed)
	change_speed(Globals.game_speed)
	
func change_speed(new_speed):
	text = "Speed: " + str(int(new_speed * 100.0 / target_speed)) + "%"

extends Node
var player: AudioStreamPlayer

func _ready() -> void:
	player = AudioStreamPlayer.new()
	add_child(player)
	player.max_polyphony = 32
	SignalBus.connect("speed_up", func(_i: int): play_track("speed_up"))
	SignalBus.connect("player_damaged", func(): play_track("player_hit"))


func play_track(track_name : String):
	player.stream = load("res://assets/sounds/" + track_name + ".wav")
	player.play()

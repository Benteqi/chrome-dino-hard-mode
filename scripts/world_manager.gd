extends Node2D

@export var tile_scene : PackedScene
@export var camera : Camera2D
@export var cactus_scene_list : Array[PackedScene]
@export var bird_scene_list : Array[PackedScene]

@onready var initial_speed := Globals.game_speed
var speed_up_counter := 0

var tile_count := 0
var tiles : Array[Node2D] = []

func spawn_cactus(t_pos : Vector2):
	var cactus := cactus_scene_list[randi_range(0,1)].instantiate()
	cactus.position = t_pos 
	add_child(cactus)

func spawn_bird(t_pos:Vector2):
	var bird := bird_scene_list[0].instantiate()
	bird.position = t_pos + Vector2(Globals.screen_size.x / 32, -240)
	add_child(bird)

var next_mod_cactus = 2
var next_mod_bird = 5


func spawn_tile():
	var tile := tile_scene.instantiate()
	tile_count += 1
	tile.position.x = Globals.screen_size.x / 16 * (tile_count - 1)
	add_child(tile)
	tiles.push_back(tile)
	if tile_count % 8 == 2 && tile_count > 8:
		spawn_cactus(tile.position)
		next_mod_cactus = randi_range(2, 4)
	if tile_count % 8 == 5:
		spawn_bird(tile.position)
		next_mod_bird = randi_range(5,6)
	
func _ready(): 
	for i in range(18):
		spawn_tile()
		
func _process(delta : float):
	if camera.position.x + Globals.screen_size.x / 2 > Globals.screen_size.x / 16 * tile_count:
		spawn_tile()
	if tiles[0].position.x < camera.position.x - Globals.screen_size.x * 0.6:
		tiles[0].queue_free()
		tiles.pop_front()
	@warning_ignore("narrowing_conversion")
	speed_up_counter += Globals.game_speed * delta
	if speed_up_counter > 2000:
		speed_up_counter = 0
		speed_up()

func speed_up():
	if Globals.game_speed >= initial_speed * 5.5:
		return
	@warning_ignore("narrowing_conversion")
	Globals.game_speed += initial_speed * 0.25
	SignalBus.emit_signal("speed_up", Globals.game_speed)

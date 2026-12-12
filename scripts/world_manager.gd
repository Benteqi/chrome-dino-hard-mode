extends Node2D

@export var tile_scene : PackedScene
@export var camera : Camera2D

var tile_count := 0
var tiles : Array[Node2D] = []

func spawn_tile():
	var tile := tile_scene.instantiate()
	tile_count += 1
	tile.position.x = Globals.screen_size.x / 16 * tile_count
	add_child(tile)
	tiles.push_back(tile)
	
	
func _ready(): 
	for i in range(16):
		spawn_tile()
		
func _process(_delta : float):
	if camera.position.x + Globals.screen_size.x / 2 > Globals.screen_size.x / 16 * tile_count:
		spawn_tile()
	if tiles[0].position.x < camera.position.x - Globals.screen_size.x * 0.6:
		tiles[0].queue_free()
		tiles.pop_front()

extends Node2D

@export var tile_scene : PackedScene
@export var camera : Camera2D
@export var cactus_scene_list : Array[PackedScene]

var tile_count := 0
var tiles : Array[Node2D] = []

func spawn_tile():
	var tile := tile_scene.instantiate()
	tile_count += 1
	tile.position.x = Globals.screen_size.x / 16 * (tile_count - 1)
	add_child(tile)
	tiles.push_back(tile)
	if tile_count % 8 == 2:
		var cactus := cactus_scene_list[0].instantiate()
		cactus.position = tile.position
		add_child(cactus)
	
	
func _ready(): 
	for i in range(18):
		spawn_tile()
		
func _process(_delta : float):
	if camera.position.x + Globals.screen_size.x / 2 > Globals.screen_size.x / 16 * tile_count:
		spawn_tile()
	if tiles[0].position.x < camera.position.x - Globals.screen_size.x * 0.6:
		tiles[0].queue_free()
		tiles.pop_front()

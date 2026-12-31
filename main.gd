extends Node2D



func _ready():
	var tiles = $TileMapLayer
	var noise := FastNoiseLite.new()
	noise.noise_type = FastNoiseLite.TYPE_PERLIN
	noise.seed = randi_range(1,4)
	for chunkx in range(10):
		for chunky in range(10):
			var noisetilevalue = noise.get_noise_2d(chunkx,chunky)
			print(noise.get_noise_2d(chunkx,chunky))
			tiles.set_cell(Vector2i(chunkx,chunky),0,Vector2i(randi_range(0,1),0),0)

func _process(_delta: float):
	pass

func makeMap():
	pass

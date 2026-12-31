extends Node2D



func _ready():
	var tiles = $TileMapLayer
	var noise := FastNoiseLite.new()
	noise.noise_type = FastNoiseLite.TYPE_PERLIN
	noise.seed = randi_range(1,100)
	for tilex in range(10):
		for tiley in range(10):
			var noisetilevalue = (noise.get_noise_2d(tilex,tiley))*100
			if tilex>1:
				tilex=1
			elif tilex<0:
				tilex=0
			if tiley>1:
				tiley=1
			elif tiley<0:
				tiley=0
			print(noisetilevalue)
			tiles.set_cell(Vector2i(tilex,tiley),0,Vector2i(noisetilevalue,0),0)

func _process(_delta: float):
	pass

func makeMap():
	pass

class_name HousingLayerOverlay

extends Node2D













var _oe521e059: Callable


var grid_shown: bool = false


var dim_layers: bool = true


var pieces: Array = []


var layer: int = -1


var active: bool = false






const _o5c14e4b2: Color = Color(1.0, 1.0, 1.0, 0.14)


const _o83dfdab0: Color = Color(0.0, 0.0, 0.0, 0.4)


const _o6b2446a8: int = 98






func _ready() -> void :
	z_index = _o6b2446a8






func refresh(house_pieces: Array, build_layer: int, build_mode: bool) -> void :
	pieces = house_pieces
	layer = build_layer
	active = build_mode

	queue_redraw()




func _o629e0bde(on_layer: int) -> Dictionary:
	var tiles: Dictionary = {}

	for piece in pieces:
		if int(piece.layer) != on_layer:
			continue

		var footprint: Rect2i = HousingBuildTools.footprint(piece, _oe521e059)

		for x in range(footprint.position.x, footprint.end.x):
			for y in range(footprint.position.y, footprint.end.y):
				tiles[Vector2i(x, y)] = true

	return tiles


func draw_grid() -> void :
	var area: Rect2i = BuildController._ob37571df
	var size: int = MapParser.tile_size

	for x in range(area.position.x, area.end.x + 1):
		draw_line(Vector2(x * size, area.position.y * size), Vector2(x * size, area.end.y * size), _o5c14e4b2)

	for y in range(area.position.y, area.end.y + 1):
		draw_line(Vector2(area.position.x * size, y * size), Vector2(area.end.x * size, y * size), _o5c14e4b2)


func draw_dimmed_layers() -> void :
	var bright: Dictionary = _o629e0bde(layer)
	var shaded: Dictionary = {}
	var size: int = MapParser.tile_size

	for piece in pieces:
		if int(piece.layer) == layer:
			continue

		var footprint: Rect2i = HousingBuildTools.footprint(piece, _oe521e059)

		for x in range(footprint.position.x, footprint.end.x):
			for y in range(footprint.position.y, footprint.end.y):
				var tile: Vector2i = Vector2i(x, y)

				if bright.has(tile) or shaded.has(tile):
					continue

				shaded[tile] = true

				draw_rect(Rect2(Vector2(tile * size), Vector2(size, size)), _o83dfdab0)


func _draw() -> void :
	if not active:
		return

	if dim_layers and layer >= 0:
		draw_dimmed_layers()

	if grid_shown:
		draw_grid()

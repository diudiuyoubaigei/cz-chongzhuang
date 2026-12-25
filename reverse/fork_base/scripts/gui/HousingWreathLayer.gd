class_name HousingWreathLayer

extends Node2D













var _oe521e059: Callable


var decorated: bool = false


var doorways: Array[Vector2i] = []


var _odeba555d: Texture2D = preload("res://images/sprites/decorations/winterlight_door_wreath.png")






const _ode26c881: Vector2 = Vector2(1, -7)


const _o3f4a5fde: String = "doorway"






func _ready() -> void :
	z_index = MapParser._of20ac658




func _o17d1c1ec(value: bool) -> void :
	decorated = value

	queue_redraw()




func refresh(pieces: Array) -> void :
	doorways = _o05dfd90a(pieces, Utils.piece_definitions, _oe521e059)

	queue_redraw()


func clear() -> void :
	decorated = false
	doorways.clear()

	queue_redraw()







static func _o05dfd90a(pieces: Array, definitions: Dictionary, footprint_of: Callable) -> Array[Vector2i]:
	var structures: Dictionary = {}
	var openings: Array[Vector2i] = []

	for piece in pieces:
		var definition: Dictionary = definitions.get(str(piece.key), {})


		if HousingBuildTools.get_plane(definition) != Enums.AutotilePlane.Structure:
			continue

		var footprint: Rect2i = HousingBuildTools.footprint(piece, footprint_of)

		for x in range(footprint.position.x, footprint.end.x):
			for y in range(footprint.position.y, footprint.end.y):
				structures[Vector2i(x, y)] = true

		if _o7f92340e(definition):
			openings.append(footprint.position)

	var found: Array[Vector2i] = []

	for cell in openings:
		if _o3ea3baea(structures, cell):
			found.append(cell)

	return found




static func _o7f92340e(definition: Dictionary) -> bool:
	return HousingBuildTools._o0164c0e4(definition) == Autotile._oebac6539 or str(definition.get("type", "")) == _o3f4a5fde






static func _o3ea3baea(structures: Dictionary, cell: Vector2i) -> bool:

	if structures.has(cell + Vector2i.LEFT) or structures.has(cell + Vector2i.RIGHT):
		return true


	return not structures.has(cell + Vector2i.UP) and not structures.has(cell + Vector2i.DOWN)


func _draw() -> void :
	if not decorated:
		return

	for cell in doorways:
		draw_texture(_odeba555d, Vector2(cell * MapParser.tile_size) + _ode26c881)

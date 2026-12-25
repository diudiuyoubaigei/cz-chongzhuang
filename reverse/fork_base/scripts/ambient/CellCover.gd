class_name CellCover

extends RefCounted










var taken: Array[Dictionary] = []



var taken_map: Node
var _od219b740: Rect2i = Rect2i()
var _of52a5282: bool = false
var _o75dfb64d: String = ""
var _o8ac46743: Rect2i = Rect2i()












func take(_0: Node, _1: Rect2i, _2: bool = false, _3: String = "", _4: Rect2i = Rect2i()) -> void :
	taken_map = _0
	_od219b740 = _1
	_of52a5282 = _2
	_o75dfb64d = _3
	_o8ac46743 = _4

	_ofc6bdf27()




func _ofa7a9a58() -> void :

	if _of52a5282:
		return

	_ofc6bdf27()


func _ofc6bdf27() -> void :

	if taken_map == null or not is_instance_valid(taken_map):
		return

	var _5: Array[TileMapLayer] = get_layers(taken_map)

	for _6 in range(_od219b740.position.x, _od219b740.end.x):
		for _7 in range(_od219b740.position.y, _od219b740.end.y):
			var _8: Vector2i = Vector2i(_6, _7)


			for _9 in range(_5.size() - 1, 0, -1):
				var _10: TileMapLayer = _5[_9]

				if _10.get_cell_source_id(_8) == -1 or not _o8d3fe2a7(_10, _8, _o75dfb64d, _o8ac46743):
					continue

				var _11: Dictionary = {
					"layer": _10, 
					"cell": _8, 
					"source": _10.get_cell_source_id(_8), 
					"coords": _10.get_cell_atlas_coords(_8), 
					"alternative": _10.get_cell_alternative_tile(_8)
				}
				var _12: int = taken.find_custom( func(_15: Dictionary) -> bool: return _15.layer == _10 and _15.cell == _8)


				if _12 >= 0:
					taken[_12] = _11
				else:
					taken.append(_11)

				_10.erase_cell(_8)

				if _of52a5282:
					break




func has_cell(_16: Vector2i) -> bool:
	return taken.any( func(_18: Dictionary) -> bool: return _18.cell == _16)


func give_back() -> void :
	for _19 in taken:
		var _20: TileMapLayer = _19.layer

		if not is_instance_valid(_20) or _20.get_cell_source_id(_19.cell) != -1:
			continue

		_20.set_cell(_19.cell, _19.source, _19.coords, _19.alternative)

	taken.clear()







static func _o8d3fe2a7(_21: TileMapLayer, _22: Vector2i, _23: String, _24: Rect2i = Rect2i()) -> bool:
	if _23.is_empty():
		return true

	var _25: TileSetAtlasSource = _21.tile_set.get_source(_21.get_cell_source_id(_22)) as TileSetAtlasSource

	if _25 == null or _25.texture == null or _25.texture.resource_path.get_file() != _23:
		return false

	return not _24.has_area() or _24.has_point(_21.get_cell_atlas_coords(_22))




static func get_layers(_26: Node) -> Array[TileMapLayer]:
	var _27: Array[TileMapLayer] = []

	for _28 in _26.get_children():
		if _28 is TileMapLayer:
			_27.append(_28)

	return _27

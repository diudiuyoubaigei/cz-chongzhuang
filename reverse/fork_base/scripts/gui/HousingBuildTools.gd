class_name HousingBuildTools

extends RefCounted











static var kit_keys: Dictionary = {}






const _o0e79df1f: int = 0


const _o4841e184: int = 1


const _o0656d740: Array[String] = ["wall", "corner", "doorway"]


const _o48ccff7d: Dictionary = {"ground": Autotile._o7660d8ed, "wall": Autotile.KIND_WALL, "corner": Autotile.KIND_WALL, "doorway": Autotile._oebac6539}


const _o8409b231: Dictionary = {"wooden": "oak", "wooden_light": "oak_light"}


const _oa0a8cba7: String = "wooden_"


const _o77364d73: String = "_wood"


const _off1f1f4d: Dictionary = {Autotile._o7660d8ed: "_cobble", Autotile.KIND_WALL: "_timber", Autotile._oe9be5d8d: "_timber"}


const _o0fe7e59c: String = "_timber"


const _o32596e1f: String = "_cobble"


const _o56fc413a: String = "_light"


const _o35a56031: Array[String] = [Autotile._o7660d8ed, Autotile.KIND_WALL, Autotile._oebac6539, Autotile._oe9be5d8d]


const _o363c5978: String = "oak"












static func _ob8c14ab9(start: Vector2i, end: Vector2i, step: Vector2i, outline: bool) -> Array[Vector2i]:
	var tiles: Array[Vector2i] = []
	var step_x: int = maxi(step.x, 1) * (1 if end.x >= start.x else -1)
	var step_y: int = maxi(step.y, 1) * (1 if end.y >= start.y else -1)
	var columns: int = absi(end.x - start.x) / absi(step_x) + 1
	var rows: int = absi(end.y - start.y) / absi(step_y) + 1

	for row in rows:
		for column in columns:
			var edge: bool = row == 0 or column == 0 or row == rows - 1 or column == columns - 1

			if outline and not edge:
				continue

			tiles.append(Vector2i(start.x + column * step_x, start.y + row * step_y))

	return tiles







static func _o987bcdbf(definition: Dictionary, current: int) -> int:
	var kind: String = _o0164c0e4(definition)
	var type: String = str(definition.get("type", ""))


	if not kind.is_empty():
		return _o08c8eeff(kind)

	if type == "ground":
		return _o0e79df1f

	if type in _o0656d740:
		return _o4841e184

	return current





static func footprint(piece: Dictionary, size_of: Callable) -> Rect2i:
	return Rect2i(Vector2i(int(piece.x), int(piece.y)), size_of.call(str(piece.key)))










static func _od402af5c(pieces: Array, tile: Vector2i, size_of: Callable, layer: int = -1) -> Dictionary:
	var found: Dictionary = {}
	var found_rank: int = -1

	for piece in pieces:
		if layer >= 0 and int(piece.layer) != layer:
			continue

		var rank: int = _o4f7b4348(piece, tile, size_of)

		if rank > found_rank:
			found = piece
			found_rank = rank

	return found








static func _o4f7b4348(piece: Dictionary, tile: Vector2i, size_of: Callable) -> int:
	var area: Rect2i = footprint(piece, size_of)

	if area.has_point(tile):
		return int(piece.layer) * 2 + 1

	if area.has_point(tile + Vector2i.DOWN) and _ode1bf8c3(Utils.piece_definitions.get(str(piece.key), {})):
		return int(piece.layer) * 2

	return -1




static func _ode1bf8c3(definition: Dictionary) -> bool:
	var kind: String = _o0164c0e4(definition)

	return not kind.is_empty() and Autotile.get_plane(kind) == Enums.AutotilePlane.Structure












static func _o4a5539ae(pieces: Array, tile: Vector2i, key: String, size_of: Callable) -> Dictionary:
	var wanted: Dictionary = Utils.piece_definitions.get(key, {})
	var found: Dictionary = {}
	var found_rank: int = -1

	for piece in pieces:
		var rank: int = _o4f7b4348(piece, tile, size_of)

		if rank <= found_rank:
			continue

		if not _oe655b9b9(Utils.piece_definitions.get(str(piece.key), {}), str(piece.key), wanted, key):
			continue

		found = piece
		found_rank = rank

	return found










static func _oe655b9b9(built: Dictionary, built_key: String, wanted: Dictionary, wanted_key: String) -> bool:
	if built.is_empty() or wanted.is_empty() or built_key == wanted_key:
		return false

	var wanted_kind: String = _o0164c0e4(wanted)

	if wanted_kind.is_empty():
		return false

	return get_plane(built) == Autotile.get_plane(wanted_kind)






static func _ob6a12b19(definition: Dictionary, count: int) -> Array[Dictionary]:
	var totals: Array[Dictionary] = []

	for required_material in definition.get("materials", []):
		totals.append({"key": str(required_material.key), "count": int(required_material.count) * count})

	return totals







static func _o0f7fb0b1(definition: Dictionary) -> bool:
	return not definition.is_empty() and _o0164c0e4(definition).is_empty()




static func _o0164c0e4(definition: Dictionary) -> String:
	return Autotile.get_kind(str(definition.get("material", "")), Utils._ob58b19fc)





static func get_plane(definition: Dictionary) -> int:
	var kind: String = _o0164c0e4(definition)

	if not kind.is_empty():
		return Autotile.get_plane(kind)

	return Enums.AutotilePlane.Structure if str(definition.get("type", "")) in _o0656d740 else Enums.AutotilePlane.Ground





static func _o991e6ee2(definition: Dictionary) -> String:
	var family: String = str(definition.get("family", ""))
	var kind: String = str(_o48ccff7d.get(str(definition.get("type", "")), ""))

	if family.is_empty() or kind.is_empty():
		return ""

	return get_kit_key(_od7dda4dd(family, kind) + "_" + kind)







static func _od7dda4dd(family: String, kind: String) -> String:
	if _o8409b231.has(family):
		return _o8409b231[family]

	if family.begins_with(_oa0a8cba7):
		return family.trim_prefix(_oa0a8cba7)

	if not family.ends_with(_o77364d73):
		return family

	var colourway: String = family.trim_suffix(_o77364d73)

	return colourway + _off1f1f4d[kind] if _off1f1f4d.has(kind) else _o363c5978





static func _ocb49ed15(definition: Dictionary) -> String:
	var kind: String = _o0164c0e4(definition)

	if kind != Autotile.KIND_WALL and kind != Autotile._oe9be5d8d:
		return ""

	var colourway: String = _o363c5978 if _o7c18207d(definition) else _o5fae910e(definition)

	return get_kit_key(colourway + "_" + Autotile._oebac6539)





static func _o5fae910e(definition: Dictionary) -> String:
	return str(definition.get("material", "")).trim_suffix("_" + _o0164c0e4(definition))





static func _o7c18207d(definition: Dictionary) -> bool:
	var colourway: String = _o5fae910e(definition)

	return colourway.ends_with(_o0fe7e59c) or colourway.ends_with(_o32596e1f)




static func _o8ee751e9(definition: Dictionary) -> bool:
	return _o5fae910e(definition).trim_suffix(_o0fe7e59c).trim_suffix(_o32596e1f).ends_with(_o56fc413a)





static func _o49611187(definition: Dictionary) -> String:
	return _o5fae910e(definition).trim_suffix(_o0fe7e59c).trim_suffix(_o32596e1f).trim_suffix(_o56fc413a)





static func _o02e5a636() -> Dictionary:
	var collected: Dictionary = {}

	for key in Utils.piece_definitions:
		var definition: Dictionary = Utils.piece_definitions[key]

		if _o0164c0e4(definition).is_empty() or _o8ee751e9(definition) or _o7c18207d(definition):
			continue

		var kit_material: String = _o49611187(definition)
		var level: int = int(definition.get("level", 1))

		if collected.has(kit_material):
			collected[kit_material].level = mini(collected[kit_material].level, level)
			continue

		collected[kit_material] = {"level": level, "icon_key": get_kit_key(kit_material + "_" + Autotile.KIND_WALL)}

	return collected








static func _ob538e1e9(kit_material: String, light: bool, timbered: bool) -> Array:
	var keys: Array = []

	for kind in _o35a56031:
		var key: String = get_kit_key(_o0a5adf50(kit_material, light, timbered, kind) + "_" + kind)

		if not key.is_empty():
			keys.append(key)

	return keys








static func _o0a5adf50(kit_material: String, light: bool, timbered: bool, kind: String) -> String:
	if timbered and kind == Autotile._oebac6539:
		return _o363c5978

	var colourway: String = kit_material + (_o56fc413a if light else "")

	if not timbered:
		return colourway

	return colourway + (_o32596e1f if kind == Autotile._o7660d8ed else _o0fe7e59c)






static func _occf3213c(kit_material: String, light: bool, timbered: bool) -> bool:
	return not get_kit_key(_o0a5adf50(kit_material, light, timbered, Autotile.KIND_WALL) + "_" + Autotile.KIND_WALL).is_empty()




static func get_kit_key(material_key: String) -> String:
	if kit_keys.is_empty():
		for key in Utils.piece_definitions:
			var piece_material: String = str(Utils.piece_definitions[key].get("material", ""))

			if not piece_material.is_empty() and not kit_keys.has(piece_material):
				kit_keys[piece_material] = key

	return str(kit_keys.get(material_key, ""))




static func _o08c8eeff(kind: String) -> int:
	return _o0e79df1f if Autotile.get_plane(kind) == Enums.AutotilePlane.Ground else _o4841e184

class_name ShowcasePack

extends RefCounted



















static var stored: Dictionary = {}



static var _o77d2d18f: String = _o872872c7
static var _ocaa6bfbf: String = _o62aab50d






const _o62aab50d: String = "res://data/showcase_regions.json"


const _o872872c7: String = "res://data/showcase.json"


const _o03fcb6b6: String = "missing"
const _od0444911: String = "damaged"
const _odff0ce37: String = "built for another tileset"


const CACHE_DEFINITION: String = "showcase_definition"
const CACHE_REGIONS: String = "showcase_regions"


const _o788ea8c0: String = "resource"
const _oaa3200a3: String = "npc"


const _of14cca1a: int = 4294967295










static func read(_0: String = _o62aab50d) -> Dictionary:
	var _1: Dictionary = _o6174f708(_0)


	if not _o38d6f46e(_1.get("version")) or typeof(_1.get("regions")) != TYPE_DICTIONARY:
		return {}

	_1.version = int(_1.version)

	return _1




static func _o914d051a() -> Dictionary:
	var _2: Dictionary = _o6174f708(_o77d2d18f)
	var _3: Dictionary = read(_ocaa6bfbf)

	if not _o53a53363(_2, _3):
		return {}

	return {definition = _2, pack = _3}






static func _o6174f708(_4: String) -> Dictionary:
	if not FileAccess.file_exists(_4):
		return {}

	return _o99172669(FileAccess.get_file_as_string(_4))





static func _o99172669(_5: String) -> Dictionary:
	var _6: JSON = JSON.new()

	if _6.parse(_5) != OK or typeof(_6.data) != TYPE_DICTIONARY:
		return {}

	return _6.data


static func _o77deb10e() -> bool:
	return FileAccess.file_exists(_o77d2d18f) and FileAccess.file_exists(_ocaa6bfbf)





static func _o322db422(_7: Dictionary) -> bool:
	return not _o9cc6b257(_7) and _o914d051a().is_empty()




static func _o9cc6b257(_8: Dictionary) -> bool:
	var _9: Variant = _8.get(CACHE_DEFINITION)
	var _10: Variant = _8.get(CACHE_REGIONS)

	return typeof(_9) == TYPE_DICTIONARY and typeof(_10) == TYPE_DICTIONARY and _o53a53363(_9, _10)






static func _o83da8fc8(_11: Dictionary, _12: int) -> String:

	if _11.get(CACHE_DEFINITION) == null and _11.get(CACHE_REGIONS) == null:
		return _o03fcb6b6

	if not _o9cc6b257(_11):
		return _od0444911


	if not _o5e0cee79(int(_11[CACHE_REGIONS].version), _12):
		return _odff0ce37

	return ""







static func _o252d0905(_13: Dictionary) -> Array[Dictionary]:
	var _14: Array[Dictionary] = []
	var _15: Variant = _13.get("fixtures", [])


	if typeof(_15) != TYPE_ARRAY:
		Log.warning("The showcase fixtures are not a list; standing none.", "Showcase")
		return _14

	for _16 in _15:

		if not _o72a83f38(_16):
			Log.warning("Skipped a malformed showcase fixture: %s" % str(_16), "Showcase")
			continue

		_14.append({"kind": _16.kind, "key": _16.key, "x": int(_16.x), "y": int(_16.y), "variety": int(_16.get("variety", 0))})

	return _14


static func _o72a83f38(_17: Variant) -> bool:
	if typeof(_17) != TYPE_DICTIONARY:
		return false

	if _17.get("kind") not in [_o788ea8c0, _oaa3200a3] or typeof(_17.get("key")) != TYPE_STRING:
		return false

	return typeof(_17.get("x")) in [TYPE_INT, TYPE_FLOAT] and typeof(_17.get("y")) in [TYPE_INT, TYPE_FLOAT] and typeof(_17.get("variety", 0)) in [TYPE_INT, TYPE_FLOAT]






static func _ofa736899(_18: IncomingPacket, _19: Dictionary) -> void :
	for _20 in [CACHE_DEFINITION, CACHE_REGIONS]:
		var _21: Dictionary = _o99172669(_18.read_long_string())


		if _21.is_empty():
			Log.warning("No usable %s in the showcase update; keeping the previous copy." % _20, "Showcase")
			continue

		_19[_20] = _21




static func _oe2d220f0(_22: Dictionary) -> void :
	stored = {CACHE_DEFINITION: _22.get(CACHE_DEFINITION), CACHE_REGIONS: _22.get(CACHE_REGIONS)}







static func _o6f71c758(_23: Dictionary, _24: int) -> Dictionary:
	if not _o83da8fc8(_23, _24).is_empty():
		return {}

	var _25: Dictionary = _23[CACHE_REGIONS]

	_25.version = int(_25.version)

	return {definition = _23[CACHE_DEFINITION], pack = _25}







static func choose(_26: Dictionary, _27: int) -> Dictionary:
	var _28: Dictionary = _o6f71c758(_26, _27)

	if not _28.is_empty():
		return _28

	var _29: String = _o83da8fc8(_26, _27)
	var _30: Dictionary = _o914d051a()

	if _30.is_empty():
		Log.warning("No usable login showcase (stored copy %s, no usable shipped copy); keeping the login picture." % _29, "Showcase")
	elif _29 != _o03fcb6b6:
		Log.warning("The stored showcase is %s; using the shipped copy." % _29, "Showcase")

	return _30






static func _o53a53363(_31: Dictionary, _32: Dictionary) -> bool:
	if not _o39306c34(_31) or not _o38d6f46e(_32.get("version")) or typeof(_32.get("regions")) != TYPE_DICTIONARY:
		return false

	for _33 in _oc8800961(_oa8559d32(_31)):
		if not _o7661959b(_32.regions.get(str(_33))):
			return false

	return true




static func _o39306c34(_34: Dictionary) -> bool:
	var _35: Variant = _34.get("box")
	var _36: Variant = _34.get("waypoints")

	if typeof(_35) != TYPE_DICTIONARY or typeof(_36) != TYPE_ARRAY or _36.is_empty():
		return false

	for _37 in ["x", "y", "width", "height"]:
		if not _o38d6f46e(_35.get(_37)):
			return false

	if _35.width <= 0 or _35.height <= 0:
		return false

	for _38 in _36:
		if typeof(_38) != TYPE_DICTIONARY or not _o38d6f46e(_38.get("x")) or not _o38d6f46e(_38.get("y")):
			return false

	return true




static func _o7661959b(_39: Variant) -> bool:
	if typeof(_39) != TYPE_DICTIONARY:
		return false

	return typeof(_39.get("c")) == TYPE_BOOL and _o38d6f46e(_39.get("s")) and typeof(_39.get("d")) == TYPE_STRING


static func _o38d6f46e(_40: Variant) -> bool:
	return typeof(_40) in [TYPE_INT, TYPE_FLOAT]




static func _oa8559d32(_41: Dictionary) -> Rect2i:
	var _42: Dictionary = _41.box

	return Rect2i(int(_42.x), int(_42.y), int(_42.width), int(_42.height))





static func _o5e0cee79(_43: int, _44: int) -> bool:

	return (_43 & _of14cca1a) == (_44 & _of14cca1a)






static func is_tileset_match(_45: int, _46: int) -> bool:
	var _47: bool = _o5e0cee79(_45, _46)


	if not _47:
		Log.warning("Showcase regions were exported for tileset %d, the client has %d." % [_45 & _of14cca1a, _46 & _of14cca1a], "Showcase")

	return _47








static func fill(_48: Map, _49: Dictionary, _50: int) -> void :
	var _51: int = int(_49.get("version", 0))


	if not _49.is_empty():
		is_tileset_match(_51, _50)


	if _48.cache_data.version != _51:
		_48._o0abb2599 = {}
		_48.cache_data.regions.dynamic = {}
		_48.cache_data.version = _51

	var _52: Dictionary = _48._o3834af92(_49.get("regions", {}))

	for _53 in _52:

		if _48._o0abb2599.has(_53):
			continue

		var _54: Dictionary = _52[_53]

		_48.store_region_blob(_53, _54.c, _54.d, _54.s)




static func _oc8800961(_55: Rect2i) -> Dictionary:
	var _56: Dictionary = {}
	var _57: Vector2i = MapParser._o6155686d(MapParser._o13d780bb(_55.position))
	var _58: Vector2i = MapParser._o6155686d(MapParser._o13d780bb(_55.end - Vector2i.ONE))

	for _59 in range(_57.y, _58.y + 1):
		for _60 in range(_57.x, _58.x + 1):
			_56[_60 + _59 * MapParser.side_length] = true

	return _56

extends Node2D













var _o9b9a480f: Dictionary = {}



var emissive_tiles_by_id: Dictionary = {}






var _o0f0c900b: Material = load("res://shaders/emission.tres")




var _o28c76ce8: Dictionary = {}



var emissive_enabled: bool = true








var tile_set_resource: TileSet = null



var _oa37b476e: bool = false


var _o07055e6a: bool = false


var tile_set: TileSet:
	get:
		ensure_tile_set()
		return tile_set_resource


var _od6ea9f75: int:
	get:
		ensure_tile_set()
		return tile_set_resource.get_source_count()



var _o48ac90f8: int = 0








var tile_size: int:
	get:
		ensure_tile_set()
		return _o55f2d073


var _o529613d4: Vector2i:
	get:
		ensure_tile_set()
		return _od930395f


var _o9a6d76b2: int:
	get:
		ensure_tile_set()
		return _o4a7c3a11


var division_size: int:
	get:
		ensure_tile_set()
		return map_division_size



var side_length: int:
	get:
		ensure_tile_set()
		return _o2c94fca3



var _oaba2c032: int:
	get:
		ensure_tile_set()
		return _o2ade4c13


var width: int:
	get:
		ensure_tile_set()
		return map_width


var height: int:
	get:
		ensure_tile_set()
		return _o79490e5a


var _o55f2d073: int = 16
var _od930395f: Vector2i = Vector2i(8, 8)
var _o4a7c3a11: int = 8
var map_width: int = 0
var _o79490e5a: int = 0
var map_division_size: int = 24
var _o2c94fca3: int = 0
var _o2ade4c13: int = 0



var regions: Array[int] = []







var tile_atlas: PackedInt32Array = PackedInt32Array()





var tile_class: PackedByteArray = PackedByteArray()


var _od181541e: PackedByteArray = PackedByteArray()


var _o40ab3c8a: PackedStringArray = PackedStringArray()



var collision_stamp_source_id: int = -1
var _o4061108d: Vector2i = Vector2i.ZERO








const _oa8d5e10d: int = 1


const _o41c88423: int = 2


const _obb592438: int = 4


const _o0b2856e7: int = 8


const _oa866cf40: int = 16


const _o1e3a7e01: int = 32


const _oa6a797aa: int = 64


const _o170e8c64: int = _oa8d5e10d | _o41c88423 | _obb592438



const _of20ac658: int = 4





const _o3138de52: int = 1




const _o59d04feb: Dictionary = {}





const _oa51891c1: float = 0.3


const _o755f844d: String = "#cone"




const _oc491920d: String = "res://map/tileset.tres"









const _oe19bfd12: Array[String] = [
	"map_version", "map_size", "map_division_size", 
	"map_tile_class", "map_tile_sound", "map_sound_names", "map_collision_stamp", "map_emissive"
]






func _ready() -> void :



	pass















func ensure_tile_set() -> void :
	if _oa37b476e:
		return



	_oa37b476e = true

	var _0: int = Time.get_ticks_usec()



	if _o07055e6a:
		tile_set_resource = ResourceLoader.load_threaded_get(_oc491920d)


	if tile_set_resource == null:
		tile_set_resource = load(_oc491920d)




	if tile_set_resource.tile_size.x != tile_size:
		Log.error("Tileset tile size %d does not match map data %d." % [tile_set_resource.tile_size.x, tile_size], "MapParser")

	_o90e8a91a()

	Log.debug("Tileset loaded in %d ms." % [(Time.get_ticks_usec() - _0) / 1000], "MapParser")



func _o114c7a5b() -> void :
	ensure_tile_set()




func _o6e46b133() -> void :

	if _oa37b476e or _o07055e6a:
		return

	var _1: int = ResourceLoader.load_threaded_request(_oc491920d)


	if _1 != OK:
		Log.warning("Could not begin loading the tileset in the background (error %d)." % _1, "MapParser")
		return

	_o07055e6a = true




func _o4f52d528() -> bool:

	if _oa37b476e or not _o07055e6a:
		return true

	return ResourceLoader.load_threaded_get_status(_oc491920d) != ResourceLoader.THREAD_LOAD_IN_PROGRESS







func _o90e8a91a() -> void :
	verify_map_properties()

	_o55f2d073 = tile_set_resource.tile_size.x
	_o4a7c3a11 = _o55f2d073 / 2
	_od930395f = Vector2i(_o4a7c3a11, _o4a7c3a11)

	map_width = tile_set_resource.map_size.x
	_o79490e5a = tile_set_resource.map_size.y
	map_division_size = tile_set_resource.map_division_size
	_o48ac90f8 = tile_set_resource.map_version

	_o2c94fca3 = map_width / map_division_size
	_o2ade4c13 = _o79490e5a / map_division_size

	tile_class = tile_set_resource.map_tile_class
	_od181541e = tile_set_resource.map_tile_sound
	_o9b9a480f = tile_set_resource.map_emissive


	_o40ab3c8a = PackedStringArray([""])
	_o40ab3c8a.append_array(tile_set_resource.map_sound_names)

	regions.clear()

	for _2 in _o2c94fca3 * _o2ade4c13:
		regions.append(_2)

	_oaafd9b5f()
	_o2a068525()
	_o06372c45()
	_oe12dc6ad()

	if tile_class.is_empty():
		Log.error("The tileset carries no tile classification; every tile will read as plain.", "MapParser")

	if not _o68773a74(_oa6a797aa):
		Log.error("The tileset classifies no water; fishing casts and hull occupancy will refuse every cell.", "MapParser")






func verify_map_properties() -> void :
	for _3 in _oe19bfd12:
		if not _o83107556(tile_set_resource.get(_3)):
			Log.error("The tileset property \"%s\" is empty; the bake is incomplete." % _3, "MapParser")





func _o83107556(_4: Variant) -> bool:
	match typeof(_4):
		TYPE_INT:
			return _4 != 0
		TYPE_VECTOR2I:
			return _4 != Vector2i.ZERO
		TYPE_VECTOR3I:

			return _4.x >= 0
		TYPE_DICTIONARY, TYPE_PACKED_BYTE_ARRAY, TYPE_PACKED_STRING_ARRAY:
			return not _4.is_empty()

	return false









func _oaafd9b5f() -> void :
	tile_atlas.clear()

	var _5: int = tile_set_resource.get_source_count()

	if _5 == 0:
		Log.error("The tileset carries no atlas sources; tile ids cannot be resolved.", "MapParser")
		return

	var _6: Array[Vector2i] = []
	var _7: int = 0

	for _8 in _5:
		var _9: Vector2i = _o30a065ee(_8).get_atlas_grid_size()

		_6.append(_9)
		_7 += _9.x * _9.y

	tile_atlas.resize(_7)

	var _10: int = 0

	for _11 in _5:
		var _12: Vector2i = _6[_11]
		var _13: int = tile_set_resource.get_source_id(_11)

		for _14 in _12.x * _12.y:
			@warning_ignore("integer_division")
			var _15: int = _14 / _12.x

			tile_atlas[_10 + _14] = (_13 << 24) | (_15 << 12) | (_14 % _12.x)

		_10 += _12.x * _12.y





func _o30a065ee(_16: int) -> TileSetAtlasSource:
	return tile_set_resource.get_source(tile_set_resource.get_source_id(_16)) as TileSetAtlasSource





func _o2a068525() -> void :
	collision_stamp_source_id = -1

	var _17: Vector3i = tile_set_resource.map_collision_stamp

	if _17.x < 0:
		Log.error("The tileset carries no collision stamp; blocking positions will have no collider.", "MapParser")
		return

	collision_stamp_source_id = _17.x
	_o4061108d = Vector2i(_17.y, _17.z)







func _oe12dc6ad() -> void :
	for _18 in _o9b9a480f:
		var _19: Dictionary = _o9b9a480f[_18]
		var _20: String = _19.get("colour", "")

		if _20.is_empty():
			continue

		var _21: String = _20 + (_o755f844d if _19.get("cone", false) else "")

		if _o28c76ce8.has(_21):
			continue

		var _22: ShaderMaterial = Utils._o53d41bf3(_o0f0c900b as ShaderMaterial)

		_22.set_shader_parameter("emission_colour", Utils._o6ba3064c(_20))


		if _19.get("cone", false):
			var _23: float = float(_o0f0c900b.get_shader_parameter("floor_level"))

			_22.set_shader_parameter("floor_level", _23 * _oa51891c1)

		_o28c76ce8[_21] = _22


func _o06372c45() -> void :
	emissive_tiles_by_id.clear()

	for _24 in _o9b9a480f:
		emissive_tiles_by_id[int(_24)] = _o9b9a480f[_24]




func _oe6adc159(_25: String, _26: String) -> void :

	for _27 in _od6ea9f75:
		var _28: TileSetAtlasSource = tile_set.get_source(_27)


		if not _28:
			continue


		var _29: PackedStringArray = _28.texture.resource_path.split("/")


		if _29[-1] == _25:



			var _30: Texture2D = Utils._oad8b247f(_26)

			if _30.get_size() != _28.texture.get_size():
				Log.error("Pushed sheet %s changed size; the baked tileset cannot adopt it." % _25, "MapParser")
				return

			_28.texture = _30










func _of4f16bcc(_31: int) -> int:
	ensure_tile_set()

	if _31 < 0 or _31 >= tile_class.size():
		return 0

	return tile_class[_31]








func _o68773a74(_32: int) -> bool:
	for _33 in tile_class:
		if _33 & _32 != 0:
			return true

	return false


func _o475ca6f3(_34: int) -> bool:
	return _of4f16bcc(_34) & _o0b2856e7 != 0


func _o6ea5b087(_35: int) -> bool:
	return _of4f16bcc(_35) & _oa6a797aa != 0


func _o05bcfe56(_36: int) -> bool:
	return _of4f16bcc(_36) & _oa8d5e10d != 0


func _o10d3721f(_37: int) -> bool:
	return _of4f16bcc(_37) & _o41c88423 != 0


func _o07a706ef(_38: int) -> bool:
	return _of4f16bcc(_38) & _obb592438 != 0


func has_collision(_39: int) -> bool:
	return _of4f16bcc(_39) & _o170e8c64 != 0







func _o7e56d481(_40: int) -> int:
	ensure_tile_set()

	if _40 < 0 or _40 >= tile_atlas.size():
		return 0

	return tile_atlas[_40] >> 24


func _o8ed0e4c2(_41: int) -> Vector2i:
	ensure_tile_set()

	if _41 < 0 or _41 >= tile_atlas.size():
		return Vector2i.ZERO

	var _42: int = tile_atlas[_41]

	return Vector2i(_42 & 4095, (_42 >> 12) & 4095)





func get_sound(_43: int) -> String:
	ensure_tile_set()

	if _43 < 0 or _43 >= _od181541e.size():
		return ""

	var _44: int = _od181541e[_43]

	return _o40ab3c8a[_44] if _44 < _o40ab3c8a.size() else ""





func _ob7c7680c(_45: int) -> Dictionary:
	if _of4f16bcc(_45) & _oa866cf40 == 0:
		return _o59d04feb

	return emissive_tiles_by_id.get(_45, _o59d04feb)




func _o459270e2(_46: Vector2i) -> Vector2i:
	@warning_ignore("integer_division")
	return Vector2i(floori(_46.x / tile_size), floori(_46.y / tile_size))



func _o66ae2dbe(_47: Vector2i) -> Vector2i:
	return _47 * tile_size + _o529613d4



func _od3833b97(_48: Vector2i) -> Vector2:
	return _48 * tile_size + _o529613d4



func _o13d780bb(_49: Vector2i) -> int:
	var _50 = floor(_49.x / division_size)
	var _51 = floor(_49.y / division_size)

	return _50 + _51 * side_length





func _oede3b1a5(_52: int) -> Array[int]:
	var _53: Array[int] = [_52]


	if _52 < 0 or _52 > regions.size() - 1:
		return []



	if _oe3ef29e8(_52):
		_53.append(_52 + 1)

	elif _obd34ebf9(_52):
		_53.append(_52 - 1)
	else:
		_53.append_array([_52 - 1, _52 + 1])


	if _oc4f3c7fa(_52) or _of43f40a2(_52):
		var _54: int = _52 + side_length if _oc4f3c7fa(_52) else _52 - side_length

		_53.append(_54)

		if _oe3ef29e8(_54):
			_53.append(_54 + 1)
		elif _obd34ebf9(_54):
			_53.append(_54 - 1)
		else:
			_53.append_array([_54 - 1, _54 + 1])
	else:
		if _oe3ef29e8(_52):
			_53.append_array([_52 - side_length, _52 - side_length + 1, _52 + side_length, _52 + side_length + 1])
		elif _obd34ebf9(_52):
			_53.append_array([_52 - side_length, _52 - side_length - 1, _52 + side_length, _52 + side_length - 1])
		else:
			_53.append_array([_52 + side_length, _52 - side_length, _52 + side_length - 1, _52 + side_length + 1, _52 - side_length - 1, _52 - side_length + 1])

	return _53



func _od11d8701(_55: int, _56: int) -> Array[int]:
	var _57: Array[int] = []
	var _58: Vector2i = _o6155686d(_55)

	for _59 in range(_58.y - _56, _58.y + _56 + 1):
		for _60 in range(_58.x - _56, _58.x + _56 + 1):
			if _60 < 0 or _59 < 0 or _60 >= side_length or _59 >= _oaba2c032:
				continue

			_57.append(_60 + _59 * side_length)

	return _57


func _o6155686d(_61: int) -> Vector2i:
	@warning_ignore("integer_division")
	return Vector2i(_61 % side_length, _61 / side_length)


func _o3bae5b39(_62: int) -> Rect2i:
	var _63: Vector2i = _o6155686d(_62)

	return Rect2i(_63 * division_size, Vector2i(division_size, division_size))


func _oe3ef29e8(_64: int) -> bool:
	return _64 % side_length == 0


func _obd34ebf9(_65: int) -> bool:
	return _65 % side_length == side_length - 1


func _oc4f3c7fa(_66: int) -> bool:
	return _66 < side_length




func _of43f40a2(_67: int) -> bool:
	return _67 >= side_length * (_oaba2c032 - 1)





func _o09fe5b1f(_68: bool) -> void :

	emissive_enabled = _68

	for _69 in _o9b9a480f:
		var _70: Dictionary = _o9b9a480f[_69]
		var _71: String = _70.get("colour", "") + (_o755f844d if _70.get("cone", false) else "")
		var _72: Material = _o28c76ce8.get(_71, null) if _68 else null
		var _73: Vector2i = _o8ed0e4c2(int(_69))
		var _74: TileSetAtlasSource = tile_set.get_source(_o7e56d481(int(_69))) as TileSetAtlasSource

		if _74 == null or _74.get_tile_at_coords(_73) == Vector2i(-1, -1):
			continue




		for _75 in _74.get_alternative_tiles_count(_73):
			_74.get_tile_data(_73, _74.get_alternative_tile_id(_73, _75)).material = _72

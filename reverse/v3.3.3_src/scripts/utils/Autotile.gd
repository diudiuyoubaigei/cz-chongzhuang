class_name Autotile

extends RefCounted



















static var blob_slots: PackedInt32Array = PackedInt32Array()






const _od4f002b4: String = "#"


const _o7660d8ed: String = "floor"
const KIND_WALL: String = "wall"
const _oebac6539: String = "door"
const _oe9be5d8d: String = "window"




const _oe73f7011: int = 1
const _o96a4514f: int = 2
const _o2836cacb: int = 4
const _o7c512845: int = 8


const _o9712ddab: int = 1
const _o46291949: int = 2
const _o9e705f2d: int = 4


const _o8ed0c251: int = 16


const _oeccb94f8: int = _o7c512845 | _o96a4514f
const _o37aed9bf: int = _o9712ddab | _o46291949


const WALL_OVERHANG_FACES: Array[int] = [_oeccb94f8, 24, 25]
const WALL_LOWER_FACES: Array[int] = [_o8ed0c251 + _o37aed9bf, 26, 27]


const _oe56dff12: int = 28


const _o0ccb88a9: int = 0
const _o2c08bf44: int = 1
const _of3a7aaa7: int = 2




const _ob3bdbd26: Array[Vector2i] = [
	Vector2i(0, -1), Vector2i(1, -1), Vector2i(1, 0), Vector2i(1, 1), 
	Vector2i(0, 1), Vector2i(-1, 1), Vector2i(-1, 0), Vector2i(-1, -1)
]


const _o485041a8: int = 1
const _oc357c817: int = 2
const _o435039c9: int = 4
const _oe728a28e: int = 8
const _o355023bf: int = 16
const _od5288638: int = 32
const _o31501d73: int = 64
const _od557e46d: int = 128


const _o733e15ff: int = 255


const FLOOR_FILLS: Array[int] = [46, 47, 48, 49]


const _o592b9a36: int = 50
const _o0062b444: int = 51
const _o96749db2: int = 52


const _odf4b680d: Array[Vector2i] = [Vector2i(0, 1), Vector2i(0, -1), Vector2i(-1, 0), Vector2i(1, 0)]




const _o37e58dc0: int = 73856093
const _o38e58f53: int = 19349663


const _oc231b7ba: int = -1
const _o9f56d8a7: int = 1
const _obd8e17fa: int = -2
const _o121dbb0c: int = 1












static func resolve(_0: Callable, _1: Vector2i, _2: Dictionary) -> Dictionary:
	var _3: Dictionary = {"contributions": [], "collision": false}

	_o0a5a6b14(_0, _1, _2, _3)
	_o32aa11e8(_0, _1, _2, _3)
	_o12d30b6d(_0, _1, _2, _3)

	return _3





static func _o9c964d45(_4: Vector2i) -> Array[Vector2i]:
	var _5: Array[Vector2i] = []

	for _6 in range(_obd8e17fa, _o121dbb0c + 1):
		for _7 in range(_oc231b7ba, _o9f56d8a7 + 1):
			_5.append(_4 + Vector2i(_7, _6))

	return _5






static func get_variant(_8: Vector2i, _9: int) -> int:
	return posmod((_8.x * _o37e58dc0) ^ (_8.y * _o38e58f53), _9)





static func get_tile_id(_10: Dictionary, _11: Dictionary) -> int:
	return int(_11.get(_10.material, {}).get("tile", 0)) + int(_10.slot)




static func get_plane(_12: String) -> Enums.AutotilePlane:
	return Enums.AutotilePlane.Ground if _12 == _o7660d8ed else Enums.AutotilePlane.Structure





static func get_kind(_13: String, _14: Dictionary) -> String:
	return str(_14.get(_13, {}).get("kind", ""))



static func _oe29485ee() -> PackedInt32Array:
	if not blob_slots.is_empty():
		return blob_slots

	var _15: PackedInt32Array = PackedInt32Array()
	var _16: Array[int] = []

	for _17 in _o733e15ff + 1:
		_15.append(_o11b9df1e(_17))

		if not _15[_17] in _16:
			_16.append(_15[_17])

	_16.sort()

	for _18 in _o733e15ff + 1:
		blob_slots.append(_16.find(_15[_18]))

	return blob_slots





static func _o11b9df1e(_19: int) -> int:
	var _20: int = _19 & (_o485041a8 | _o435039c9 | _o355023bf | _o31501d73)


	if _19 & _oc357c817 != 0 and _19 & _o485041a8 != 0 and _19 & _o435039c9 != 0:
		_20 |= _oc357c817

	if _19 & _oe728a28e != 0 and _19 & _o355023bf != 0 and _19 & _o435039c9 != 0:
		_20 |= _oe728a28e

	if _19 & _od5288638 != 0 and _19 & _o355023bf != 0 and _19 & _o31501d73 != 0:
		_20 |= _od5288638

	if _19 & _od557e46d != 0 and _19 & _o485041a8 != 0 and _19 & _o31501d73 != 0:
		_20 |= _od557e46d

	return _20










static func _o0a5a6b14(_21: Callable, _22: Vector2i, _23: Dictionary, _24: Dictionary) -> void :
	var _25: String = get_material(_21, Enums.AutotilePlane.Ground, _22)


	if not _25.is_empty():
		resolve_floor(_21, _22, _25, _23, _24)
		return

	var _26: String = get_material(_21, Enums.AutotilePlane.Structure, _22)


	if _26.is_empty():
		return


	if get_kind(_26, _23) == _oebac6539:
		resolve_door_floor(_21, _22, _24)
	else:
		resolve_borrowed_parts(_21, _22, _23, _24)









static func resolve_floor(_27: Callable, _28: Vector2i, _29: String, _30: Dictionary, _31: Dictionary) -> void :
	var _32: String = get_group(_29, _30)
	var _33: int = 0

	for _34 in _ob3bdbd26.size():
		if _o24f2da42(_27, _28 + _ob3bdbd26[_34], _32, _30):
			_33 |= 1 << _34


	var _35: int = _o2aaa55ff(_28) if _33 == _o733e15ff else _oe29485ee()[_33]

	add(_31, _29, _35, false)






static func resolve_door_floor(_36: Callable, _37: Vector2i, _38: Dictionary) -> void :
	for _39 in _odf4b680d:
		var _40: String = get_material(_36, Enums.AutotilePlane.Ground, _37 + _39)


		if not _40.is_empty():
			add(_38, _40, _o2aaa55ff(_37), false)
			return










static func resolve_borrowed_parts(_41: Callable, _42: Vector2i, _43: Dictionary, _44: Dictionary) -> void :
	var _45: String = get_group(get_material(_41, Enums.AutotilePlane.Structure, _42), _43)
	var _46: String = get_material(_41, Enums.AutotilePlane.Ground, _42 + Vector2i.LEFT)
	var _47: String = get_material(_41, Enums.AutotilePlane.Ground, _42 + Vector2i.RIGHT)


	if _o4e1c7349(_41, _42 + Vector2i.DOWN, _45, _43):

		if _odbe484ad(_41, _42 + Vector2i.DOWN, _43) and ( not _46.is_empty() or not _47.is_empty()):
			add(_44, _46 if not _46.is_empty() else _47, _o2aaa55ff(_42), false)
			return


		if _46.is_empty() and _o4e1c7349(_41, _42 + Vector2i.LEFT, _45, _43):
			_46 = get_material(_41, Enums.AutotilePlane.Ground, _42 + Vector2i(-1, 1))

		if _47.is_empty() and _o4e1c7349(_41, _42 + Vector2i.RIGHT, _45, _43):
			_47 = get_material(_41, Enums.AutotilePlane.Ground, _42 + Vector2i(1, 1))

	_o131d7156(_44, _46, _o592b9a36)
	_o131d7156(_44, _47, _o0062b444)
	_o131d7156(_44, get_material(_41, Enums.AutotilePlane.Ground, _42 + Vector2i.DOWN), _o96749db2)






static func _o131d7156(_48: Dictionary, _49: String, _50: int) -> void :

	if _49.is_empty():
		return

	add(_48, _49, _50, false)









static func _o32aa11e8(_51: Callable, _52: Vector2i, _53: Dictionary, _54: Dictionary) -> void :
	var _55: String = get_material(_51, Enums.AutotilePlane.Structure, _52)

	match get_kind(_55, _53):

		KIND_WALL:
			resolve_wall_lower(_51, _52, _55, _53, _54)


		_oebac6539, _oe9be5d8d:
			resolve_opening_lower(_51, _52, _55, _53, _54)








static func resolve_wall_lower(_56: Callable, _57: Vector2i, _58: String, _59: Dictionary, _60: Dictionary) -> void :
	var _61: String = get_group(_58, _59)
	var _62: int = 0

	_60.collision = true


	if _o4e1c7349(_56, _57 + Vector2i.LEFT, _61, _59):
		_62 |= _o9712ddab

	if _o4e1c7349(_56, _57 + Vector2i.RIGHT, _61, _59):
		_62 |= _o46291949

	if _o4e1c7349(_56, _57 + Vector2i.DOWN, _61, _59):
		_62 |= _o9e705f2d


	if _62 == _o9e705f2d:
		return


	var _63: int = WALL_LOWER_FACES[get_variant(_57, WALL_LOWER_FACES.size())] if _62 == _o37aed9bf else _o8ed0c251 + _62

	add(_60, _58, _63, false)









static func resolve_opening_lower(_64: Callable, _65: Vector2i, _66: String, _67: Dictionary, _68: Dictionary) -> void :

	if get_kind(_66, _67) == _oe9be5d8d:
		_68.collision = true


	if not _o3ea3baea(_64, _65, get_group(_66, _67), _67):
		return

	add(_68, _66, _o2c08bf44, false)







static func _o12d30b6d(_69: Callable, _70: Vector2i, _71: Dictionary, _72: Dictionary) -> void :
	var _73: Vector2i = _70 + Vector2i.DOWN
	var _74: String = get_material(_69, Enums.AutotilePlane.Structure, _73)
	var _75: String = get_kind(_74, _71)


	if _75.is_empty() or _75 == _o7660d8ed:
		return

	var _76: String = get_group(_74, _71)
	var _77: int = _of3a7aaa7


	if _75 == KIND_WALL:
		_77 = _oa72129bf(_69, _73, _76, _71)
	elif _o3ea3baea(_69, _73, _76, _71):
		_77 = _o0ccb88a9

	add(_72, _74, _77, true)











static func _oa72129bf(_78: Callable, _79: Vector2i, _80: String, _81: Dictionary) -> int:
	var _82: int = 0


	if _o4e1c7349(_78, _79 + Vector2i.UP, _80, _81):
		_82 |= _oe73f7011

	if _o4e1c7349(_78, _79 + Vector2i.RIGHT, _80, _81):
		_82 |= _o96a4514f

	if _o4e1c7349(_78, _79 + Vector2i.DOWN, _80, _81):
		_82 |= _o2836cacb

	if _o4e1c7349(_78, _79 + Vector2i.LEFT, _80, _81):
		_82 |= _o7c512845

	var _83: bool = _odbe484ad(_78, _79 + Vector2i.UP, _81)


	if _83 and _82 & (_o96a4514f | _o7c512845) != 0:
		return _82 & ~ _oe73f7011


	if _83:
		return _oe56dff12 + (_82 >> 1)


	if _82 == _oeccb94f8:
		return WALL_OVERHANG_FACES[get_variant(_79, WALL_OVERHANG_FACES.size())]

	return _82











static func _o3ea3baea(_84: Callable, _85: Vector2i, _86: String, _87: Dictionary) -> bool:

	if _o4e1c7349(_84, _85 + Vector2i.LEFT, _86, _87) or _o4e1c7349(_84, _85 + Vector2i.RIGHT, _86, _87):
		return true


	return not _o4e1c7349(_84, _85 + Vector2i.UP, _86, _87) and not _o4e1c7349(_84, _85 + Vector2i.DOWN, _86, _87)






static func _odbe484ad(_88: Callable, _89: Vector2i, _90: Dictionary) -> bool:
	var _91: String = get_material(_88, Enums.AutotilePlane.Structure, _89)


	if get_kind(_91, _90) != _oebac6539:
		return false

	return not _o3ea3baea(_88, _89, get_group(_91, _90), _90)







static func _o4e1c7349(_92: Callable, _93: Vector2i, _94: String, _95: Dictionary) -> bool:
	var _96: String = get_material(_92, Enums.AutotilePlane.Structure, _93)

	return not _96.is_empty() and get_group(_96, _95) == _94









static func _o24f2da42(_97: Callable, _98: Vector2i, _99: String, _100: Dictionary) -> bool:
	var _101: String = _97.call(Enums.AutotilePlane.Ground, _98)


	if _101 == _od4f002b4:
		return true


	if not _101.is_empty():
		return get_group(_101, _100) == _99

	return not get_material(_97, Enums.AutotilePlane.Structure, _98).is_empty()








static func get_material(_102: Callable, _103: Enums.AutotilePlane, _104: Vector2i) -> String:
	var _105: String = _102.call(_103, _104)

	return "" if _105 == _od4f002b4 else _105





static func get_group(_106: String, _107: Dictionary) -> String:
	return str(_107.get(_106, {}).get("group", ""))




static func _o2aaa55ff(_108: Vector2i) -> int:
	return FLOOR_FILLS[get_variant(_108, FLOOR_FILLS.size())]







static func add(_109: Dictionary, _110: String, _111: int, _112: bool) -> void :
	_109.contributions.append({"material": _110, "slot": _111, "overhead": _112})

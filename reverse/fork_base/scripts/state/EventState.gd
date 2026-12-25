class_name EventState

extends GameState











var active: bool = false


var key: String = ""
var type: String = ""


var start: int = 0
var end: int = 0



var store: Dictionary = {}


var ornaments: Array = []


var _ocd1bfac6: Dictionary = {}



var tree: Dictionary = {}


var sleigh: Dictionary = {}


var finale: Dictionary = {}


var gift_exchange: Dictionary = {}


var houses: Dictionary = {}


var expires: Array = []






signal open_requested()






func apply(_0: Dictionary) -> void :
	match int(_0.get("opcode", -1)):
		Opcodes.Event.Info:
			set_info(_0.get("info", {}))

			emit_changed()

		Opcodes.Event.Open:
			open_requested.emit()




func set_info(_1: Dictionary) -> void :
	active = bool(_1.get("active", false))
	key = str(_1.get("key", ""))
	type = str(_1.get("type", ""))
	start = int(_1.get("start", 0))
	end = int(_1.get("end", 0))
	store = _o812df818(_1, "store")
	ornaments = _1.get("ornaments", []) if _1.get("ornaments") is Array else []
	_ocd1bfac6 = _o812df818(_1, "tokenDrops")
	tree = _o812df818(_1, "tree")
	sleigh = _o812df818(_1, "sleigh")
	finale = _o812df818(_1, "finale")
	gift_exchange = _o812df818(_1, "giftExchange")
	houses = _o812df818(_1, "houses")
	expires = _1.get("expires", []) if _1.get("expires") is Array else []





func _o812df818(_2: Dictionary, _3: String) -> Dictionary:
	var _4: Variant = _2.get(_3, {})

	return _4 if _4 is Dictionary else {}



func _o1cc0b250() -> String:
	return "%s:%d" % [key, start]




func get_level() -> int:
	return maxi(1, int(store.get("level", 1)))


func _o55891bd6() -> int:
	return maxi(1, int(store.get("maxLevel", _o8310b693().size())))


func get_points() -> int:
	return int(store.get("points", 0))


func _o8310b693() -> Array[int]:
	var _5: Array[int] = []

	for _6 in store.get("thresholds", []):
		_5.append(int(_6))

	return _5




func get_threshold(_7: int) -> int:
	var _8: Array[int] = _o8310b693()


	if _7 < 1 or _7 > _8.size():
		return -1

	return _8[_7 - 1]


func _o6f9503ab() -> float:
	var _9: int = get_level()
	var _10: int = get_threshold(_9)
	var _11: int = get_threshold(_9 + 1)


	if _9 >= _o55891bd6() or _10 < 0 or _11 <= _10:
		return 1.0

	return clampf((get_points() - _10) / float(_11 - _10), 0.0, 1.0)



func _oc1b38c8d() -> Rect2i:
	var _12: int = maxi(int(tree.get("width", 1)), 1)
	var _13: int = maxi(int(tree.get("height", 1)), 1)

	return Rect2i(int(tree.get("x", 0)), int(tree.get("y", 0)) - (_13 - 1), _12, _13)








func _ob3adc246(_14: Vector2i, _15: float) -> bool:
	if tree.is_empty():
		return false

	var _16: Rect2i = _oc1b38c8d()
	var _17: Vector2i = _14.clamp(_16.position, _16.end - Vector2i.ONE)

	return Vector2(_14 - _17).length() <= _15




func _oa6f36ee4(_18: int) -> Array:
	return _ob0a64ac7("unlocks", _18, []) as Array




func _o5305343b(_19: int) -> Dictionary:
	return _ob0a64ac7("buffs", _19, {}) as Dictionary




func get_spawns(_20: int) -> Array:
	return _ob0a64ac7("spawnsAt", _20, []) as Array







func _ob0a64ac7(_21: String, _22: int, _23: Variant) -> Variant:
	var _24: Variant = store.get(_21, {})


	if not _24 is Dictionary:
		return _23

	var _25: Variant = _24.get(str(_22), _23)

	return _25 if typeof(_25) == typeof(_23) else _23


func _oabda8d04() -> Array:
	var _26: Array = []

	for _27 in range(1, _o55891bd6() + 1):
		for _28 in _oa6f36ee4(_27):
			if not _28 in _26:
				_26.append(_28)

	return _26


func _o8afd4a9e() -> bool:
	return str(store.get("currency", "")) in expires




func _o0df5047a() -> Array[int]:
	var _29: Array[int] = []

	for _30 in finale.get("openings", []):

		if int(_30) > 0:
			_29.append(int(_30))

	_29.sort()

	return _29


func clear() -> void :
	set_info({})

	emit_changed()

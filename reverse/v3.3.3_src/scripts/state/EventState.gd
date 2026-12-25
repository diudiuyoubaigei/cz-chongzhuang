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




func _oa6f36ee4(_12: int) -> Array:
	return _ob0a64ac7("unlocks", _12, []) as Array




func _o5305343b(_13: int) -> Dictionary:
	return _ob0a64ac7("buffs", _13, {}) as Dictionary




func get_spawns(_14: int) -> Array:
	return _ob0a64ac7("spawnsAt", _14, []) as Array







func _ob0a64ac7(_15: String, _16: int, _17: Variant) -> Variant:
	var _18: Variant = store.get(_15, {})


	if not _18 is Dictionary:
		return _17

	var _19: Variant = _18.get(str(_16), _17)

	return _19 if typeof(_19) == typeof(_17) else _17


func _oabda8d04() -> Array:
	var _20: Array = []

	for _21 in range(1, _o55891bd6() + 1):
		for _22 in _oa6f36ee4(_21):
			if not _22 in _20:
				_20.append(_22)

	return _20


func _o8afd4a9e() -> bool:
	return str(store.get("currency", "")) in expires




func _o0df5047a() -> Array[int]:
	var _23: Array[int] = []

	for _24 in finale.get("openings", []):

		if int(_24) > 0:
			_23.append(int(_24))

	_23.sort()

	return _23


func clear() -> void :
	set_info({})

	emit_changed()

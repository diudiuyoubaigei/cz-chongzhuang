class_name AmbientData

extends RefCounted













var creatures: Array[Dictionary] = []


var perches: Array[Vector2i] = []



var splash: Array[Rect2i] = []
var rustle: Array[Rect2i] = []



var emitters: Array[Dictionary] = []


var lights: Array[Dictionary] = []






const _o62aab50d: String = "res://data/ambient.json"


const _o564223c3: Array[String] = ["gull", "crab", "butterfly", "firefly", "hen", "fish_jump"]


const _oaade16c4: Array[String] = ["smoke", "embers", "sparks", "steam", "leaves", "spray", "strip", "ship"]


const _o809affab: String = "strip"
const _o80a89647: String = "ship"



const _o1267096b: String = "stage"
const _o48aaee62: String = "demo"
const _oc37af756: String = "camera"
const _odfd1c9f2: String = "account"
const _oa3c539bb: String = "talk"
const _o12a0220e: String = ":"


const _ocdbe9c51: String = ":hit"


const _o54df7a8a: int = 128
const _oa16bd798: int = 300


const _ofc228c15: String = "rgba(255, 214, 150, 1)"








static func read(_0: String = _o62aab50d) -> AmbientData:
	return from_dictionary(Utils.parse_file(_0))




static func from_dictionary(_1: Dictionary) -> AmbientData:
	var _2: AmbientData = AmbientData.new()

	for _3 in get_entries(_1, "creatures"):
		var _4: String = str(_3.get("kind", ""))


		if not _4 in _o564223c3:
			continue

		_2.creatures.append({
			"id": _2.creatures.size(), 
			"kind": _4, 
			"rect": get_rect(_3), 
			"count": maxi(int(_3.get("count", 1)), 0), 
			"time": str(_3.get("time", "both"))
		})

	for _5 in get_entries(_1, "perches"):
		_2.perches.append(get_tile(_5))

	for _6 in get_entries(_1, "splash"):
		_2.splash.append(get_rect(_6))

	for _7 in get_entries(_1, "rustle"):
		_2.rustle.append(get_rect(_7))

	for _8 in get_entries(_1, "emitters"):
		var _9: String = str(_8.get("kind", ""))

		if not _9 in _oaade16c4:
			continue

		var _10: Dictionary = _8.duplicate()

		_10["id"] = _2.emitters.size()
		_10["tile"] = get_tile(_8)

		_2.emitters.append(_10)

	for _11 in get_entries(_1, "lights"):
		_2.lights.append({
			"id": _2.lights.size(), 
			"tile": get_tile(_11), 
			"colour": Utils._o6ba3064c(str(_11.get("colour", _ofc228c15))), 
			"distance": int(_11.get("distance", _o54df7a8a)), 
			"flicker_speed": int(_11.get("flickerSpeed", _11.get("flicker_speed", _oa16bd798))), 
			"quest": str(_11.get("quest", "")), 
			"stage": str(_11.get("stage", "")), 
			"time": str(_11.get("time", "both"))
		})

	return _2





static func get_entries(_12: Dictionary, _13: String) -> Array[Dictionary]:
	var _14: Array[Dictionary] = []
	var _15: Variant = _12.get(_13, [])

	if not _15 is Array:
		return _14

	for _16 in _15:
		if _16 is Dictionary:
			_14.append(_16)

	return _14




static func _o4ffbefa9(_17: Dictionary) -> PackedStringArray:
	var _18: PackedStringArray = str(_17.get("trigger", "")).split(_o12a0220e, true, 1)


	if _18.size() < 2:
		_18.append("")

	return _18




static func get_tile(_19: Dictionary) -> Vector2i:
	return Vector2i(int(_19.get("x", 0)), int(_19.get("y", 0)))





static func get_rect(_20: Dictionary) -> Rect2i:
	var _21: Rect2i = Rect2i(get_tile(_20), Vector2i(int(_20.get("width", _20.get("w", 0))), int(_20.get("height", _20.get("h", 0)))))
	var _22: Variant = _20.get("points", [])

	if _21.has_area() or not _22 is Array or _22.is_empty():
		return _21

	var _23: Rect2i = Rect2i(Vector2i(int(_22[0][0]), int(_22[0][1])), Vector2i.ONE)

	for _24 in _22:
		_23 = _23.expand(Vector2i(int(_24[0]), int(_24[1])))

	return Rect2i(_23.position, _23.size + Vector2i.ONE)




func _o9bcf9cf8(_25: Vector2i) -> bool:
	return is_inside(splash, _25)




func _o29060746(_26: Vector2i) -> bool:
	return is_inside(rustle, _26)





func is_inside(_27: Array[Rect2i], _28: Vector2i) -> bool:
	for _29 in _27:
		if _29.has_point(_28):
			return true

	return false

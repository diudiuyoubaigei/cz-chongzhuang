class_name ShowcasePath

extends RefCounted




















var points: PackedVector2Array = PackedVector2Array()


var speed: float = 0.0


var corner: float = 0.0


var random: RandomNumberGenerator = RandomNumberGenerator.new()




var route: PackedVector2Array = PackedVector2Array()


var _o2c14b284: bool = false


var stops: PackedInt32Array = PackedInt32Array()


var _obd7f683d: float = 0.0






const _oc54f1df0: float = 0.75


const _o4d388e55: float = 4.0



const _o75a9e16d: float = 2.0


const _odcf54a91: float = 0.001




const _o6dfbed3d: float = 0.06











func _init(_0: PackedVector2Array, _1: float, _2: float, _3: int) -> void :
	points = _0
	speed = _1
	corner = _2
	random.seed = _3


	if points.is_empty():
		return

	var _4: int = random.randi_range(0, points.size() - 1)

	route = PackedVector2Array([points[_4]])
	stops = PackedInt32Array([_4])

	_oedf957e1(Vector2.ZERO)







func _o95641034(_5: Vector2, _6: Vector2, _7: float) -> void :

	if points.is_empty():
		return

	route = PackedVector2Array([_5])
	stops = PackedInt32Array([-1])
	_o2c14b284 = false
	_obd7f683d = _7


	if not _6.is_zero_approx():
		route.append(_5 + _6 * corner * _o75a9e16d)
		stops.append(-1)

	_oedf957e1(_6)




func _oedf957e1(_8: Vector2) -> void :
	var _9: int = 4 if _o2c14b284 else 3

	while route.size() < _9:
		var _10: int = route.size() - 1

		var _11: Vector2 = _8 if stops[_10] < 0 else Vector2.ZERO
		var _12: int = _o5f8d0db9(stops[_10], stops[_10 - 1] if _10 > 0 else -1, route[_10], _11)

		route.append(points[_12])
		stops.append(_12)










func _o5f8d0db9(_13: int, _14: int, _15: Vector2, _16: Vector2) -> int:
	var _17: Array[int] = []
	var _18: Array[int] = []

	for _19 in points.size():

		if _19 == _13 or _19 == _14 or points[_19].is_equal_approx(_15):
			continue

		_17.append(_19)


		if not _16.is_zero_approx() and (points[_19] - _15).dot(_16) > 0.0:
			_18.append(_19)


	if _17.is_empty():
		return _14 if _14 >= 0 else maxi(_13, 0)

	var _20: Array[int] = _18 if not _18.is_empty() else _17

	return _20[random.randi_range(0, _20.size() - 1)]


func advance() -> void :
	var _21: int = 1 if _o2c14b284 else 0

	_obd7f683d += get_duration(route[_21], route[_21 + 1], speed)


	if _o2c14b284:
		route.remove_at(0)
		stops.remove_at(0)

	_o2c14b284 = true

	_oedf957e1(Vector2.ZERO)






func _o9bd3eebf(_22: float) -> Vector2:

	if points.is_empty():
		return Vector2.ZERO

	var _23: int = 1 if _o2c14b284 else 0


	while _22 >= _obd7f683d + get_duration(route[_23], route[_23 + 1], speed) and route[_23].distance_to(route[_23 + 1]) > 0.0:
		advance()
		_23 = 1

	var _24: float = get_duration(route[_23], route[_23 + 1], speed)


	if _24 <= 0.0:
		return route[_23]

	var _25: Variant = route[0] if _o2c14b284 else null
	var _26: Dictionary = _o9e1e553c(_25, route[_23], route[_23 + 1], route[_23 + 2], corner)

	return _o24d17cb1(_26, clampf((_22 - _obd7f683d) / _24, 0.0, 1.0))







static func get_duration(_27: Vector2, _28: Vector2, _29: float) -> float:
	return _27.distance_to(_28) / _29 if _29 > 0.0 else 0.0












static func _of449c3b2(_30: Vector2, _31: Vector2, _32: Vector2, _33: float) -> Dictionary:
	var _34: float = minf(_30.distance_to(_31), _31.distance_to(_32))


	if _34 <= 0.0:
		return {}

	var _35: Vector2 = _30.direction_to(_31)
	var _36: Vector2 = _31.direction_to(_32)
	var _37: float = _35.angle_to(_36)


	if absf(_37) < _odcf54a91:
		return {}


	var _38: float = 2.0 - absf(_37) / tan(absf(_37) / 2.0)
	var _39: float = minf(minf(_33, _34 / 2.0), _o6dfbed3d * _34 / _38)

	var _40: Vector2 = _31 - _35 * _39
	var _41: float = _39 / tan(absf(_37) / 2.0)
	var _42: Vector2 = Vector2( - _35.y, _35.x) * signf(_37)

	return {start = _40, end = _31 + _36 * _39, centre = _40 + _42 * _41, radius = _41, turn = _37, length = _41 * absf(_37)}






static func _od5152404(_43: Dictionary, _44: float) -> Vector2:

	if _43.length <= 0.0:
		return _43.start

	return _43.centre + (_43.start - _43.centre).rotated(_43.turn * _44 / _43.length)











static func _o9e1e553c(_45: Variant, _46: Vector2, _47: Vector2, _48: Variant, _49: float) -> Dictionary:
	var _50: Dictionary = _of449c3b2(_45, _46, _47, _49) if _45 != null else {}
	var _51: Dictionary = _of449c3b2(_46, _47, _48, _49) if _48 != null else {}
	var _52: Array[Dictionary] = []


	if not _50.is_empty():
		_52.append({kind = "arc", arc = _50, from = _50.length / 2.0, to = _50.length, length = _50.length / 2.0})

	var _53: Vector2 = _50.end if not _50.is_empty() else _46
	var _54: Vector2 = _51.start if not _51.is_empty() else _47

	_52.append({kind = "line", from = _53, to = _54, length = _53.distance_to(_54)})


	if not _51.is_empty():
		_52.append({kind = "arc", arc = _51, from = 0.0, to = _51.length / 2.0, length = _51.length / 2.0})

	var _55: float = 0.0

	for _56 in _52:
		_55 += _56.length

	return {pieces = _52, length = _55}






static func _o24d17cb1(_57: Dictionary, _58: float) -> Vector2:
	var _59: float = _57.length * _58
	var _60: Dictionary = _57.pieces.back()

	for _61 in _57.pieces.size():
		var _62: Dictionary = _57.pieces[_61]


		if _59 > _62.length and _61 < _57.pieces.size() - 1:
			_59 -= _62.length
			continue


		if _62.kind == "line":
			return _62.from.lerp(_62.to, _59 / _62.length) if _62.length > 0.0 else _62.to

		return _od5152404(_62.arc, _62.from + minf(_59, _62.length))

	return _60.to if _60.kind == "line" else _od5152404(_60.arc, _60.to)

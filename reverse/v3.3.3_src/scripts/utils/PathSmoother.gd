class_name PathSmoother

extends RefCounted










const _oa6b48676: float = 1.5


const _oa2d0bfee: float = 0.3


const _od7afc32d: float = 0.0


const _ofb78c9b8: float = PI / 6.0


const _o403781ae: int = 2


const _o98316210: int = 8


const _o19a04394: float = 128.0


const _oca931839: int = 3








static func _o983b45ae(_0: Array[Vector2i]) -> Array[Vector2]:
	if _0.size() < 2:
		var _1: Array[Vector2] = []
		for _2 in _0:
			_1.append(Vector2(MapParser._o66ae2dbe(_2)))
		return _1



	if _0.size() < _oca931839:
		var _3: Array[Vector2] = []
		for _4 in range(_0.size()):
			_3.append(Vector2(MapParser._o66ae2dbe(_0[_4])))
		return _3



	var _5: Array[Vector2] = []
	var _6: Array[Vector2i] = []

	for _7 in range(_0.size()):
		_5.append(Vector2(MapParser._o66ae2dbe(_0[_7])))
		_6.append(_0[_7])


	var _8: Array[Vector2] = []
	var _9: Array[Vector2i] = []

	_8.append(_5[0])
	_9.append(_6[0])

	for _10 in range(1, _5.size() - 1):
		var _11: Vector2 = (_5[_10] - _5[_10 - 1]).normalized()
		var _12: Vector2 = (_5[_10 + 1] - _5[_10]).normalized()

		if _11.dot(_12) < 0.999:
			_8.append(_5[_10])
			_9.append(_6[_10])

	_8.append(_5[_5.size() - 1])
	_9.append(_6[_6.size() - 1])

	_5 = _8



	for _13 in range(1, _5.size() - 1):
		_5[_13] += _o00c3c3df(_9[_13])

	if _5.size() < 2:
		return _5


	if _5.size() < 3:
		return _5


	var _14: Array[float] = _o5aa817d7(_5)


	var _15: Vector2 = _5[0] - _5[1]
	var _16: Vector2 = _5[_5.size() - 1] - _5[_5.size() - 2]
	_5.insert(0, _5[0] + _15)
	_5.append(_5[_5.size() - 1] + _16)


	_14.insert(0, _oa2d0bfee)
	_14.append(_oa2d0bfee)


	var _17: Array[Vector2] = []

	for _18 in range(1, _5.size() - 2):
		var _19: Vector2 = _5[_18 - 1]
		var _20: Vector2 = _5[_18]
		var _21: Vector2 = _5[_18 + 1]
		var _22: Vector2 = _5[_18 + 2]


		var _23: float = (_14[_18] + _14[_18 + 1]) * 0.5


		var _24: float = _20.distance_to(_21)
		var _25: int = _od8242652(_24)

		for _26 in range(_25):
			var _27: float = float(_26) / _25
			_17.append(_oa3ae7989(_19, _20, _21, _22, _27, _23))


	_17.append(_5[_5.size() - 2])

	return _17



static func _oa3ae7989(_28: Vector2, _29: Vector2, _30: Vector2, _31: Vector2, _32: float, _33: float = _oa2d0bfee) -> Vector2:
	var _34: float = _32 * _32
	var _35: float = _34 * _32

	return (
		_29 + 
		( - _33 * _28 + _33 * _30) * _32 + 
		(2.0 * _33 * _28 + (_33 - 3.0) * _29 + (3.0 - 2.0 * _33) * _30 - _33 * _31) * _34 + 
		( - _33 * _28 + (2.0 - _33) * _29 + (_33 - 2.0) * _30 + _33 * _31) * _35
	)



static func _o5aa817d7(_36: Array[Vector2]) -> Array[float]:
	var _37: Array[float] = []

	for _38 in range(_36.size()):
		if _38 == 0 or _38 == _36.size() - 1:
			_37.append(_oa2d0bfee)
			continue

		var _39: Vector2 = (_36[_38] - _36[_38 - 1]).normalized()
		var _40: Vector2 = (_36[_38 + 1] - _36[_38]).normalized()


		var _41: float = acos(clampf(_39.dot(_40), -1.0, 1.0))

		if _41 >= _ofb78c9b8:

			var _42: float = clampf((_41 - _ofb78c9b8) / (PI - _ofb78c9b8), 0.0, 1.0)
			_37.append(lerpf(_oa2d0bfee, _od7afc32d, _42))
		else:
			_37.append(_oa2d0bfee)

	return _37




static func _o00c3c3df(_43: Vector2i) -> Vector2:

	var _44: int = (_43.x * 73856093) ^ (_43.y * 19349663)
	var _45: int = (_43.x * 83492791) ^ (_43.y * 43975649)


	var _46: float = (fmod(absf(float(_44)), 1000.0) / 500.0 - 1.0) * _oa6b48676
	var _47: float = (fmod(absf(float(_45)), 1000.0) / 500.0 - 1.0) * _oa6b48676

	return Vector2(_46, _47)



static func _od8242652(_48: float) -> int:
	var _49: float = clampf(_48 / _o19a04394, 0.0, 1.0)

	return int(lerpf(_o403781ae, _o98316210, _49))

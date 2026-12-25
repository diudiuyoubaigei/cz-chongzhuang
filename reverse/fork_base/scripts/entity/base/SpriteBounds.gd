class_name SpriteBounds

extends RefCounted















static var _oade60642: Dictionary = {}



















static func measure(_0: Texture2D, _1: int, _2: int, _3: int = -1) -> Rect2:
	if _0 == null:
		return Rect2()

	var _4: int = maxi(_1, 1)
	var _5: int = maxi(_2, 1)
	var _6: String = "%s:%d:%d:%d" % [_0.get_rid(), _4, _5, _3]

	if _oade60642.has(_6):
		return _oade60642[_6]

	var _7: Rect2 = scan(_0, _4, _5, _3)

	_oade60642[_6] = _7

	return _7






static func scan(_8: Texture2D, _9: int, _10: int, _11: int = -1) -> Rect2:
	var _12: Image = _8.get_image()

	if _12 == null:
		return Rect2()



	if _12.is_compressed() and _12.decompress() != OK:
		return Rect2()

	var _13: Vector2i = Vector2i(_12.get_width() / _9, _12.get_height() / _10)

	if _13.x <= 0 or _13.y <= 0:
		return Rect2()

	var _14: Vector2i = _13
	var _15: Vector2i = Vector2i(-1, -1)
	var _16: int = 0
	var _17: int = _9 * _10


	if _11 >= 0:
		_16 = mini(_11 * _9, _17)
		_17 = mini(_9, _17 - _16)

	for _18 in range(_16, _16 + _17):
		@warning_ignore("integer_division")
		var _19: Vector2i = Vector2i((_18 % _9) * _13.x, (_18 / _9) * _13.y)
		var _20: Rect2i = _12.get_region(Rect2i(_19, _13)).get_used_rect()


		if _20.size.x <= 0 or _20.size.y <= 0:
			continue

		_14 = _14.min(_20.position)
		_15 = _15.max(_20.position + _20.size)


	if _15.x < 0:
		return Rect2()

	var _21: Vector2 = Vector2(_15 - _14)
	var _22: Vector2 = Vector2(_14 + _15) * 0.5 - Vector2(_13) * 0.5

	return Rect2(_22 - _21 * 0.5, _21)

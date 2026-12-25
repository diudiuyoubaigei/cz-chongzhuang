class_name GutInputFactory




















static func _o4c283d97(_0):
	var _1 = _0
	if (typeof(_1) == TYPE_STRING):
		_1 = _1.to_upper().to_ascii_buffer()[0]
	return _1



static func _o29586a92(_2, _3, _4, _5) -> InputEventMouseButton:
	var _6 = InputEventMouseButton.new()
	_6.position = _2
	if (_3 != null):
		_6.global_position = _3
	_6.pressed = _4
	_6.button_index = _5

	return _6



static func _ob21c633b(_7) -> InputEventKey:
	var _8 = InputEventKey.new()
	_8.keycode = _o4c283d97(_7)
	_8.pressed = false
	return _8



static func _o77f171ee(_9) -> InputEventKey:
	var _10 = InputEventKey.new()
	_10.keycode = _o4c283d97(_9)
	_10.pressed = true
	return _10



static func action_up(_11, _12 = 1.0) -> InputEventAction:
	var _13 = InputEventAction.new()
	_13.action = _11
	_13.strength = _12
	return _13



static func action_down(_14, _15 = 1.0) -> InputEventAction:
	var _16 = InputEventAction.new()
	_16.action = _14
	_16.strength = _15
	_16.pressed = true
	return _16



static func _oe6d7300d(_17, _18 = null) -> InputEventMouseButton:
	var _19 = _o29586a92(_17, _18, true, MOUSE_BUTTON_LEFT)
	return _19



static func _o3ce532b8(_20, _21 = null) -> InputEventMouseButton:
	var _22 = _o29586a92(_20, _21, false, MOUSE_BUTTON_LEFT)
	return _22



static func _of0d8b554(_23, _24 = null) -> InputEventMouseButton:
	var _25 = _o29586a92(_23, _24, false, MOUSE_BUTTON_LEFT)
	_25.double_click = true
	return _25



static func _o3fe1540e(_26, _27 = null) -> InputEventMouseButton:
	var _28 = _o29586a92(_26, _27, true, MOUSE_BUTTON_RIGHT)
	return _28



static func _o8f603c5b(_29, _30 = null) -> InputEventMouseButton:
	var _31 = _o29586a92(_29, _30, false, MOUSE_BUTTON_RIGHT)
	return _31



static func _oae532084(_32, _33 = null) -> InputEventMouseMotion:
	var _34 = InputEventMouseMotion.new()
	_34.position = _32
	if (_33 != null):
		_34.global_position = _33
	return _34




static func _o1e97b681(_35, _36 = null, _37 = Vector2(0, 0)) -> InputEventMouseMotion:
	var _38 = null
	if (_36 == null):
		_38 = _oae532084(_35)
		_38.velocity = _37
	else:
		_38 = _36.duplicate()
		_38.position += _35
		_38.global_position += _35
		_38.relative = _35
		_38.velocity = _37
	return _38








































static func _o5cd2e8c8(_0, _1):
	var _2 = []
	for _3 in range(_1.size()):
		var _4 = {}

		var _5 = _1[_3]
		if (typeof(_5) != TYPE_ARRAY):
			_5 = [_1[_3]]

		for _6 in range(_0.size()):
			if (_6 >= _5.size()):
				_4[_0[_6]] = null
			else:
				_4[_0[_6]] = _5[_6]
		_2.append(_4)

	return _2

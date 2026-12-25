var _oa395689c = {}


func _o8a954dfd(_0, _1):
	var _2 = {
		"base_path": _0, 
		"subpath": _1, 
		"base_resource": load(_0), 
		"full_path": str("'", _0, "'", _1)
	}
	return _2

func _o9ae8616a(_3, _4, _5 = ""):
	var _6 = _4.get_script_constant_map()
	var _7 = _6.keys()
	var _8 = 0

	while (_8 < _7.size()):
		var _9 = _7[_8]
		var _10 = _6[_9]

		if (typeof(_10) == TYPE_OBJECT and _10.resource_path == ""):
			var _11 = str(_5, ".", _9)
			_oa395689c[_10] = _o8a954dfd(_3, _11)
			_o9ae8616a(_3, _10, _11)

		_8 += 1


func register(_12):
	var _13 = _12.resource_path
	_o9ae8616a(_13, _12)


func _o9c570452(_14):
	if (_oa395689c.has(_14)):
		return _oa395689c[_14].full_path
	else:
		return null



func _o9a0863fc(_15):
	if (_oa395689c.has(_15)):
		return _oa395689c[_15].subpath
	else:
		return ""

func get_base_path(_16):
	if (_oa395689c.has(_16)):
		return _oa395689c[_16].base_path


func has(_17):
	return _oa395689c.has(_17)


func _o78fc846b(_18):
	if (_oa395689c.has(_18)):
		return _oa395689c[_18].base_resource

func _o9f639550(_19):
	if (_oa395689c.has(_19)):
		var _20 = _oa395689c[_19]
		return str(_20.base_path.get_file(), _20.subpath.replace(".", "/"))
	else:
		return "/Unregistered-Inner-Class"

func _o3216b40d():
	var _21 = ""
	for _22 in _oa395689c:
		_21 += str(_22, ": ", _oa395689c[_22], "\n")
	return _21

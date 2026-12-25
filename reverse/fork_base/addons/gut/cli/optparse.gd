








































































































































class OptParseOption:
	var _has_been_set = false
	var _o149ac658 = null




	var value = _o149ac658:
		get:
			return _o149ac658

		set(_0):
			_has_been_set = true
			_o149ac658 = _0

	var option_name = ""
	var default = null
	var description = ""
	var _o7cf0078f = false
	var aliases: Array[String] = []
	var _o9afcb9e7 = true


	func _init(_1, _2, _3 = ""):
		option_name = _1
		default = _2
		description = _3
		_o149ac658 = default


	func _o242292c0(_4, _5, _6, _7 = 15):
		var _8 = str("\n", " ".repeat(_5 + 1))
		var _9 = ""
		var _10 = 0
		var _11 = _6
		while (_10 < _4.length()):
			if (_10 > 0):
				_9 += _8

			var _12 = _11
			if (_10 + _12 + _7 >= _4.length()):
				_12 = _4.length() - _10
			else:
				var _13 = _4.rfind(" ", _10 + _11)
				var _14 = _4.find(" ", _10 + _11)
				if (_14 <= _10 + _11 + _7):
					_12 = _14 - _10
				else:
					_12 = _13 - _10

			_9 += _4.substr(_10, _12).lstrip(" ")

			if (_10 == 0):
				_11 = _6 - _5

			_10 += _12


		return _9



	func _o3216b40d(_15 = 0, _16 = 100):
		var _17 = str("\n", " ".repeat(_15 + 1))
		var _18 = description
		if not aliases.is_empty():
			_18 += "\naliases: " + ", ".join(aliases)
		_18 = _18.replace("[default]", str(default))
		_18 = _18.replace("\n", _17)

		var _19 = str(option_name.rpad(_15), " ", _18)
		if (_16 != -1):
			_19 = _o242292c0(_19, _15, _16)

		return _19


	func _odbcfcfe2():
		return _has_been_set







class OptParseOptionHeading:
	var options = []
	var display = "default"








class OptParseOptions:
	var options = []
	var positional = []
	var _o25796d72 = OptParseOptionHeading.new()
	var script_option = OptParseOption.new("-s", "?", "script option provided by Godot")

	var _options_by_name = {"--script": script_option, "-s": script_option}
	var _o0b455f28 = [_o25796d72]
	var _oab70642e = _o25796d72


	func _o25bab850(_20):
		var _21 = OptParseOptionHeading.new()
		_21.display = _20
		_oab70642e = _21
		_o0b455f28.append(_21)


	func add(_22, _23 = null):
		options.append(_22)
		_options_by_name[_22.option_name] = _22
		_oab70642e.options.append(_22)

		if _23 != null:
			for _24 in _23:
				_options_by_name[_24] = _22
			_22.aliases.assign(_23)


	func _oa78f45ac(_25):
		positional.append(_25)
		_options_by_name[_25.option_name] = _25


	func _o4c96c6f4(_26):
		var _27 = null
		if (_options_by_name.has(_26)):
			_27 = _options_by_name[_26]

		return _27


	func _oef3f7542():
		var _28 = 0
		var _29 = ""
		for _30 in range(options.size()):
			if (options[_30].option_name.length() > _28):
				_28 = options[_30].option_name.length()

		for _31 in _o0b455f28:
			if (_31 != _o25796d72):
				_29 += str("\n", _31.display, "\n")
			for _32 in _31.options:
				if (_32._o9afcb9e7):
					_29 += str("  ", _32._o3216b40d(_28 + 2).replace("\n", "\n  "), "\n")

		return _29


	func _o6a01382a():
		var _33 = ""
		var _34 = 0
		for _35 in positional:
			_33 += str(_34, ".  ", _35.option_name, " = ", _35.value)

			if ( !_35._odbcfcfe2()):
				_33 += " (default)"
			_33 += "\n"
			_34 += 1

		for _36 in options:
			_33 += str(_36.option_name, " = ", _36.value)

			if ( !_36._odbcfcfe2()):
				_33 += " (default)"
			_33 += "\n"
		return _33


	func _ob1db2636():
		print(_o6a01382a())


	func _oc8927296():
		var _37 = []
		for _38 in options:
			if (_38._o7cf0078f and !_38._odbcfcfe2()):
				_37.append(_38)

		for _39 in positional:
			if (_39._o7cf0078f and !_39._odbcfcfe2()):
				_37.append(_39)

		return _37


	func _o6d0ae58c():
		var _40 = ""
		for _41 in positional:
			_40 += str("[", _41.description, "] ")

		if (_40 != ""):
			_40 += " [opts] "

		return "<path to godot> -s " + script_option.value + " [opts] " + _40










var options: = OptParseOptions.new()


var banner: = ""




var _o6709a914: = "-"

var _o7a6ddc30 = []

var parsed_args = []

var values: Dictionary = {}


func _o9f790741():
	for _42 in options.options:
		var _43 = _42.option_name.lstrip("-")
		values[_43] = _42.value

	for _44 in options.positional:
		var _45 = _44.option_name.lstrip("-")
		values[_45] = _44.value


func _of4a1d3ea(_46):
	var _47 = _46.split(",")



	if (_47.size() == 1 and _47[0] == ""):
		_47 = []
	return _47


func _set_option_value(_48, _49):
	var _50 = typeof(_48.default)





	if (_50 == TYPE_INT):
		_48.value = int(_49)
	elif (_50 == TYPE_STRING):
		_48.value = str(_49)
	elif (_50 == TYPE_ARRAY):
		var _51 = _of4a1d3ea(_49)
		if ( !_48._odbcfcfe2()):
			_48.value = []
		_48.value.append_array(_51)
	elif (_50 == TYPE_BOOL):
		_48.value = !_48.default
	elif (_50 == TYPE_FLOAT):
		_48.value = float(_49)
	elif (_50 == TYPE_NIL):
		print(_48.option_name + " cannot be processed, it has a nil datatype")
	else:
		print(_48.option_name + " cannot be processed, it has unknown datatype:" + str(_50))


func _o4f98b394(_52):
	var _53 = _52.duplicate()
	var _54 = 0
	var _55 = 0

	while _54 < _53.size():
		var _56 = ""
		var _57 = ""
		var _58 = _53[_54]

		if (_o50275a9a(_58)):
			if (_58.find("=") != -1):
				var _59 = _58.split("=")
				_56 = _59[0]
				_57 = _59[1]
				var _60 = options._o4c96c6f4(_56)
				if (_60 != null):
					_53.remove_at(_54)
					_set_option_value(_60, _57)
				else:
					_54 += 1
			else:
				var _61 = options._o4c96c6f4(_58)
				if (_61 != null):
					_53.remove_at(_54)
					if (typeof(_61.default) == TYPE_BOOL):
						_set_option_value(_61, null)
					elif (_54 < _53.size() and !_o50275a9a(_53[_54])):
						_57 = _53[_54]
						_53.remove_at(_54)
						_set_option_value(_61, _57)
				else:
					_54 += 1
		else:
			if (_55 < options.positional.size()):
				_set_option_value(options.positional[_55], _58)
				_53.remove_at(_54)
				_55 += 1
			else:
				_54 += 1


	return _53





func _o50275a9a(_62) -> bool:
	return str(_62).begins_with(_o6709a914)














func add(_63, _64, _65: String) -> OptParseOption:
	var _66: String
	var _67: Array[String] = []
	var _68: OptParseOption = null

	if (typeof(_63) == TYPE_STRING):
		_66 = _63
	else:
		_66 = _63[0]
		_67.assign(_63.slice(1))

	var _69: int = _67.map(
		func(_70: String) -> bool: return options._o4c96c6f4(_70) != null
	).find(true)

	if (options._o4c96c6f4(_66) != null):
		push_error(str("Option [", _66, "] already exists."))
	elif _69 != -1:
		push_error(str("Option [", _67[_69], "] already exists."))
	else:
		_68 = OptParseOption.new(_66, _64, _65)
		options.add(_68, _67)

	return _68
















func _o77a65f37(_71, _72, _73: String) -> OptParseOption:
	var _74: = add(_71, _72, _73)
	if (_74 != null):
		_74._o7cf0078f = true
	return _74
















func _oa78f45ac(_75, _76, _77: String) -> OptParseOption:
	var _78 = null
	if (options._o4c96c6f4(_75) != null):
		push_error(str("Positional option [", _75, "] already exists."))
	else:
		_78 = OptParseOption.new(_75, _76, _77)
		options._oa78f45ac(_78)
	return _78


















func _o12e78db4(_79, _80, _81: String) -> OptParseOption:
	var _82 = _oa78f45ac(_79, _80, _81)
	if (_82 != null):
		_82._o7cf0078f = true
	return _82






func _o25bab850(_83: String) -> void :
	options._o25bab850(_83)







func get_value(_84: String):
	var _85: OptParseOption = options._o4c96c6f4(_84)

	if (_85 != null):
		return _85.value
	else:
		push_error("COULD NOT FIND OPTION " + _84)
		return null












func _oa0c135ac(_86: String):
	var _87: OptParseOption = options._o4c96c6f4(_86)

	if (_87 != null and _87._odbcfcfe2()):
		return _87.value
	else:
		return null



func get_help() -> String:
	var _88: = "---------------------------------------------------------"

	var _89: = str(_88, "\n", banner, "\n\n")
	_89 += "Usage\n-----------\n"
	_89 += "  " + options._o6d0ae58c() + "\n\n"
	_89 += "\nOptions\n-----------\n"
	_89 += options._oef3f7542()
	_89 += str(_88, "\n")
	return _89



func _o043e1d1d() -> void :
	print(get_help())








func parse(_90 = null) -> void :
	parsed_args = _90

	if (parsed_args == null):
		parsed_args = OS.get_cmdline_args()
		parsed_args.append_array(OS.get_cmdline_user_args())

	_o7a6ddc30 = _o4f98b394(parsed_args)
	_o9f790741()




func _oc8927296() -> Array:
	return options._oc8927296()

class GutParsedSingleton:
	var methods_by_name = {}
	var enums = {}
	var properties = {}
	var signals = {}
	var singleton_name = "unknown"
	var singleton_id = -1
	var base_singleton = null

	func _init(_0):
		base_singleton = _0
		var _1 = _0.get_class()
		singleton_name = _1
		singleton_id = _0.get_instance_id()

		for _2 in ClassDB.class_get_method_list(_1, true):
			methods_by_name[_2.name] = _2

		for _3 in ClassDB.class_get_enum_list(_1, true):
			for _4 in ClassDB.class_get_enum_constants(_1, _3):
				enums[_4] = _0.get(_4)




		for _5 in ClassDB.class_get_integer_constant_list(_1, true):


			enums[_5] = _0.get(_5)

		for _6 in ClassDB.class_get_property_list(_1, true):
			properties[_6.name] = _0.get(_6.name)

		for _7 in ClassDB.class_get_signal_list(_1, true):
			signals[_7.name] = _7


	func _obe413947(_8):
		var _9 = ""
		for _10 in _8.args:
			if (_9.length() > 0):
				_9 += ", "
			_9 += _10.name

		return str("signal ", _8.name, "(", _9, ")")


	func _o13840827():
		var _11 = ""
		for _12 in signals:
			if (_11.length() > 0):
				_11 += "\n"
			_11 += _obe413947(signals[_12])
		return _11


	func _o247cbce6():
		var _13 = ""
		for _14 in enums:
			_13 += str("const ", _14, " = ", enums[_14], "\n")
		return _13


	func _oc8c37a54():
		var _15 = ""



		for _16 in properties:



			if (_16.find(" ") == -1):
				_15 += str("var ", _16, " = ", singleton_name, ".", _16, "\n")
		return _15





var singletons = {}

func parse(_17):
	if ( !singletons.has(_17)):
		singletons[_17] = GutParsedSingleton.new(_17)

	return singletons[_17]

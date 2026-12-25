class_name MarkerHandler

extends RefCounted













static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_unsigned_byte()
	}



	match _1.opcode:
		Opcodes.Marker.Snapshot:
			_1["session"] = _0.read_unsigned_byte()
			_1["interval_ms"] = _0.read_short()
			_1["rows"] = _o2eee6b29(_0)

		Opcodes.Marker.Delta:
			_1["session"] = _0.read_unsigned_byte()
			_1["rows"] = _o6ea6bca9(_0)

	return _1



static func _o2eee6b29(_2: IncomingPacket) -> Array:
	var _3: Array = []
	var _4: int = _2.read_unsigned_byte()


	for _5 in _4:
		var _6: int = _2.read_unsigned_byte()

		_3.append(_ofcfe4819(_2, _6))

	return _3



static func _o6ea6bca9(_7: IncomingPacket) -> Array:
	var _8: Array = []
	var _9: int = _7.read_unsigned_byte()

	for _10 in _9:
		var _11: int = _7.read_unsigned_byte()
		var _12: int = _7.read_unsigned_byte()
		var _13: Dictionary = {}

		match _11:

			Enums.MarkerChange.Add:
				_13 = _ofcfe4819(_7, _12)


			Enums.MarkerChange.Move:
				_13 = {
					"handle": _12, 
					"x": _7.read_short(), 
					"y": _7.read_short()
				}


			Enums.MarkerChange.Update:
				_13 = {
					"handle": _12, 
					"icon": _7.read_string(), 
					"label": _7.read_string(), 
					"progress": _7.read_unsigned_byte(), 
					"flags": _7.read_unsigned_byte()
				}


			Enums.MarkerChange.Remove:
				_13 = {"handle": _12}


			_:
				break

		_13["change"] = _11

		_8.append(_13)

	return _8



static func _ofcfe4819(_14: IncomingPacket, _15: int) -> Dictionary:

	return {
		"handle": _15, 
		"key": _14.read_string(), 
		"category": _14.read_unsigned_byte(), 
		"scope": _14.read_unsigned_byte(), 
		"icon": _14.read_string(), 
		"label": _14.read_string(), 
		"x": _14.read_short(), 
		"y": _14.read_short(), 
		"progress": _14.read_unsigned_byte(), 
		"flags": _14.read_unsigned_byte(), 
		"entity": _14.read_string()
	}

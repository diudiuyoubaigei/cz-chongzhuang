class_name CommandHandler

extends RefCounted


















static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}

	if _1.opcode == Opcodes.Command.List:
		_1["commands"] = _o117e50a9(_0)

	return _1





static func _o117e50a9(_2: IncomingPacket) -> Dictionary:
	var _3: Dictionary = {}
	var _4: int = _2.read_short()

	for _5 in range(_4):
		var _6: String = _2.read_string()
		var _7: Array = []
		var _8: int = _2.read_byte()

		for _9 in range(_8):
			_7.append({
				"source": _2.read_string(), 
				"values": _2.read_string_array()
			})

		_3[_6] = _7

	return _3

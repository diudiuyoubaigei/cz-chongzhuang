class_name BillboardHandler

extends RefCounted
















static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}

	match _1.opcode:
		Opcodes.Billboard.Open:
			_1["titles"] = _0.read_string_array()

		Opcodes.Billboard.Select:
			_1["title"] = _0.read_string()
			_1["date"] = _0.read_string()
			_1["text"] = _0.read_string_array()

	return _1

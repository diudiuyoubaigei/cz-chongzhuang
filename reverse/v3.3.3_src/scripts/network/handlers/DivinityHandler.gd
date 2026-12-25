class_name DivinityHandler

extends RefCounted













static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}

	match _1.opcode:
		Opcodes.Divinity.Toggle:
			_1["key"] = _0.read_string()
			_1["status"] = _0.read_boolean()
			_1["depleted"] = _0.read_boolean()

		Opcodes.Divinity.Select:
			_1["index"] = _0.read_short()

	return _1

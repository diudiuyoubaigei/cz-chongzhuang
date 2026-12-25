class_name BubbleHandler

extends RefCounted
















static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}

	match _1.opcode:
		Opcodes.Bubble.Entity:
			_1["instance"] = _0.read_string()

		Opcodes.Bubble.Position:
			_1["x"] = _0.read_short()
			_1["y"] = _0.read_short()


	_1["message"] = _0.read_string()

	return _1

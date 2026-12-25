class_name RequestHandler

extends RefCounted













static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}

	match _1.opcode:
		Opcodes.Request.Show:
			_1["type"] = _0.read_byte()
			_1["instance"] = _0.read_string()
			_1["name"] = _0.read_string()
			_1["expires_in_ms"] = _0.read_int()
			_1["outgoing"] = _0.read_boolean()

		Opcodes.Request.Cancel:
			_1["type"] = _0.read_byte()
			_1["instance"] = _0.read_string()

	return _1

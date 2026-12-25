class_name ATMHandler

extends RefCounted













static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}

	match _1.opcode:
		Opcodes.ATM.Select:
			_1["index"] = _0.read_short()
			_1["count"] = _0.read_int()

	return _1

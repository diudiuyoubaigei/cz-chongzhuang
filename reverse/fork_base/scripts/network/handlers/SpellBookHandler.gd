class_name SpellBookHandler

extends RefCounted














static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}

	match _1.opcode:
		Opcodes.SpellBook.Select:
			_1["key"] = _0.read_string()

		Opcodes.SpellBook.Cooldown:
			_1["key"] = _0.read_string()
			_1["duration"] = _0.read_short()

	return _1

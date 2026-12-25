class_name AchievementHandler

extends RefCounted













static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}

	match _1.opcode:
		Opcodes.Achievement.Batch:
			_1["achievements"] = _0._o4247907b()

		Opcodes.Achievement.Progress:
			_1["key"] = _0.read_string()
			_1["stage"] = _0.read_short()

	return _1

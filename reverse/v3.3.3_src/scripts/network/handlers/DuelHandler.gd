class_name DuelHandler

extends RefCounted













static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}

	match _1.opcode:
		Opcodes.Duel.Open:
			_1["instance"] = _0.read_string()

		Opcodes.Duel.Accept:
			_1["instance"] = _0.read_string()

		Opcodes.Duel.Select:
			_1["index"] = _0.read_short()
			_1["count"] = _0.read_int()

		Opcodes.Duel.Add:
			_1["instance"] = _0.read_string()
			_1["index"] = _0.read_short()
			_1["key"] = _0.read_string()
			_1["count"] = _0.read_int()
			_1["enchantments"] = _0.read_enchantments()
			_1["trophy"] = _0._o01a187c5()

		Opcodes.Duel.Remove:
			_1["instance"] = _0.read_string()
			_1["index"] = _0.read_short()

		Opcodes.Duel.Restriction:
			_1["rules"] = _0.read_int()

		Opcodes.Duel.Stage:
			_1["stage"] = _0.read_byte()

		Opcodes.Duel.Result:
			_1["stage"] = _0.read_byte()
			_1["opponent_name"] = _0.read_string()

	return _1

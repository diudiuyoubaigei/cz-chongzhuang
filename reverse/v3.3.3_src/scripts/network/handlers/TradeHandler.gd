class_name TradeHandler

extends RefCounted













static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}

	match _1.opcode:
		Opcodes.Trade.Open:
			_1["instance"] = _0.read_string()

		Opcodes.Trade.Accept:
			_1["message"] = _0.read_string()

		Opcodes.Trade.Select:
			_1["index"] = _0.read_short()
			_1["count"] = _0.read_int()

		Opcodes.Trade.Add:
			_1["instance"] = _0.read_string()
			_1["index"] = _0.read_short()
			_1["key"] = _0.read_string()
			_1["count"] = _0.read_int()
			_1["enchantments"] = _0.read_enchantments()
			_1["trophy"] = _0._o01a187c5()

		Opcodes.Trade.Remove:
			_1["instance"] = _0.read_string()
			_1["index"] = _0.read_short()

		Opcodes.Trade.Stage:
			_1["stage"] = _0.read_byte()

	return _1

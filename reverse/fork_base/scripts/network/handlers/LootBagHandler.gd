class_name LootBagHandler

extends RefCounted

















static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}

	match _1.opcode:
		Opcodes.LootBag.Open:
			_1["items"] = _0._o9b99ec9b()

		Opcodes.LootBag.Take:
			_1["index"] = _0.read_short()

	return _1

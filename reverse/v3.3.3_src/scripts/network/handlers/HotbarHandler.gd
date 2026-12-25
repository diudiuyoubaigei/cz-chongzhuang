class_name HotbarHandler

extends RefCounted














static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}

	match _1.opcode:
		Opcodes.Hotbar.Update:
			_1["slot"] = _0._odbff5fd0()

		Opcodes.Hotbar.Sync:
			_1["slots"] = _0._o929efad1()

	return _1

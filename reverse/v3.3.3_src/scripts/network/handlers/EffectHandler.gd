class_name EffectHandler

extends RefCounted
















static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}

	match _1.opcode:
		Opcodes.Effect.Add, Opcodes.Effect.Remove:
			_1["type"] = _0.read_byte()

		Opcodes.Effect.Update:
			_1["effects"] = _0._o11e709e0()

	return _1

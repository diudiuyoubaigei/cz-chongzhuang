class_name AppearanceHandler

extends RefCounted













static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}

	match _1.opcode:
		Opcodes.Appearance.Update:

			_1.merge(_0._o4da1c6e9())

	return _1

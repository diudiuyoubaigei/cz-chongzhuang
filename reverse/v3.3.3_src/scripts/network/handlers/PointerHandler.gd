class_name PointerHandler

extends RefCounted













static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}

	match _1.opcode:

		Opcodes.Pointer.Entity:
			_1["instance"] = _0.read_string()
			_1["x"] = _0.read_short()
			_1["y"] = _0.read_short()

		Opcodes.Pointer.Location:
			_1["x"] = _0.read_short()
			_1["y"] = _0.read_short()

		Opcodes.Pointer.List:
			_1["list"] = _0._o40dfd8c9()


		Opcodes.Pointer.Relative:
			_1["key"] = _0.read_string()



		Opcodes.Pointer.Mobs, Opcodes.Pointer.Resources:
			_1["key"] = _0.read_string()
			_1["x1"] = _0.read_short()
			_1["y1"] = _0.read_short()
			_1["x2"] = _0.read_short()
			_1["y2"] = _0.read_short()

	return _1

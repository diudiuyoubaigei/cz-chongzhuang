class_name DialogueHandler

extends RefCounted
















static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}


	_1["source"] = _0.read_string()


	match _1.opcode:
		Opcodes.Dialogue.Open, Opcodes.Dialogue.Continue, Opcodes.Dialogue.Choice:

			_1["speaker"] = _0.read_string()
			_1["text"] = _0.read_string()
			_1["node_id"] = _0.read_string()


			var _2: bool = _0.read_boolean()

			if _2:
				var _3: int = _0.read_byte()
				var _4: Array[String] = []

				for _5 in range(_3):
					_4.append(_0.read_string())

				_1["choices"] = _4

	return _1

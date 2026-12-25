class_name SocialHandler

extends RefCounted



























static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}

	match _1.opcode:
		Opcodes.Social.List:
			_1["friends"] = _0._od0815024()
			_1["blocked"] = _0._o99b9419d()

		Opcodes.Social.Add:
			_1["type"] = _0.read_byte()
			_1["username"] = _0.read_string()
			_1["display_name"] = _0.read_string()
			_1["server_id"] = _0.read_short()

		Opcodes.Social.Remove:
			_1["type"] = _0.read_byte()
			_1["username"] = _0.read_string()

		Opcodes.Social.Status:
			_1["username"] = _0.read_string()
			_1["server_id"] = _0.read_short()

		Opcodes.Social.Rename:
			var _2: String = _0.read_string()
			var _3: String = _0.read_string()

			_1.merge({
				"username": _2, 
				"display_name": _3
			})

		Opcodes.Social.Request:
			_1["direction"] = _0.read_byte()
			_1.merge(_0._o82016ea4())

		Opcodes.Social.Resolve:
			_1["direction"] = _0.read_byte()
			_1["username"] = _0.read_string()

		Opcodes.Social.Requests:
			_1["incoming"] = _0._o5542258d()
			_1["outgoing"] = _0._o5542258d()

		Opcodes.Social.Sweetheart:
			_1["display_name"] = _0.read_string()

	return _1

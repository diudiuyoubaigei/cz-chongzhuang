class_name NotificationHandler

extends RefCounted













static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {"opcode": _0.read_byte()}

	match _1.opcode:
		Opcodes.Notification.Text:
			_1["chat_type"] = _0.read_byte()
			_1["message"] = _0.read_string()
			_1["colour"] = _0.read_string()
			_1["source"] = _0.read_string()
			_1["target"] = _0.read_string()

		Opcodes.Notification.Banner:
			_1["message"] = _0.read_string()
			_1["colour"] = _0.read_string()
			_1["sound_effect"] = _0.read_string()
			_1["duration"] = _0.read_int()

		Opcodes.Notification.VolatileBanner:
			_1["message"] = _0.read_string()
			_1["colour"] = _0.read_string()
			_1["duration"] = _0.read_int()

		Opcodes.Notification.Interface:
			_1["key"] = _0.read_string()
			_1["message"] = _0.read_string()
			_1["colour"] = _0.read_string()

	return _1

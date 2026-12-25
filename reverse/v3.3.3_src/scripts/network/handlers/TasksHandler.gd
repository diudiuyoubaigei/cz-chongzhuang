class_name TasksHandler

extends RefCounted













static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}

	match _1.opcode:
		Opcodes.Tasks.Sync:
			_1["type"] = _0.read_byte()
			_1["key"] = _0.read_string()
			_1["remaining_time"] = _0.read_string()
			_1["difficulty"] = _0.read_string()
			_1["amount"] = _0.read_short()
			_1["current_amount"] = _0.read_short()
			_1["streak"] = _0.read_short()
			_1["completed"] = _0.read_boolean()
			_1["reward_claimed"] = _0.read_boolean()
			_1["task_notifications"] = _0.read_boolean()

	return _1

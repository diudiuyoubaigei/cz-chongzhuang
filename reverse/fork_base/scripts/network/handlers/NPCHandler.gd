class_name NPCHandler

extends RefCounted















static func read(_0: IncomingPacket) -> Dictionary:
	return {
		"instance": _0.read_string(), 
		"text": _0.read_string(), 
		"is_last": _0.read_boolean()
	}

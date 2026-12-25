class_name TeleporterHandler

extends RefCounted















static func read(_0: IncomingPacket) -> Dictionary:
	return {
		"teleports": _0.read_string_array(), 
		"categories": _0.read_string_array()
	}

class_name TeleportHandler

extends RefCounted













static func read(_0: IncomingPacket) -> Dictionary:
	return {
		"instance": _0.read_string(), 
		"x": _0.read_short(), 
		"y": _0.read_short(), 
		"with_animation": _0.read_boolean()
	}

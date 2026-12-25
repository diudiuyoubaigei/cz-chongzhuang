class_name ExperienceLampHandler

extends RefCounted














static func read(_0: IncomingPacket) -> Dictionary:
	return {
		"type": _0.read_byte()
	}

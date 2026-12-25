class_name DiurnalHandler

extends RefCounted















static func read(_0: IncomingPacket) -> Dictionary:
	return {
		"progress": _0.read_double()
	}

class_name PoisonHandler

extends RefCounted















static func read(_0: IncomingPacket) -> Dictionary:
	return {
		"type": _0.read_byte()
	}

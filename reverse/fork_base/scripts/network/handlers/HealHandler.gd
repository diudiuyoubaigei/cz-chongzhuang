class_name HealHandler

extends RefCounted

















static func read(_0: IncomingPacket) -> Dictionary:
	return {
		"type": _0.read_byte(), 
		"instance": _0.read_string(), 
		"amount": _0.read_int()
	}

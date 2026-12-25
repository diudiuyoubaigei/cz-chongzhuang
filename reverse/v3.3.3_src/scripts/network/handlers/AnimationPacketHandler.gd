class_name AnimationPacketHandler

extends RefCounted












static func read(_0: IncomingPacket) -> Dictionary:
	return {
		"instance": _0.read_string(), 
		"action": _0.read_byte(), 
		"other_instance": _0.read_string(), 
		"item_key": _0.read_string()
	}

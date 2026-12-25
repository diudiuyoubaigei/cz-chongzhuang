class_name TargetHandler

extends RefCounted













static func read(_0: IncomingPacket) -> Dictionary:
	return {
		"opcode": _0.read_byte(), 
		"instance": _0.read_string()
	}

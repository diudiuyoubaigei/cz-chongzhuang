class_name SoundHandler

extends RefCounted














static func read(_0: IncomingPacket) -> Dictionary:
	return {
		"opcode": _0.read_byte(), 
		"key": _0.read_string(), 
		"instance": _0.read_string()
	}

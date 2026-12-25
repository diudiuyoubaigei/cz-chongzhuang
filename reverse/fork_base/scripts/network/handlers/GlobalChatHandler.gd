class_name GlobalChatHandler

extends RefCounted














static func read(_0: IncomingPacket) -> Dictionary:
	return {
		"opcode": _0.read_byte(), 
		"time": _0.read_int()
	}

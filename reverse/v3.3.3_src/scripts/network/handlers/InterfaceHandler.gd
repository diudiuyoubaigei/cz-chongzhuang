class_name InterfaceHandler

extends RefCounted













static func read(_0: IncomingPacket) -> Dictionary:
	return {
		"opcode": _0.read_byte(), 
		"identifier": _0.read_string()
	}

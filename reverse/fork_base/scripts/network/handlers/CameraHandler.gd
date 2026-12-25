class_name CameraHandler

extends RefCounted









const _o3e1bf3d3: int = 8










static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}

	if _1.opcode == Opcodes.Camera.Path:
		_1["key"] = _0.read_string()
		_1["bounds"] = Rect2i()


		if _0.remaining() >= _o3e1bf3d3:
			_1.bounds = Rect2i(_0.read_short(), _0.read_short(), _0.read_short(), _0.read_short())

	return _1




static func _ob7e15d1e(_2: String) -> void :
	Network.send(Packets.Camera, Opcodes.Camera.End, {"key_string": _2})

class_name EventHandler

extends RefCounted













static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}


	if _1.opcode == Opcodes.Event.Info:
		_1["info"] = _o5a683c67(_0)

	return _1





static func _o5a683c67(_2: IncomingPacket) -> Dictionary:
	var _3: JSON = JSON.new()



	if _3.parse(_2.read_long_string()) != OK or not _3.data is Dictionary:
		return {"active": false}

	return _3.data


static func _oca00a51e() -> void :
	Network.send(Packets.Event, Opcodes.Event.Request)

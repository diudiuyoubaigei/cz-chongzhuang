class_name RepairHandler

extends RefCounted













static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}


	if _1.opcode == Opcodes.Repair.List:
		_1["tokens"] = _0.read_int()
		_1["pieces"] = _o4bcc5ee0(_0)

	return _1




static func _o4bcc5ee0(_2: IncomingPacket) -> Array[Dictionary]:
	var _3: Array[Dictionary] = []
	var _4: int = _2.read_unsigned_byte()

	for _5 in range(_4):
		_3.append({
			"source": _2.read_unsigned_byte(), 
			"index": _2.read_short(), 
			"key": _2.read_string(), 
			"durability": _2.read_short(), 
			"price": _2.read_short(), 
			"full": _2.read_int()
		})

	return _3

class_name CraftingHandler

extends RefCounted


















static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}

	match _1.opcode:
		Opcodes.Crafting.Open:
			_1["type"] = _0.read_byte()
			_1["previews"] = _0._oc617b3b3()

		Opcodes.Crafting.Select:
			_1["key"] = _0.read_string()
			_1["level"] = _0.read_short()
			_1["experience"] = _0.read_short()
			_1["result"] = _0.read_short()
			_1["requirements"] = _0._ob7798497()
			_1["skills"] = _o111f7aa1(_0)

		Opcodes.Crafting.Craft:
			_1["type"] = _0.read_byte()
			_1["instance"] = _0.read_string()
			_1["key"] = _0.read_string()
			_1["count"] = _0.read_short()
			_1["total"] = _0.read_short()
			_1["duration"] = _0.read_int()

	return _1






static func _o111f7aa1(_2: IncomingPacket) -> Array[Dictionary]:
	var _3: Array[Dictionary] = []

	if _2.remaining() < 1:
		return _3

	for _4 in _2.read_byte():
		_3.append({"skill": _2.read_byte(), "experience": _2.read_short()})

	return _3

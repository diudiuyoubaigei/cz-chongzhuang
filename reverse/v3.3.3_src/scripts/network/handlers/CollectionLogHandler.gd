class_name CollectionLogHandler

extends RefCounted
















static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}

	match _1.opcode:
		Opcodes.CollectionLog.List:
			var _2: Array = []

			for _3 in range(_0.read_int()):
				_2.append(_0._o499b746d())

			_1["entries"] = _2

		Opcodes.CollectionLog.Statistics:
			_1["time_played"] = _0.read_long()
			_1["steps_taken"] = _0.read_long()
			_1["deaths"] = _0.read_int()
			_1["pvp_kills"] = _0.read_int()
			_1["pvp_deaths"] = _0.read_int()
			_1["created_at"] = _0.read_long()
			_1["skills"] = _0._oe01f81c8()
			_1["resources"] = _0._oe01f81c8()
			_1["examines"] = _0.read_string_array()
			_1["crafts"] = _0._oe01f81c8()
			_1["discoveries"] = _0._o32414d94()
			_1["enchantments"] = _0._oc80456dd()
			_1["sets"] = _0._o32414d94()
			_1["fish"] = _0._ofad972c4()


			if _0.remaining() > 0:
				_1["colosseum"] = _o6363c659(_0)

		Opcodes.CollectionLog.Completed:
			_1["entry"] = _0._o499b746d()

		Opcodes.CollectionLog.Catchup:
			_1["found"] = _0.read_int()

		Opcodes.CollectionLog.Unlock:
			_1["kind"] = _0.read_byte()
			_1["key"] = _0.read_string()
			_1["at"] = _0.read_long()

		Opcodes.CollectionLog.Fish:
			_1["entry"] = _0._oea707e12()

		Opcodes.CollectionLog.Rarity:
			var _4: Dictionary = {}


			for _5 in range(_0.read_int()):
				var _6: String = _0.read_string()

				_4[_6] = _0.read_short() / 10.0

			_1["rarity"] = _4

		Opcodes.CollectionLog.Colosseum:
			_1["colosseum"] = _o6363c659(_0)

	return _1





static func _o6363c659(_7: IncomingPacket) -> Dictionary:
	var _8: Dictionary = {}

	for _9 in range(_7.read_int()):
		var _10: String = _7.read_string()

		_8[_10] = _7.read_long()

	return _8

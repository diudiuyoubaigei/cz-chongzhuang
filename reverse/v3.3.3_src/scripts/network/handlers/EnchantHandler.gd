class_name EnchantHandler

extends RefCounted











const _o8f387368: int = 255
const _o4195d86f: int = 254









static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}

	match _1.opcode:
		Opcodes.Enchant.Select:
			_1["index"] = _0.read_short()
			_1["is_shard"] = _0.read_boolean()
			_1["is_disenchant"] = _0.read_boolean()



		Opcodes.Enchant.Odds:
			_1["item"] = _0.read_short()
			_1["shard"] = _0.read_short()
			_1["success_ppm"] = _0.read_int()
			_1["extra_ppm"] = _0.read_int()
			_1["slots"] = _0.read_unsigned_byte()
			_1["held"] = _0.read_unsigned_byte()

			var _2: Array[int] = []

			for _3 in range(_0.read_unsigned_byte()):
				_2.append(_0.read_unsigned_byte())

			_1["pool"] = _2


		Opcodes.Enchant.AutoPreview:
			_1["status"] = _0.read_unsigned_byte()
			_1["match_ppm"] = _0.read_int()
			_1["expected_shards"] = _0.read_int()
			_1["expected_cleansing"] = _0.read_int()
			_1["enough_percent"] = _0.read_unsigned_byte()


		Opcodes.Enchant.AutoProgress:
			read_run(_0, _1)


		Opcodes.Enchant.AutoEnd:
			_1["reason"] = _0.read_unsigned_byte()
			read_run(_0, _1)

	return _1





static func read_run(_4: IncomingPacket, _5: Dictionary) -> void :
	_5["shards_used"] = _4.read_int()
	_5["cleansing_used"] = _4.read_int()
	_5["successes"] = _4.read_int()
	_5["enchantments"] = _4.read_enchantments()





static func build_odds(_6: int, _7: int) -> Dictionary:
	return {
		"item_short": _6, 
		"shard_short": _7
	}










static func _o93181848(_8: int, _9: int, _10: int, _11: Array, _12: bool = false, 
		_13: bool = false) -> Dictionary:
	var _14: PackedByteArray = PackedByteArray()

	for _15 in _11:
		_14.append(int(_15.id) & 255)
		_14.append(int(_15.get("min", 0)) & 255)

	var _16: Dictionary = {
		"item_short": _8, 
		"shard_short": _9, 
		"cleansing_short": _10, 
		"count_u8": _11.size(), 
		"targets_bytes": _14
	}


	if _13:
		_16["confirmWipe_bool"] = _12

	return _16

class_name WishingWellHandler

extends RefCounted



















static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {"opcode": _0.read_byte()}

	match _1.opcode:
		Opcodes.WishingWell.Open, Opcodes.WishingWell.Update:
			_1["remaining_ms"] = _0.read_long()
			_1["total_donated"] = _0.read_long()
			_1["weekly_tokens"] = _0.read_long()

			_1["boost_level"] = _0.read_byte()
			_1["xp_percent"] = _0.read_byte()
			_1["drop_percent"] = _0.read_byte()
			_1["move_percent"] = _0.read_byte()
			_1["craft_percent"] = _0.read_byte()
			_1["enchant_percent"] = _0.read_byte()
			_1["next_level_threshold"] = _0.read_long()

			_1["week_reset_ms"] = _0.read_long()

			_1["happy_hour"] = _0.read_boolean()
			_1["happy_hour_ms"] = _0.read_long()
			_1["happy_hour_multiplier"] = _0.read_byte()

			_1["world_rank"] = _0.read_byte()
			_1["world_count"] = _0.read_byte()
			_1["champion"] = _0.read_short()

			_1["catch_up_level"] = _0.read_short()
			_1["catch_up_percent"] = _0.read_byte()

			_1["max_boost_ms"] = _0.read_long()

			_1["weekly_contributors"] = _oe3a347d6(_0)
			_1["contributors"] = _oe3a347d6(_0)
			_1["global_contributors"] = _oe3a347d6(_0)

			_1["hotspot_percent"] = _0.read_byte()
			_1["trophy_percent"] = _0.read_byte()

			_1["event_multiplier"] = _0.read_byte()

	return _1





static func _oe3a347d6(_2: IncomingPacket) -> Array:
	var _3: int = _2.read_byte()
	var _4: Array = []

	for _5 in range(_3):
		_4.append({
			"character_id": _2.read_string(), 
			"display_name": _2.read_string(), 
			"tokens": _2.read_long()
		})

	return _4

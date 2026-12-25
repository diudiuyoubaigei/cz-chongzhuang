class_name GuildWarHandler

extends RefCounted




















static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}

	match _1.opcode:
		Opcodes.GuildWar.Challenge:
			_1["identifier"] = _0.read_string()
			_1["name"] = _0.read_string()
			_1["mode"] = _0.read_byte()

			_1["minutes"] = _0.read_byte()

		Opcodes.GuildWar.Setup:
			var _2: int = _0.read_byte()

			_1["guilds"] = []

			for _3 in range(_2):
				_1.guilds.append({
					"identifier": _0.read_string(), 
					"name": _0.read_string(), 

					"present": _0.read_byte(), 
				})

			var _4: int = _0.read_byte()

			_1["durations"] = []

			for _5 in range(_4):
				_1.durations.append(_0.read_byte())

		Opcodes.GuildWar.Portal:
			_1["name_a"] = _0.read_string()
			_1["name_b"] = _0.read_string()
			_1["mode"] = _0.read_byte()
			_1["remaining_ms"] = _0.read_int()

			_1["arena_a"] = _0.read_short()
			_1["arena_b"] = _0.read_short()
			_1["online_a"] = _0.read_short()
			_1["online_b"] = _0.read_short()

			_1["side"] = _0.read_byte()

			_1["refusal"] = _0.read_byte()

		Opcodes.GuildWar.Start:
			_1["name_a"] = _0.read_string()
			_1["name_b"] = _0.read_string()
			_1["mode"] = _0.read_byte()
			_1["count_a"] = _0.read_short()
			_1["count_b"] = _0.read_short()

			_1["side"] = _0.read_byte()

		Opcodes.GuildWar.End:
			_1["winner"] = _0.read_string()
			_1["score_a"] = _0.read_short()
			_1["score_b"] = _0.read_short()

		Opcodes.GuildWar.Update, Opcodes.GuildWar.Score:
			_1["score_a"] = _0.read_short()
			_1["score_b"] = _0.read_short()
			_1["time_remaining"] = _0.read_int()


			_1["alive_a"] = _0.read_short()
			_1["alive_b"] = _0.read_short()

		Opcodes.GuildWar.Kill:
			_1["killer"] = _0.read_string()
			_1["victim"] = _0.read_string()

		Opcodes.GuildWar.Flag:
			_1["character_id"] = _0.read_string()
			_1["team"] = _0.read_string()
			_1["action"] = _0.read_byte()

		Opcodes.GuildWar.History:
			var _6: int = _0.read_byte()

			_1["history"] = []

			for _7 in range(_6):
				_1.history.append({
					"opponent": _0.read_string(), 
					"winner": _0.read_string(), 
					"mode": _0.read_byte(), 
					"score_low": _0.read_short(), 
					"score_high": _0.read_short(), 
					"rated": _0.read_boolean(), 
					"fought_at": _0.read_long(), 
				})

	return _1




static func handle(_8: Dictionary) -> void :
	NetEvents.guild_war_updated.emit(_8)

class_name PartyHandler

extends RefCounted


















static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}



	match _1.opcode:
		Opcodes.Party.Create:
			_1["owner"] = _0.read_string()
			_1["loot_share"] = _0.read_boolean()
			_1["experience_share"] = _0.read_boolean()
			_1["members"] = _oc4392854(_0)

		Opcodes.Party.Add, Opcodes.Party.Remove:
			_1["display_name"] = _0.read_string()

		Opcodes.Party.LootShare, Opcodes.Party.ExperienceShare:
			_1["state"] = _0.read_boolean()

		Opcodes.Party.Invite:
			_1["inviter_id"] = _0.read_string()
			_1["inviter_name"] = _0.read_string()
			_1["inviter_level"] = _0.read_short()
			_1["member_count"] = _0.read_byte()
			_1["capacity"] = _0.read_byte()
			_1["experience_share"] = _0.read_boolean()
			_1["loot_mode"] = _0.read_byte()
			_1["expires_in_ms"] = _0.read_int()

		Opcodes.Party.Roster:
			_1["party_id"] = _0.read_string()
			_1["leader_id"] = _0.read_string()
			_1["experience_share"] = _0.read_boolean()
			_1["loot_mode"] = _0.read_byte()
			_1["members"] = _o7f8bbf88(_0)

		Opcodes.Party.Promote:
			_1["leader_id"] = _0.read_string()

		Opcodes.Party.Settings:
			_1["experience_share"] = _0.read_boolean()
			_1["loot_mode"] = _0.read_byte()
			_1["changed_by_id"] = _0.read_string()

		Opcodes.Party.Sync:
			_1["sync"] = _o0e82ea44(_0)

		Opcodes.Party.Loot:
			_1["recipient_id"] = _0.read_string()
			_1["mob_key"] = _0.read_string()
			_1["mode"] = _0.read_byte()
			_1["items"] = _o689f6792(_0)

		Opcodes.Party.Ready:
			_1["state"] = _0.read_byte()
			_1["member_id"] = _0.read_string()
			_1["expires_in_ms"] = _0.read_int()

	return _1






static func _oc4392854(_2: IncomingPacket) -> Array:
	var _3: Array = []
	var _4: int = _2.read_byte()


	for _5 in _4:
		_3.append(_2.read_string())

	return _3





static func _o7f8bbf88(_6: IncomingPacket) -> Array:
	var _7: Array = []
	var _8: int = _6.read_byte()


	for _9 in _8:
		_7.append({
			"id": _6.read_string(), 
			"name": _6.read_string(), 
			"level": _6.read_short(), 
			"joined_at": _6.read_long()
		})

	return _7





static func _o0e82ea44(_10: IncomingPacket) -> Array:
	var _11: Array = []
	var _12: int = _10.read_unsigned_byte()


	for _13 in _12:
		_11.append({
			"id": _10.read_string(), 
			"health": _10.read_int(), 
			"max_health": _10.read_int(), 
			"level": _10.read_short(), 
			"location": _10.read_string(), 

			"flags": _10.read_unsigned_byte()
		})

	return _11





static func _o689f6792(_14: IncomingPacket) -> Array:
	var _15: Array = []
	var _16: int = _14.read_byte()


	for _17 in _16:
		_15.append({
			"key": _14.read_string(), 
			"count": _14.read_int()
		})

	return _15

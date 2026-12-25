class_name SettingsHandler

extends RefCounted













static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}


	match _1.opcode:

		Opcodes.Settings.Batch:
			var _2: int = _0.read_byte()

			_1["task_notifications"] = (_2 >> 0) & 1 == 1
			_1["guild_invites"] = (_2 >> 1) & 1 == 1
			_1["party_invites"] = (_2 >> 2) & 1 == 1
			_1["server_messages"] = (_2 >> 3) & 1 == 1
			_1["auto_retaliate"] = (_2 >> 4) & 1 == 1
			_1["beginner_achievements"] = (_2 >> 6) & 1 == 1
			_1["auto_loot"] = (_2 >> 7) & 1 == 1


			var _3: int = _0.read_byte()

			_1["objective_tracker"] = (_3 >> 0) & 1 == 1
			_1["friend_requests"] = (_3 >> 1) & 1 == 1
			_1["lectern_to_map"] = (_3 >> 2) & 1 == 1


			_1["auto_loot_rules"] = _oa34405ff(_0)



			_1["skill_tracker_pins"] = _o386dd280(_0)

		Opcodes.Settings.SkillTrackerPins:
			_1["pins"] = _o386dd280(_0)


		Opcodes.Settings.AutoLootRules:
			_1["auto_loot_rules"] = _oa34405ff(_0)


		Opcodes.Settings.AutoLootResult:
			_1["mob"] = _0.read_string()
			_1["drops"] = _o9dacf922(_0)


		Opcodes.Settings.AutoLootPreview:
			_1["total"] = _0.read_int()
			_1["item_keys"] = _0._o311da3d7()


		Opcodes.Settings.AutoLootCatalogue:
			_1["tags"] = _o77381ad1(_0)
			_1["droppable_total"] = _0.read_int()
			_1["max_values"] = _0.read_unsigned_byte()
			_1["min_odds"] = _0.read_int()
			_1["max_odds"] = _0.read_int()


		_:
			_1["state"] = _0.read_boolean()

	return _1








static func _o386dd280(_4: IncomingPacket) -> Array:
	var _5: Array = []
	var _6: int = _4.read_byte()

	for _7 in range(_6):
		_5.append({"type": _4.read_byte(), "experience": _4.read_int()})

	return _5






static func _oa34405ff(_8: IncomingPacket) -> Dictionary:
	var _9: Dictionary = {
		"default_action": _8.read_unsigned_byte(), 
		"quest_protection": _8.read_boolean(), 
		"cap": _8.read_unsigned_byte(), 
		"limit": _8.read_unsigned_byte(), 
		"carried_over": _8.read_boolean()
	}

	var _10: Array[Dictionary] = []
	var _11: int = _8.read_unsigned_byte()

	for _12 in range(_11):
		_10.append(_o5e2b5d16(_8))

	_9["rules"] = _10

	return _9






static func _o5e2b5d16(_13: IncomingPacket) -> Dictionary:
	var _14: Dictionary = {
		"action": _13.read_unsigned_byte(), 
		"status": _13.read_unsigned_byte()
	}

	var _15: Array[Dictionary] = []
	var _16: int = _13.read_unsigned_byte()

	for _17 in range(_16):
		_15.append(_of8157b0d(_13))

	_14["conditions"] = _15

	return _14






static func _of8157b0d(_18: IncomingPacket) -> Dictionary:
	var _19: Dictionary = {
		"kind": _18.read_unsigned_byte()
	}

	match _19.kind:

		Enums.AutoLootConditionKind.Item, Enums.AutoLootConditionKind.Tag, Enums.AutoLootConditionKind.Mob:
			_19["choices"] = _18._o311da3d7()


		Enums.AutoLootConditionKind.Value:
			_19["min"] = _18.read_long()
			_19["max"] = _18.read_long()


		Enums.AutoLootConditionKind.Odds:
			_19["one_in"] = _18.read_int()


		_:
			_19["choices"] = _18._od04cae8b()

	return _19





static func _o9dacf922(_20: IncomingPacket) -> Array[Dictionary]:
	var _21: Array[Dictionary] = []
	var _22: int = _20.read_unsigned_byte()

	for _23 in range(_22):
		_21.append({
			"key": _20.read_string(), 
			"count": _20.read_int(), 
			"outcome": _20.read_unsigned_byte(), 
			"rule_index": _20.read_byte()
		})

	return _21







static func _o77381ad1(_24: IncomingPacket) -> Array[Dictionary]:
	var _25: Array[Dictionary] = []
	var _26: int = _24.read_short()

	for _27 in range(_26):
		_25.append({
			"key": _24.read_string(), 
			"count": _24.read_short(), 
			"icon": _24.read_string()
		})

	return _25

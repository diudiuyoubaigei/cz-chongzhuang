class_name GuildHandler

extends RefCounted

















static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}

	match _1.opcode:
		Opcodes.Guild.Login:
			_1["identifier"] = _0.read_string()
			_1["name"] = _0.read_string()
			_1["owner"] = _0.read_string()
			_1["join_policy"] = _0.read_byte()
			_1["decoration"] = _0._o11777ddd()
			_1["type"] = _0.read_byte()
			_1["level"] = _0.read_short()
			_1["permissions"] = _0.read_long()
			_1["rank_names"] = _oa3582c9e(_0)


			_1["member_cap"] = _0.read_short()
			_1["member_total"] = _0.read_short()

			_1["percentage"] = _0.read_double()
			_1["experience"] = _0.read_long()


			_1["level_experience"] = _0.read_long()
			_1["level_requirement"] = _0.read_long()

			_1["members"] = _0._o7047fc36()

		Opcodes.Guild.Status:
			_1["username"] = _0.read_string()
			_1["display_name"] = _0.read_string()
			_1["server_id"] = _0.read_short()

		Opcodes.Guild.Leave:
			_1["username"] = _0.read_string()

		Opcodes.Guild.Rank:
			_1["username"] = _0.read_string()
			_1["rank"] = _0.read_byte()

		Opcodes.Guild.Update:
			_1["owner"] = _0.read_string()

		Opcodes.Guild.Experience:
			_1["level"] = _0.read_short()
			_1["percentage"] = _0.read_double()
			_1["experience"] = _0.read_long()
			_1["level_experience"] = _0.read_long()
			_1["level_requirement"] = _0.read_long()

		Opcodes.Guild.ChatHistory:

			var _2: int = _0.read_short()

			_1["chat_history"] = []

			for _3 in range(_2):
				_1.chat_history.append({
					"username": _0.read_string(), 
					"message": _0.read_string(), 
					"channel": _0.read_byte(), 
					"sent_at": _0.read_long()
				})

		Opcodes.Guild.Chat:
			_1["server_id"] = _0.read_short()
			_1["source"] = _0.read_string()
			_1["message"] = _0.read_string()
			_1["colour"] = _0.read_string()

			_1["channel"] = _0.read_byte()

			_1["name_icons"] = _0._o663fed79()
			_1["chat_type"] = Modules.ChatType.Guild

		Opcodes.Guild.List:


			_1["page"] = _0.read_byte()
			_1["max_page"] = _0.read_byte()

			var _4: int = _0.read_byte()

			_1["guilds"] = []

			for _5 in range(_4):
				_1.guilds.append({
					"identifier": _0.read_string(), 
					"name": _0.read_string(), 
					"members": _0.read_short(), 
					"decoration": _0._o11777ddd(), 

					"policy": _0.read_byte(), 

					"max_size": _0.read_short(), 
				})


			var _6: int = _0.read_byte()

			_1["promoted"] = []

			for _7 in range(_6):
				_1.promoted.append({
					"identifier": _0.read_string(), 
					"name": _0.read_string(), 
					"members": _0.read_short(), 
					"decoration": _0._o11777ddd(), 
					"promoted_until": _0.read_long(), 
					"policy": _0.read_byte(), 
					"max_size": _0.read_short(), 
				})

		Opcodes.Guild.Invites:

			_1["invite_direction"] = _0.read_byte()

			var _8: int = _0.read_short()

			_1["invites"] = []

			for _9 in range(_8):
				if _1.invite_direction == Modules.InviteDirection.Incoming:

					_1.invites.append({
						"identifier": _0.read_string(), 
						"name": _0.read_string(), 
						"members": _0.read_short(), 
						"decoration": _0._o11777ddd(), 
						"expires_at": _0.read_long(), 
					})
				else:
					_1.invites.append({
						"identifier": _0.read_string(), 
						"name": _0.read_string(), 
						"inviter": _0.read_string(), 
						"expires_at": _0.read_long(), 
					})

		Opcodes.Guild.Advertise:

			_1["promoted_until"] = _0.read_long()
			_1["slots_free"] = _0.read_byte()

		Opcodes.Guild.Error:
			_1["message"] = _0.read_string()

		Opcodes.Guild.JoinPolicy:
			_1["policy"] = _0.read_byte()

		Opcodes.Guild.Applications:

			_1["application_direction"] = _0.read_byte()

			var _10: int = _0.read_short()

			_1["applications"] = []



			for _11 in range(_10):
				_1.applications.append({
					"key": _0.read_string(), 
					"name": _0.read_string(), 
					"note": _0.read_string(), 
					"created_at": _0.read_long(), 
					"expires_at": _0.read_long(), 

					"approved": _0.read_boolean(), 
				})

		Opcodes.Guild.FishingPayout:

			_1["payout_action"] = _0.read_byte()

			if _1.payout_action == Modules.GuildPayoutAction.Awarded:
				_1["tokens"] = _0.read_int()
			else:
				read_fishing_payout(_0, _1)

		Opcodes.Guild.FishingContributions:
			_1.merge(_o5c9999a3(_0))

		Opcodes.Guild.DisbandDate:

			_1["disband_at"] = _0.read_long()

		Opcodes.Guild.Pricing:

			_1["create_cost"] = _0.read_int()
			_1["convert_cost"] = _0.read_int()
			_1["max_social_size"] = _0.read_short()
			_1["max_competitive_size"] = _0.read_short()
			_1["name_min_length"] = _0.read_byte()
			_1["name_max_length"] = _0.read_byte()


			_1["redecorate_cost"] = _0.read_int()


			_1["competitive_create_cost"] = _0.read_int()


			_1["advertise_cost"] = _0.read_int()
			_1["advertise_hours"] = _0.read_byte()
			_1["advertise_slots"] = _0.read_byte()

			_1["seat_cost_step"] = _0.read_int()

		Opcodes.Guild.Seat:

			_1["member_cap"] = _0.read_short()
			_1["seat_cost"] = _0.read_int()

		Opcodes.Guild.Permissions:

			_1["rank_permissions"] = []

			for _12 in range(Modules.GuildRank.size()):
				_1.rank_permissions.append(_0.read_long())

			_1["rank_names"] = _oa3582c9e(_0)

		Opcodes.Guild.TaskBoard:

			_1["task_refreshed_at"] = _0.read_long()
			_1["task_refresh_due"] = _0.read_long()


			_1["task_purchase_price"] = _0.read_int()
			_1["task_purchase_size"] = _0.read_byte()


			var _13: int = _0.read_byte()

			_1["task_offers"] = []

			for _14 in range(_13):
				_1.task_offers.append(_obbe7c1f2(_0))



			_1["task_slot_entitlement"] = _0.read_byte()
			_1["task_slot_max"] = _0.read_byte()

			var _15: int = _0.read_byte()

			_1["task_slots"] = []

			for _16 in range(_15):
				var _17: Dictionary = {
					"index": _16, 
					"occupied": _0.read_boolean(), 
					"cooldown_until": _0.read_long()
				}

				if _17.occupied:
					_17.merge(_obbe7c1f2(_0))

					_17["target"] = _0.read_int()
					_17["progress"] = _0.read_int()
					_17["accepted_at"] = _0.read_long()
					_17["expires_at"] = _0.read_long()

					var _18: int = _0.read_short()

					_17["contributions"] = []

					for _19 in range(_18):
						_17.contributions.append({
							"username": _0.read_string(), 
							"count": _0.read_int()
						})

				_1.task_slots.append(_17)

		Opcodes.Guild.Scoreboard:

			_1["kills"] = _0.read_int()
			_1["deaths"] = _0.read_int()

			var _20: int = _0.read_byte()

			_1["opponents"] = []

			for _21 in range(_20):
				_1.opponents.append({
					"identifier": _0.read_string(), 
					"events": _0.read_int()
				})

		Opcodes.Guild.BankState:

			_1["open"] = _0.read_boolean()
			_1["bank_tabs"] = _o0fe17a36(_0)

		Opcodes.Guild.BankConfig:
			_1.merge(_obe2a31cc(_0))

		Opcodes.Guild.BankLedger:
			_1["ledger_page"] = _0.read_short()

			var _22: int = _0.read_byte()

			_1["ledger_rows"] = []

			for _23 in range(_22):
				_1.ledger_rows.append({
					"created_at": _0.read_long(), 
					"actor": _0.read_string(), 
					"direction": _0.read_byte(), 
					"tab": _0.read_byte(), 
					"key": _0.read_string(), 
					"count": _0.read_int()
				})

		Opcodes.Guild.Events:
			_1["events"] = _oc32322d6(_0)

		Opcodes.Guild.Chronicle:
			_1["chronicle_page"] = _0.read_short()

			var _24: int = _0.read_byte()

			_1["chronicle_rows"] = []

			for _25 in range(_24):
				_1.chronicle_rows.append({
					"created_at": _0.read_long(), 
					"type": _0.read_byte(), 
					"actor": _0.read_string(), 
					"subject": _0.read_string(), 
					"detail": read_chronicle_detail(_0.read_string())
				})

		Opcodes.Guild.Area:
			_1.merge(_o0db0685e(_0))

		Opcodes.Guild.Decorate:


			_1["decoration_id"] = _0.read_long()
			_1["key"] = _0.read_string()
			_1["x"] = _0.read_short()
			_1["y"] = _0.read_short()
			_1["flipped"] = _0.read_boolean()
			_1["rotation"] = _0.read_short()
			_1["placed_by"] = _0.read_string()

			_1["bank"] = _0.read_boolean()

		Opcodes.Guild.RemoveDecoration:
			_1["decoration_id"] = _0.read_long()

		Opcodes.Guild.Motd:
			_1["motd"] = _0.read_string()
			_1["info"] = _0.read_string()



			var _26: int = _0.read_byte()

			_1["info_sections"] = []

			for _27 in range(_26):
				_1.info_sections.append({
					"section": _0.read_byte(), 
					"enabled": _0.read_boolean()
				})

	return _1










static func _o0db0685e(_28: IncomingPacket) -> Dictionary:
	var _29: Dictionary = {
		"open": _28.read_boolean(), 
		"current_area_key": _28.read_string(), 
		"guild_level": _28.read_short(), 
		"areas": [], 
		"recipes": []
	}

	var _30: int = _28.read_byte()

	for _31 in range(_30):
		var _32: Dictionary = {
			"key": _28.read_string(), 

			"tier": _28.read_byte(), 
			"level": _28.read_short(), 
			"currency_key": _28.read_string(), 
			"currency_amount": _28.read_int(), 
			"owned": _28.read_boolean(), 
			"unlockables": []
		}

		var _33: int = _28.read_byte()

		for _34 in range(_33):
			_32.unlockables.append({
				"key": _28.read_string(), 

				"level": _28.read_short(), 
				"currency_key": _28.read_string(), 
				"currency_amount": _28.read_int(), 
				"unlocked": _28.read_boolean(), 

				"competitive_only": _28.read_boolean()
			})

		_29.areas.append(_32)

	var _35: int = _28.read_byte()

	for _36 in range(_35):
		_29.recipes.append(_28.read_string())

	return _29






static func _oc32322d6(_37: IncomingPacket) -> Array:
	var _38: Array = []

	var _39: int = _37.read_byte()

	for _40 in range(_39):
		var _41: Dictionary = {
			"id": _37.read_long(), 
			"type": _37.read_byte(), 
			"title": _37.read_string(), 
			"detail": _37.read_string(), 
			"starts_at": _37.read_long(), 
			"own": _37.read_boolean(), 
			"counts": []
		}

		for _42 in range(Modules.GuildEventRsvp.size()):
			_41.counts.append(_37.read_short())

		_41["answered"] = _37.read_boolean()
		_41["own_status"] = _37.read_byte()

		_38.append(_41)

	return _38






static func _o0fe17a36(_43: IncomingPacket) -> Array:
	var _44: Array = []

	var _45: int = _43.read_byte()

	for _46 in range(_45):
		var _47: Dictionary = {
			"slots": _43.read_byte(), 
			"items": {}
		}

		var _48: int = _43.read_short()

		for _49 in range(_48):
			var _50: int = _43.read_short()

			_47.items[_50] = {
				"index": _50, 
				"key": _43.read_string(), 
				"count": _43.read_int()
			}

		_44.append(_47)

	return _44






static func _obe2a31cc(_51: IncomingPacket) -> Dictionary:
	var _52: int = _51.read_byte()
	var _53: int = _51.read_byte()

	var _54: Array = []

	for _55 in range(_52):
		var _56: Array = []

		for _57 in range(_53):
			_56.append({
				"deposit": _51.read_boolean(), 
				"withdraw": _51.read_boolean(), 
				"allowance": _51.read_int()
			})

		_54.append(_56)

	var _58: Dictionary = {
		"bank_rights": _54, 
		"viewer_rank": _51.read_byte(), 
		"bank_remaining": []
	}

	for _59 in range(_53):
		_58.bank_remaining.append(_51.read_int())

	return _58





static func _obbe7c1f2(_60: IncomingPacket) -> Dictionary:
	return {
		"task_key": _60.read_string(), 
		"category": _60.read_byte(), 
		"target_keys": _60.read_string_array(), 
		"required_count": _60.read_int(), 
		"level_requirement": _60.read_short(), 
		"difficulty_tier": _60.read_byte(), 
		"guild_experience": _60.read_int(), 
		"points_reward": _60.read_int()
	}





static func _oa3582c9e(_61: IncomingPacket) -> Array:
	var _62: Array = []

	for _63 in range(Modules.GuildRank.size()):
		_62.append(_61.read_string())

	return _62






static func read_chronicle_detail(_64: String) -> Dictionary:
	var _65: JSON = JSON.new()


	if _65.parse(_64) != OK or not _65.data is Dictionary:
		return {}

	return _65.data











static func read_fishing_payout(_66: IncomingPacket, _67: Dictionary) -> void :
	var _68: int = _66.read_short()

	_67["pots"] = []

	for _69 in range(_68):
		_67.pots.append({
			"payout_id": _66.read_string(), 
			"season": _66.read_string(), 
			"board": _66.read_string(), 
			"rank": _66.read_short(), 
			"tokens": _66.read_int(), 
			"distributed": _66.read_int()
		})

	var _70: int = _66.read_short()

	_67["payout_members"] = []

	for _71 in range(_70):
		_67.payout_members.append({
			"character_id": _66.read_string(), 
			"name": _66.read_string()
		})



	for _72 in _67.pots:
		_72["estimated"] = _66.read_boolean()
		_72["contributions"] = {}

		var _73: int = _66.read_short()

		for _74 in range(_73):

			var _75: String = _66.read_string()

			_72.contributions[_75] = _66.read_int()









static func _o5c9999a3(_76: IncomingPacket) -> Dictionary:
	var _77: Dictionary = {
		"season": _76.read_string(), 
		"seasons": [], 
		"members": [], 
		"boards": {}
	}


	var _78: int = _76.read_short()

	for _79 in range(_78):
		_77.seasons.append(_76.read_string())

	var _80: int = _76.read_short()

	for _81 in range(_80):
		_77.members.append({
			"character_id": _76.read_string(), 
			"name": _76.read_string(), 
			"left": _76.read_boolean(), 
			"ironman": _76.read_boolean()
		})

	var _82: int = _76.read_byte()

	for _83 in range(_82):
		var _84: Dictionary = {
			"board": _76.read_string(), 
			"total": _76.read_long(), 
			"rank": _76.read_short(), 
			"estimated": _76.read_boolean(), 
			"best": _76.read_boolean(), 
			"contributions": {}
		}

		var _85: int = _76.read_short()

		for _86 in range(_85):

			var _87: String = _76.read_string()

			_84.contributions[_87] = _76.read_long()

		_77.boards[_84.board] = _84

	return _77

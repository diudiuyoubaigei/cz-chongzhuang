class_name AdventuringHandler

extends RefCounted













static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}

	match _1.opcode:
		Opcodes.Adventuring.Open:

			_1["tokens"] = _0.read_int()


			_1["refresh_cost"] = _0.read_short()


			_1["difficulty"] = _0.read_byte()


			var _2: int = _0.read_byte()
			_1["offers"] = []

			for _3 in range(_2):
				_1.offers.append(_o4fa98593(_0))


			var _4: bool = _0.read_boolean()

			if _4:
				_1["active_task"] = _o3b1fe696(_0)


			var _5: int = _0.read_byte()
			_1["favours"] = []

			for _6 in range(_5):
				_1.favours.append(_oc370bb26(_0))


			_1["weekly_challenge_done"] = _0.read_boolean()
			_1["weekly_challenge_reset_ms"] = _0.read_long()


			_1["monthly_challenge_done"] = _0.read_boolean()
			_1["monthly_challenge_reset_ms"] = _0.read_long()


			_1["member"] = _0.read_boolean()
			_1["daily_tasks_used"] = _0.read_int()
			_1["daily_task_limit"] = _0.read_int()

		Opcodes.Adventuring.Accept:

			_1["task"] = _o3b1fe696(_0)


			_1["daily_tasks_used"] = _0.read_int()

		Opcodes.Adventuring.Progress:
			_1["current_count"] = _0.read_int()
			_1["required_count"] = _0.read_int()
			_1["completed"] = _0.read_boolean()
			_1["personal_contribution"] = _0.read_int()

		Opcodes.Adventuring.Complete:

			pass

		Opcodes.Adventuring.Claim:

			_1["experience"] = _0.read_int()
			_1["tokens"] = _0.read_int()
			_1["favour"] = _0.read_int()


			var _7: int = _0.read_byte()
			_1["offers"] = []

			for _8 in range(_7):
				_1.offers.append(_o4fa98593(_0))

		Opcodes.Adventuring.Cancel:

			_1["favour_penalty"] = _0.read_int()


			var _9: int = _0.read_byte()
			_1["offers"] = []

			for _10 in range(_9):
				_1.offers.append(_o4fa98593(_0))

		Opcodes.Adventuring.Refresh:

			_1["tokens"] = _0.read_int()


			var _11: int = _0.read_byte()
			_1["offers"] = []

			for _12 in range(_11):
				_1.offers.append(_o4fa98593(_0))

		Opcodes.Adventuring.FavourInfo:
			_1["category"] = _0.read_byte()
			_1["favour_amount"] = _0.read_int()
			_1["tasks_completed"] = _0.read_int()
			_1["tier"] = _0.read_byte()
			_1["experience_bonus"] = _0.read_int()

		Opcodes.Adventuring.Timer:
			_1["remaining_ms"] = _0.read_long()

		Opcodes.Adventuring.ToggleGroup:
			_1["success"] = _0.read_boolean()

			if _1.success:
				_1["group_mode"] = _0.read_boolean()
				_1["tokens"] = _0.read_int()

				var _13: int = _0.read_byte()
				_1["offers"] = []

				for _14 in range(_13):
					_1.offers.append(_o4fa98593(_0))
			else:
				_1["reason"] = _0.read_string()

		Opcodes.Adventuring.GroupInvite:
			_1["instance"] = _0.read_string()
			_1["name"] = _0.read_string()
			_1["category"] = _0.read_byte()
			_1["target_key"] = _0.read_string()
			_1["required_count"] = _0.read_int()
			_1["expires_in_ms"] = _0.read_int()

	return _1





static func _o4fa98593(_15: IncomingPacket) -> Dictionary:
	var _16: Dictionary = {
		"task_key": _15.read_string(), 
		"category": _15.read_byte(), 
		"target_key": _15.read_string(), 
		"required_count": _15.read_int(), 
		"featured": _15.read_boolean(), 
		"timed": _15.read_boolean(), 
		"group_task": _15.read_boolean(), 
		"weekly_challenge": _15.read_boolean(), 
		"monthly_challenge": _15.read_boolean(), 
		"bonus_multiplier": _15.read_float(), 
		"preview_experience": _15.read_int(), 
		"preview_tokens": _15.read_int(), 
		"preview_favour": _15.read_int(), 
		"time_limit": _15.read_long()
	}


	var _17: bool = _15.read_boolean()

	if _17:
		_16["chain_key"] = _15.read_string()
		_16["chain_step"] = _15.read_byte()
		_16["chain_length"] = _15.read_byte()
	else:
		_16["chain_key"] = ""
		_16["chain_step"] = 0
		_16["chain_length"] = 0

	return _16





static func _o3b1fe696(_18: IncomingPacket) -> Dictionary:
	var _19: Dictionary = {
		"task_key": _18.read_string(), 
		"category": _18.read_byte(), 
		"target_key": _18.read_string(), 
		"required_count": _18.read_int(), 
		"current_count": _18.read_int(), 
		"completed": _18.read_boolean(), 
		"featured": _18.read_boolean(), 
		"timed": _18.read_boolean(), 
		"group_task": _18.read_boolean(), 
		"personal_contribution": _18.read_int(), 
		"bonus_multiplier": _18.read_float()
	}


	if _19.timed:
		_19["remaining_ms"] = _18.read_long()


	var _20: bool = _18.read_boolean()

	if _20:
		_19["target_x"] = _18.read_short()
		_19["target_y"] = _18.read_short()
		_19["hint"] = _18.read_string()


	var _21: bool = _18.read_boolean()

	if _21:
		_19["chain_key"] = _18.read_string()
		_19["chain_step"] = _18.read_byte()
		_19["chain_length"] = _18.read_byte()
	else:
		_19["chain_key"] = ""
		_19["chain_step"] = 0
		_19["chain_length"] = 0

	return _19





static func _oc370bb26(_22: IncomingPacket) -> Dictionary:
	return {
		"category": _22.read_byte(), 
		"favour_amount": _22.read_int(), 
		"tasks_completed": _22.read_int(), 
		"tier": _22.read_byte(), 
		"experience_bonus": _22.read_int()
	}

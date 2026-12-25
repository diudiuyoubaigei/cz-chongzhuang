class_name HousingHandler

extends RefCounted













static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}

	match _1.opcode:
		Opcodes.Housing.Enter:
			var _2: String = _0.read_string()
			var _3: String = _0.read_string()
			var _4: Dictionary = {
				"username": _2, 
				"display_name": _3
			}
			_1["owner"] = _4.username
			_1["owner_display_name"] = _4.display_name
			_1["is_owner"] = _0.read_boolean()
			_1["is_roommate"] = _0.read_boolean()
			_1["privacy"] = _0.read_byte()
			_1["names"] = {}
			_1["visitors"] = _o75d04dc0(_0, _1.names)
			_1["roommates"] = _o75d04dc0(_0, _1.names)
			_1["spawn_position_x"] = _0.read_short()
			_1["spawn_position_y"] = _0.read_short()
			_1["average_rating"] = _0.read_double()
			_1["total_ratings"] = _0.read_int()
			_1["total_visitors"] = _0.read_long()
			_1["times_favorited"] = _0.read_int()
			_1["comfort"] = _o72880641(_0)
			_1["decorated"] = _0.read_boolean()

		Opcodes.Housing.Privacy:

			_1["privacy"] = _0.read_byte()

		Opcodes.Housing.HouseStats:

			_1["comfort"] = _o72880641(_0)
			_1["decorated"] = _0.read_boolean()

		Opcodes.Housing.Error:


			_1["message"] = _0.read_string()

		Opcodes.Housing.SpawnPoint:
			_1["x"] = _0.read_short()
			_1["y"] = _0.read_short()

		Opcodes.Housing.Batch:


			_1["added"] = []
			_1["removed"] = []

			var _5: Array[String] = _o3edc6de1(_0)

			for _6 in range(_0.read_short()):
				_1.added.append(_obcf12e60(_0, _5))

			for _7 in range(_0.read_short()):
				_1.removed.append(_0.read_int())

			_1["has_result"] = _0.read_boolean()

			if _1.has_result:
				_1["refusal"] = _0.read_string()
				_1["placed"] = []
				_1["refused"] = []

				for _8 in range(_0.read_short()):
					var _9: int = _0.read_short()
					_1.placed.append({"index": _9, "id": _0.read_int()})

				for _10 in range(_0.read_short()):
					var _11: int = _0.read_short()
					_1.refused.append({"index": _11, "reason": _0.read_string()})

		Opcodes.Housing.VisitorUpdate:


			_1["username"] = _0.read_string()
			_1["display_name"] = _0.read_string()
			_1["joined"] = _0.read_boolean()

		Opcodes.Housing.RoommateUpdate:


			_1["names"] = {}
			_1["roommates"] = _o75d04dc0(_0, _1.names)
			_1["changed_username"] = _0.read_string()
			_1["is_add"] = _0.read_boolean()

		Opcodes.Housing.PortalInfo:

			var _12: String = _0.read_string()
			var _13: String = _0.read_string()
			var _14: Dictionary = {
				"username": _12, 
				"display_name": _13
			}
			_1["roommate_owner"] = _14.username
			_1["roommate_owner_display_name"] = _14.display_name
			_1["open_interface"] = _0.read_boolean()
			_1["unlocked_recipes"] = _0.read_string_array()
			_1["built_unique_decorations"] = _0.read_string_array()

		Opcodes.Housing.FavoriteList, Opcodes.Housing.PublicHousesList, Opcodes.Housing.SearchHouses, Opcodes.Housing.RecentVisits:

			var _15: int = _0.read_short()
			var _16: Array = []

			for _17 in range(_15):
				_16.append(_o1d911632(_0))

			_1["houses"] = _16

		Opcodes.Housing.RateHouse:

			_1["averageRating"] = _0.read_double()
			_1["totalRatings"] = _0.read_int()
			_1["playerRating"] = _0.read_byte()

		Opcodes.Housing.LockDeposit, Opcodes.Housing.LockWithdraw:

			_1["access_level"] = _0.read_byte()
			_1["can_toggle"] = _0.read_boolean()
			_1["allowed_players"] = _0.read_string_array()

		Opcodes.Housing.BlueprintList:
			_1["blueprints"] = []

			for _18 in range(_0.read_short()):
				_1.blueprints.append(_o1f0644de(_0))

		Opcodes.Housing.Portal:


			_1["instance"] = _0.read_string()
			_1["key"] = _0.read_string()
			_1["name"] = _0.read_string()
			_1["destination"] = _0.read_string()
			_1["destinations"] = []

			for _19 in range(_0.read_byte()):
				var _20: int = _0.read_byte()
				_1.destinations.append({"warp": _20, "name": _0.read_string()})

		Opcodes.Housing.PortalRename:

			_1["refusal"] = _0.read_string()

		Opcodes.Housing.BlueprintCost:
			_1["name"] = _0.read_string()
			_1["pieces"] = _0.read_short()
			_1["cost"] = []

			for _21 in range(_0.read_short()):
				var _22: String = _0.read_string()
				var _23: int = _0.read_int()
				_1.cost.append({"key": _22, "count": _23, "available": _0.read_int()})

	return _1






static func _o3edc6de1(_24: IncomingPacket) -> Array[String]:
	var _25: Array[String] = []

	for _26 in range(_24.read_unsigned_byte()):
		_25.append(_24.read_string())

	return _25






static func _obcf12e60(_27: IncomingPacket, _28: Array[String]) -> Dictionary:
	var _29: Dictionary = {"id": _27.read_int()}

	_29["key"] = _27.read_string()
	_29["x"] = _27.read_short()
	_29["y"] = _27.read_short()
	_29["layer"] = _27.read_byte()
	_29["flipped"] = _27.read_boolean()

	var _30: int = _27.read_unsigned_byte()


	_29["placed_by"] = _28[_30] if _30 < _28.size() else ""

	return _29






static func _o72880641(_31: IncomingPacket) -> Dictionary:
	var _32: int = _31.read_short()
	var _33: Dictionary = {"total": _32, "cap": _31.read_short(), "categories": []}

	for _34 in range(_31.read_byte()):
		var _35: String = _31.read_string()
		_33.categories.append({"category": _35, "comfort": _31.read_byte()})

	return _33





static func _o1f0644de(_36: IncomingPacket) -> Dictionary:
	var _37: String = _36.read_string()
	var _38: Dictionary = {"name": _37, "pieces": _36.read_short(), "cost": []}

	for _39 in range(_36.read_short()):
		var _40: String = _36.read_string()
		_38.cost.append({"key": _40, "count": _36.read_int()})

	return _38





static func _o1d911632(_41: IncomingPacket) -> Dictionary:
	var _42: String = _41.read_string()
	var _43: String = _41.read_string()
	var _44: Dictionary = {
		"username": _42, 
		"display_name": _43
	}
	_44["isOnline"] = _41.read_boolean()
	_44["piecesCount"] = _41.read_short()
	_44["decorationsCount"] = _41.read_short()
	_44["visitorCount"] = _41.read_int()
	_44["favoritedCount"] = _41.read_short()
	_44["activeTime"] = _41.read_string()
	_44["averageRating"] = _41.read_double()
	_44["totalRatings"] = _41.read_int()
	_44["favorited"] = _41.read_boolean()
	_44["worldName"] = _41.read_string()
	_44["privacy"] = _41.read_byte()
	_44["ownerHome"] = _41.read_boolean()
	_44["decorated"] = _41.read_boolean()
	return _44






static func _o75d04dc0(_45: IncomingPacket, _46: Dictionary) -> Array:
	var _47: Array = []
	var _48: int = _45.read_short()

	for _49 in range(_48):
		var _50: String = _45.read_string()
		_46[_50] = _45.read_string()
		_47.append(_50)

	return _47

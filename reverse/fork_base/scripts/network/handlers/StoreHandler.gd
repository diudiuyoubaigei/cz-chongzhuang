class_name StoreHandler

extends RefCounted













static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}


	match _1.opcode:
		Opcodes.Store.Open:
			_1["key"] = _0.read_string()
			_1["currency"] = _0.read_string()
			_1["restricted"] = _0.read_boolean()
			_1["global"] = _0.read_boolean()
			_1["items"] = _0._o38ded5ef()


			_1["virtual"] = _0.read_boolean()

			if _1.virtual:
				_1["tokens"] = _0.read_int()


			if _1.global:
				_1["global_points"] = _0.read_long()
				_1["global_level"] = _0.read_int()
				_1["next_level_points"] = _0.read_long()
				_1["prev_level_points"] = _0.read_long()


				var _2: int = _0.read_short()
				var _3: Array = []

				for _4 in range(_2):
					_3.append({
						"name": _0.read_string(), 
						"count": _0.read_int()
					})

				_1["contributors"] = _3


			var _5: int = _0.read_short()
			var _6: Array = []

			for _7 in range(_5):
				_6.append(_0.read_string())

			_1["allowed_items"] = _6


			_1["restock_at"] = _0.read_long() if _0.remaining() >= 8 else 0

		Opcodes.Store.Buy:
			_1["currency"] = _0.read_string()
			_1["tokens"] = _0.read_int()

		Opcodes.Store.Select:
			_1["key"] = _0.read_string()
			_1["index"] = _0.read_short()
			_1["total_cost"] = _0.read_int()
			_1["count"] = _0.read_int()


			var _8: bool = _0.remaining() >= 12

			_1["held"] = _0.read_int() if _8 else -1
			_1["rate"] = _0.read_int() if _8 else -1
			_1["last_rate"] = _0.read_int() if _8 else -1

		Opcodes.Store.Update:
			_1["items"] = _0._o38ded5ef()

		Opcodes.Store.Global:
			_1["key"] = _0.read_string()
			_1["global_points"] = _0.read_long()
			_1["global_level"] = _0.read_int()
			_1["next_level_points"] = _0.read_long()
			_1["prev_level_points"] = _0.read_long()


			var _9: int = _0.read_short()
			var _10: Array = []

			for _11 in range(_9):
				_10.append({
					"name": _0.read_string(), 
					"count": _0.read_int()
				})

			_1["contributors"] = _10

		Opcodes.Store.Restrictions:
			var _12: int = _0.read_short()
			var _13: Array = []

			for _14 in range(_12):
				_13.append(_0.read_string())

			_1["restricted_tabs"] = _13


		Opcodes.Store.Featured:
			_1["items"] = _0._oae1fbb0a()

	return _1

class_name ExchangeHandler

extends RefCounted
















static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}


	match _1.opcode:
		Opcodes.Exchange.Open:
			_1["max_offers"] = _0.read_int()
			_1["token_cost"] = _0.read_int()

			_1["offers"] = _0._oa7646e34()

			_1["tax_basis_points"] = _0.read_int()

		Opcodes.Exchange.Select:
			_1["key"] = _0.read_string()
			_1["price"] = _0.read_int()

			_1["offers"] = _0._ob83f328d()

		Opcodes.Exchange.Update:
			var _2: Dictionary = _0._odf8475db()

			_2["opcode"] = _1.opcode

			return _2

		Opcodes.Exchange.Token:
			_1["max_offers"] = _0.read_int()
			_1["token_cost"] = _0.read_int()

		Opcodes.Exchange.Browse:
			_1["listings"] = _0._o4b8e9667()

		Opcodes.Exchange.Orders:
			_1["offset"] = _0.read_int()
			_1["total"] = _0.read_int()

			_1["orders"] = _0._ofe7e2242()

		Opcodes.Exchange.Trades:
			_1["offset"] = _0.read_int()
			_1["total"] = _0.read_int()

			_1["trades"] = _0._oc6ffb710()

		Opcodes.Exchange.Stats:
			_1["trades"] = _0.read_long()
			_1["buy_trades"] = _0.read_long()
			_1["sell_trades"] = _0.read_long()

			_1["gold_spent"] = _0.read_long()
			_1["gold_earned"] = _0.read_long()
			_1["tax_paid"] = _0.read_long()

			_1["items_bought"] = _0.read_long()
			_1["items_sold"] = _0.read_long()
			_1["distinct_items"] = _0.read_int()
			_1["best_trade"] = _0.read_long()

			_1["first_traded_at"] = _0.read_long()
			_1["last_traded_at"] = _0.read_long()
			_1["tax_recorded_from"] = _0.read_long()

			_1["active_orders"] = _0.read_int()
			_1["completed_orders"] = _0.read_int()
			_1["cancelled_orders"] = _0.read_int()

			_1["tax_basis_points"] = _0.read_int()
			_1["member"] = _0.read_boolean()

		Opcodes.Exchange.Chart:
			_1["key"] = _0.read_string()
			_1["hours"] = _0.read_int()
			_1["bucket_seconds"] = _0.read_int()
			_1["start_time"] = _0.read_long()
			_1["end_time"] = _0.read_long()
			_1["last_traded_at"] = _0.read_long()
			_1["last_trade_price"] = _0.read_int()
			_1["open_price"] = _0.read_int()

			_1["buckets"] = _0._o9f775f90()

		Opcodes.Exchange.Depth:
			_1["key"] = _0.read_string()

			_1["asks"] = _0._o10adc092()
			_1["bids"] = _0._o10adc092()

	return _1

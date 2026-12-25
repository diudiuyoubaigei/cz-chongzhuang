class_name GiftExchangeHandler

extends RefCounted













static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}


	if _1.opcode == Opcodes.GiftExchange.State:
		_1.merge(_ob42d9b64(_0))

	return _1





static func _ob42d9b64(_2: IncomingPacket) -> Dictionary:
	var _3: Dictionary = {
		"stage": _2.read_byte(), 
		"draw": _2.read_long(), 
		"reveal": _2.read_long()
	}

	var _4: Array[String] = []
	var _5: int = _2.read_unsigned_byte()

	for _6 in range(_5):
		_4.append(_2.read_string())

	_3["clues"] = _4
	_3["own_a"] = _2.read_string()
	_3["own_b"] = _2.read_string()
	_3["wish_a"] = _2.read_string()
	_3["wish_b"] = _2.read_string()
	_3["wrapped_key"] = _2.read_string()
	_3["wrapped_count"] = _2.read_int()
	_3["received"] = _2.read_byte()
	_3["giver"] = _2.read_string()
	_3["gift_key"] = _2.read_string()
	_3["gift_count"] = _2.read_int()
	_3["matched"] = _2.read_boolean()
	_3["can_match"] = _2.read_boolean()
	_3["elsewhere"] = _2.read_string()

	return _3

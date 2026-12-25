class_name OutgoingPacket

extends RefCounted












var buffer: PackedByteArray = []






func _init(_0: int, _1: int = -1) -> void :
	write_unsigned_byte(_0)

	if _1 > -1:
		write_byte(_1)



func write_data(_2: Dictionary) -> void :
	for _3 in _2:
		var _4: Variant = _2[_3]

		if _3.ends_with("_s8") or _3.ends_with("_byte"):
			write_byte(_4)
		elif _3.ends_with("_u8") or _3.ends_with("_unsigned_byte"):
			write_unsigned_byte(_4)
		elif _3.ends_with("_s16") or _3.ends_with("_short"):
			write_short(_4)
		elif _3.ends_with("_u16") or _3.ends_with("_unsigned_short"):
			write_unsigned_short(_4)
		elif _3.ends_with("_s32") or _3.ends_with("_int"):
			write_int(_4)
		elif _3.ends_with("_s64") or _3.ends_with("_long"):
			write_long(_4)
		elif _3.ends_with("_float"):
			write_float(_4)
		elif _3.ends_with("_double"):
			write_double(_4)
		elif _3.ends_with("_string"):
			write_string(_4)
		elif _3.ends_with("_boolean") or _3.ends_with("_bool"):
			write_boolean(_4)
		elif _3.ends_with("_short_array"):
			write_array_short(_4)
		elif _3.ends_with("_bytes"):
			write_bytes(_4)
		elif _3.ends_with("_dictionary"):

			pass
		else:
			Log.error("OutgoingPacket: Unknown data type for key \"%s\"" % _3, "Packet")


func write_byte(_5: int) -> void :
	buffer.resize(buffer.size() + 1)
	buffer.encode_s8(buffer.size() - 1, _5)


func write_unsigned_byte(_6: int) -> void :
	buffer.resize(buffer.size() + 1)
	buffer.encode_u8(buffer.size() - 1, _6)


func write_short(_7: int) -> void :
	var _8: PackedByteArray = [0, 0]

	_8.encode_s16(0, _7)
	_8.reverse()

	buffer.append_array(_8)


func write_unsigned_short(_9: int) -> void :
	var _10: PackedByteArray = [0, 0]

	_10.encode_u16(0, _9)
	_10.reverse()

	buffer.append_array(_10)


func write_int(_11: int) -> void :
	var _12: PackedByteArray = [0, 0, 0, 0]

	_12.encode_s32(0, _11)
	_12.reverse()

	buffer.append_array(_12)


func write_long(_13: int) -> void :
	var _14: PackedByteArray = [0, 0, 0, 0, 0, 0, 0, 0]

	_14.encode_s64(0, _13)
	_14.reverse()

	buffer.append_array(_14)


func write_float(_15: float) -> void :
	var _16: PackedByteArray = [0, 0, 0, 0]

	_16.encode_float(0, _15)
	_16.reverse()

	buffer.append_array(_16)


func write_double(_17: float) -> void :
	var _18: PackedByteArray = [0, 0, 0, 0, 0, 0, 0, 0]

	_18.encode_double(0, _17)
	_18.reverse()

	buffer.append_array(_18)


func write_boolean(_19: bool) -> void :
	write_byte(1 if _19 else 0)


func write_string(_20: String) -> void :
	var _21: PackedByteArray = _20.to_utf8_buffer()

	write_short(_21.size())
	buffer.append_array(_21)



func write_bytes(_22: PackedByteArray) -> void :
	buffer.append_array(_22)


func write_array_short(_23: Array) -> void :
	write_short(_23.size())

	for _24 in _23:
		if typeof(_24) == TYPE_STRING:
			if _24.is_valid_int():
				write_short(int(_24))
			else:
				write_short(-1)
		elif typeof(_24) == TYPE_INT or typeof(_24) == TYPE_FLOAT:
			write_short(int(_24))

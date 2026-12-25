class_name AbilityHandler

extends RefCounted

















static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}

	match _1.opcode:
		Opcodes.Ability.Add:

			_1["key"] = _0.read_string()
			_1["slot"] = _0.read_byte()

		Opcodes.Ability.TalentState:

			read_talent_state(_0, _1)

		Opcodes.Ability.TalentUpdate:

			_1["key"] = _0.read_string()
			_1["new_rank"] = _0.read_byte()
			_1["unspent_points"] = _0.read_int()

		Opcodes.Ability.PointEarned:

			_1["total_points"] = _0.read_int()
			_1["unspent_points"] = _0.read_int()

		Opcodes.Ability.WorkbenchOpen:



			_1["workbench_instance"] = _0.read_string()
			read_talent_state(_0, _1)

		Opcodes.Ability.Cooldown:
			_1["key"] = _0.read_string()
			_1["remaining_ms"] = _0.read_int()

		Opcodes.Ability.Active:

			_1["key"] = _0.read_string()
			_1["duration_ms"] = _0.read_int()

		Opcodes.Ability.Channel:


			_1["instance"] = _0.read_string()
			_1["key"] = _0.read_string()
			_1["duration"] = _0.read_int()

		Opcodes.Ability.Vfx:


			_1["x"] = _0.read_int()
			_1["y"] = _0.read_int()
			_1["radius"] = _0.read_int()
			_1["color"] = _0.read_string()
			_1["style"] = _0.read_string()



			_1["rotation_milli"] = _0.read_int() if _0.remaining() >= 4 else 0



			_1["instance"] = _0.read_string() if _0.remaining() >= 2 else ""

		Opcodes.Ability.Telegraph:


			_1["shape"] = _0.read_byte()
			_1["x_centi"] = _0.read_int()
			_1["y_centi"] = _0.read_int()
			_1["size_a_centi"] = _0.read_int()
			_1["size_b_centi"] = _0.read_int()
			_1["rotation_milli"] = _0.read_int()
			_1["half_angle_milli"] = _0.read_int()
			_1["duration_ms"] = _0.read_int()
			_1["color"] = _0.read_string()



			_1["impact_time"] = _0.read_long() if _0.remaining() >= 8 else 0



			_1["friendly"] = _0.read_byte() == 1 if _0.remaining() >= 1 else false



			_1["hold"] = _0.read_byte() == 1 if _0.remaining() >= 1 else false




			_1["attach_instance"] = _0.read_string() if _0.remaining() >= 2 else ""



			_1["owner_instance"] = _0.read_string() if _0.remaining() >= 2 else ""

		Opcodes.Ability.TelegraphClear:

			_1["owner_instance"] = _0.read_string()

		Opcodes.Ability.Dash:


			_1["instance"] = _0.read_string()
			_1["x"] = _0.read_int()
			_1["y"] = _0.read_int()
			_1["duration_ms"] = _0.read_int()


			_1["dash_sequence"] = _0.read_short() if _0.remaining() >= 2 else -1

		Opcodes.Ability.Lunge:



			_1["instance"] = _0.read_string()
			_1["orientation"] = _0.read_byte()
			_1["x"] = _0.read_int()
			_1["y"] = _0.read_int()
			_1["windup_ms"] = _0.read_int()
			_1["vanish_ms"] = _0.read_int()
			_1["impact_time"] = _0.read_long()

	return _1







static func read_talent_state(_2: IncomingPacket, _3: Dictionary) -> void :
	_3["respecs_remaining"] = _2.read_int()
	_3["last_respec_at_ms"] = _2.read_long()
	_3["total_points"] = _2.read_int()
	_3["unspent_points"] = _2.read_int()

	var _4: int = _2.read_short()
	var _5: Dictionary = {}

	for _6 in range(_4):
		var _7: String = _2.read_string()
		var _8: int = _2.read_byte()

		_5[_7] = _8

	_3["allocations"] = _5



	_3["free"] = _2.read_boolean()

class_name SkillHandler

extends RefCounted

















static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}

	match _1.opcode:
		Opcodes.Skill.Batch:
			_1["total_experience"] = _0.read_long()
			_1["combat_level"] = _0.read_short()
			_1["total_level"] = _0.read_short()
			_1["skills"] = []

			var _2: int = _0.read_byte()

			for _3 in range(_2):
				_1.skills.append({
					"type": _0.read_byte(), 
					"level": _0.read_short(), 
					"experience": _0.read_int(), 
					"next_experience": _0.read_int(), 
					"percentage": _0.read_double(), 
					"drain": _0.read_short()
				})

		Opcodes.Skill.Update:
			_1["type"] = _0.read_byte()
			_1["level"] = _0.read_short()
			_1["experience"] = _0.read_int()
			_1["next_experience"] = _0.read_int()
			_1["percentage"] = _0.read_double()
			_1["drain"] = _0.read_short()
			_1["with_hitsplat"] = _0.read_boolean()

	return _1

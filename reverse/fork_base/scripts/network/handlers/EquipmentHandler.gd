class_name EquipmentHandler

extends RefCounted













static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}

	match _1.opcode:
		Opcodes.Equipment.Equip:


			_1["type"] = _0.read_byte()
			_1["key"] = _0.read_string()
			_1["count"] = _0.read_int()
			_1["durability"] = _0.read_byte()
			_1["enchantments"] = _0.read_enchantments()


			_1["charges"] = _0.read_short()




			if _1.type == Modules.Equipment.Mount and _0.remaining() >= 1:
				_1["mounted"] = _0.read_boolean()

		Opcodes.Equipment.Unequip:
			_1["type"] = _0.read_byte()
			_1["count"] = _0.read_int()

		Opcodes.Equipment.Style:
			_1["attack_style"] = _0.read_byte()
			_1["attack_range"] = _0.read_double()



			_1["attack_speed"] = _0.read_int() if _0.remaining() >= 4 else 1000

		Opcodes.Equipment.Mount:
			_1["instance"] = _0.read_string()
			_1["state"] = _0.read_boolean()

		Opcodes.Equipment.Durability:
			_1["type"] = _0.read_byte()
			_1["durability"] = _0.read_byte()

		Opcodes.Equipment.SetBonus:
			var _2: int = _0.read_byte()
			var _3: Array = []

			for _4 in range(_2):
				_3.append(_0.read_string())

			_1["active_sets"] = _3

		Opcodes.Equipment.Hold:

			_1["instance"] = _0.read_string()
			_1["key"] = _0.read_string()

	return _1

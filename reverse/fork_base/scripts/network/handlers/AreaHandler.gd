class_name AreaHandler

extends RefCounted



















static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}

	match _1.opcode:
		Opcodes.Area.PVP:
			_1["instance"] = _0.read_string()
			_1["state"] = _0.read_boolean()

		Opcodes.Area.Overlay:
			_1["type"] = _0.read_byte()

			if _1.type == Opcodes.Overlay.Set:
				_1["darkness"] = _0.read_double()
				_1["filter"] = _0.read_string()
				_1["sub_type"] = _0.read_string()
				_1["shader"] = _0.read_string()
			elif _1.type == Opcodes.Overlay.Remove:
				_1["ids"] = _0._o156c9189()
			elif _1.type == Opcodes.Overlay.Lamp:
				_1["id"] = _0.read_short()
				_1["x"] = _0.read_short()
				_1["y"] = _0.read_short()
				_1["colour"] = _0.read_string()
				_1["distance"] = _0.read_int()
				_1["flicker_speed"] = _0.read_int()
				_1["diffuse"] = _0.read_double()
				_1["cone"] = _0.read_boolean()
				_1["height"] = _0.read_int()

		Opcodes.Area.Music:
			_1["song"] = _0.read_string()

		Opcodes.Area.Wastelands:
			_1["level"] = _0.read_int()

		Opcodes.Area.Minigame:
			_1["minigame"] = _0.read_byte()

		Opcodes.Area.Soundscape:
			_1["area_id"] = _0.read_short()
			_1["soundscape"] = _0.read_string()


			if not _1.soundscape.is_empty():
				_1["day_soundscape"] = _0.read_string()
				_1["night_soundscape"] = _0.read_string()
				_1["dawn_soundscape"] = _0.read_string()
				_1["dusk_soundscape"] = _0.read_string()
				_1["radius"] = _0.read_short()
				_1["directional"] = _0.read_boolean()


				if _1.radius > 0:
					_1["source_x"] = _0.read_short()
					_1["source_y"] = _0.read_short()

		Opcodes.Area.Location:
			_1["name"] = _0.read_string()

		_:
			_1["state"] = _0.read_boolean()

	return _1

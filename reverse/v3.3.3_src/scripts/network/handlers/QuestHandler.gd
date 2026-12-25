class_name QuestHandler

extends RefCounted

















static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}


	match _1.opcode:
		Opcodes.Quest.Batch:
			_1["quests"] = _0._o2d78dda4()

		Opcodes.Quest.Progress:
			_1["quest"] = _0._o625b7d5f()

		Opcodes.Quest.Track:
			var _2: int = _0.read_byte()
			var _3: Array = []

			for _4 in range(_2):
				_3.append(_0.read_string())

			_1["keys"] = _3

		Opcodes.Quest.Definition:
			_1["key"] = _0.read_string()
			_1["definition"] = _o3d94fb0e(_0)

	return _1





static func _o3d94fb0e(_5: IncomingPacket) -> Dictionary:
	var _6: Variant = JSON.parse_string(_5.read_long_string())


	if not _6 is Dictionary:
		return {}

	return _6







static func _oc1e43c70(_7: String) -> void :
	Network.send(Packets.Quest, Opcodes.Quest.Track, {"key_string": _7})

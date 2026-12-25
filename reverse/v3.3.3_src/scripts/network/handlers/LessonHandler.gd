class_name LessonHandler

extends RefCounted













static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}

	match _1.opcode:
		Opcodes.Lesson.Play:
			_1["id"] = _0.read_string()

		Opcodes.Lesson.List:
			_1["ids"] = _0.read_string_array()

		Opcodes.Lesson.Definitions:
			_1["lessons"] = _o6e87e5c7(_0)

	return _1





static func _o6e87e5c7(_2: IncomingPacket) -> Dictionary:
	var _3: Variant = JSON.parse_string(_2.read_long_string())


	if not _3 is Dictionary:
		return {}

	return _3




static func _oa42ded26(_4: String) -> void :
	Network.send(Packets.Lesson, Opcodes.Lesson.Seen, {"id_string": _4})

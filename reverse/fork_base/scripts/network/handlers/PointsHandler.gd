class_name PointsHandler

extends RefCounted

















static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"opcode": _0.read_byte()
	}

	match _1.opcode:
		Opcodes.Points.Batch:
			_1["points"] = []

			var _2: int = _0.read_byte()

			for _3 in range(_2):
				_1.points.append({
					"type": _0.read_byte(), 
					"value": _0.read_int(), 
					"max_value": _0.read_int(), 
				})

		Opcodes.Points.Update:
			_1["type"] = _0.read_byte()
			_1["value"] = _0.read_int()
			_1["max_value"] = _0.read_int()

	return _1





static func handle(_4: Dictionary) -> void :
	match _4.opcode:
		Opcodes.Points.Batch:
			for _5 in _4.points:
				emit_point(_5)

		Opcodes.Points.Update:
			emit_point(_4)




static func emit_point(_6: Dictionary) -> void :
	NetEvents.points_changed.emit(Modules.INSTANCE, _6)

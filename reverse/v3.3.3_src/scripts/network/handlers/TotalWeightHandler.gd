class_name TotalWeightHandler

extends RefCounted















static func read(_0: IncomingPacket) -> Dictionary:
	return {
		"total_weight": _0.read_double()
	}

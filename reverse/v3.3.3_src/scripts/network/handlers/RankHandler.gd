class_name RankHandler

extends RefCounted















static func read(_0: IncomingPacket) -> Dictionary:
	return {
		"rank": _0.read_byte(), 
		"active_subscription": _0.read_boolean(), 
		"membership_expiration": _0.read_long()
	}

class_name HitHandler

extends RefCounted
















static func read(_0: IncomingPacket) -> Dictionary:
	return {
		"instance": _0.read_string(), 
		"target_instance": _0.read_string(), 
		"health": _0.read_int(), 
		"type": _0.read_byte(), 
		"damage": _0.read_int(), 
		"is_aoe": _0.read_boolean(), 
		"projectile": _0.read_boolean(), 
		"effect_hit": _0.read_boolean(), 
		"combat_style": _0.read_byte(), 
		"skills": _0.read_string_array()
	}

class_name FishingHandler

extends RefCounted


































static func read(packet: IncomingPacket) -> Dictionary:
	var info: Dictionary = {
		"opcode": packet.read_byte()
	}

	match info.opcode:
		Opcodes.Fishing.Bite:
			info["window"] = packet.read_short()

		Opcodes.Fishing.Fight:
			info["run"] = packet.read_boolean()
			info["progress"] = packet.read_byte()
			info["tension"] = packet.read_byte()

		Opcodes.Fishing.Result:
			info["caught"] = packet.read_boolean()

			if info.caught:
				info["key"] = packet.read_string()
				info["weight"] = packet.read_int()
				info["trophy"] = packet.read_boolean()
				info["variant"] = packet.read_string()
				info["clean"] = packet.read_boolean()

			else:
				info["outcome"] = packet.read_byte()

		Opcodes.Fishing.Float:
			info["caster"] = packet.read_string()
			info["x"] = packet.read_int() / FishingConstants._ofedc1270
			info["y"] = packet.read_int() / FishingConstants._ofedc1270
			info["state"] = packet.read_byte()

		Opcodes.Fishing.Hotspot:
			info["water"] = packet.read_string()
			info["hotspots"] = _o4dd30b8b(packet)

		Opcodes.Fishing.Records:
			info["caught"] = packet.read_long()
			info["heaviest"] = packet.read_long()
			info["weight"] = packet.read_long()
			info["tokens"] = packet.read_long()


			info["season"] = packet.read_string()
			info["season_ends"] = packet.read_long()
			info["season_caught"] = packet.read_long()
			info["season_heaviest"] = packet.read_long()
			info["season_weight"] = packet.read_long()
			info["season_tokens"] = packet.read_long()

			info["owed"] = _o56312fb2(packet)


			info["last_season"] = packet.read_string()
			info["posts_at"] = packet.read_long()
			info["posted"] = packet.read_boolean()

		Opcodes.Fishing.Trophies:
			var offers: Array = []
			var count: int = packet.read_byte()

			for i in range(count):

				var slot: int = packet.read_short()
				var key: String = packet.read_string()
				var weight: int = packet.read_int()
				var variant: String = packet.read_string()
				var tokens: int = packet.read_int()
				var mine: bool = packet.read_boolean()

				offers.append({
					"slot": slot, 
					"key": key, 
					"weight": weight, 
					"variant": variant, 
					"tokens": tokens, 
					"mine": mine
				})

			info["offers"] = offers

		Opcodes.Fishing.Aim:
			info["caster"] = packet.read_string()
			info["raised"] = packet.read_boolean()

		Opcodes.Fishing.Catch:
			info["caster"] = packet.read_string()
			info["key"] = packet.read_string()

		Opcodes.Fishing.Snap:
			info["caster"] = packet.read_string()

		Opcodes.Fishing.Waters:
			info["fallback"] = packet.read_string()
			info["waters"] = _oc4061873(packet)

	return info









static func _o4dd30b8b(packet: IncomingPacket) -> Array:
	var hotspots: Array = []
	var count: int = packet.read_unsigned_byte()

	for i in range(count):

		var id: int = packet.read_int()
		var x: float = packet.read_int() / FishingConstants._ofedc1270
		var y: float = packet.read_int() / FishingConstants._ofedc1270
		var radius: float = packet.read_int() / FishingConstants._ofedc1270
		var remaining: int = packet.read_short()
		var archetype: String = packet.read_string()

		hotspots.append({
			"id": id, 
			"x": x, 
			"y": y, 
			"radius": radius, 
			"remaining": remaining, 
			"archetype": archetype
		})

	return hotspots






static func _oc4061873(packet: IncomingPacket) -> Array:
	var waters: Array = []
	var count: int = packet.read_short()

	for i in range(count):

		var type: String = packet.read_string()
		var x: int = packet.read_short()
		var y: int = packet.read_short()
		var width: int = packet.read_short()
		var height: int = packet.read_short()
		var polygon: Array[Vector2i] = []

		for j in range(packet.read_short()):
			var point_x: int = packet.read_short()
			var point_y: int = packet.read_short()

			polygon.append(Vector2i(point_x, point_y))

		waters.append({
			"type": type, 
			"bounds": Rect2i(x, y, width, height), 
			"polygon": polygon
		})

	return waters








static func _o56312fb2(packet: IncomingPacket) -> Array:
	var payouts: Array = []
	var count: int = packet.read_short()

	for i in range(count):

		var season: String = packet.read_string()
		var board: String = packet.read_string()
		var rank: int = packet.read_short()
		var tokens: int = packet.read_int()

		payouts.append({
			"season": season, 
			"board": board, 
			"rank": rank, 
			"tokens": tokens
		})

	return payouts




static func handle(info: Dictionary) -> void :
	NetEvents.fishing_received.emit(info)

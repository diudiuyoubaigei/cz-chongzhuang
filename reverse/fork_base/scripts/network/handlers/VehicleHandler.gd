class_name VehicleHandler

extends RefCounted

















const _o2ffb39c0: float = 100.0


const _odfe5dcce: float = 100.0


const _o2d644b25: float = 100.0


const _o3c157cd4: float = 256.0



















static func read(packet: IncomingPacket) -> Dictionary:
	var info: Dictionary = {
		"opcode": packet.read_byte()
	}

	match info.opcode:
		Opcodes.Vehicle.State:
			info["instance"] = packet.read_string()
			info["x"] = packet.read_int() / _o2ffb39c0
			info["y"] = packet.read_int() / _o2ffb39c0


			info["heading"] = packet.read_unsigned_byte() * TAU / _o3c157cd4
			info["driver"] = packet.read_string()
			info["sequence"] = packet.read_int()
			info["time"] = _o285c200a(packet)

		Opcodes.Vehicle.Correction:
			info["instance"] = packet.read_string()
			info["x"] = packet.read_int() / _o2ffb39c0
			info["y"] = packet.read_int() / _o2ffb39c0
			info["sequence"] = packet.read_int()
			info["error"] = packet.read_int() / _o2ffb39c0

		Opcodes.Vehicle.Owned:
			info["instance"] = packet.read_string()


			info["moored"] = packet.read_boolean()

		Opcodes.Vehicle.Catalogue:
			info["tiers"] = []

			var tier_count: int = packet.read_byte()



			for i in range(tier_count):
				var key: String = packet.read_string()
				var tier: Dictionary = Utils._o320bc0f7(key)

				tier["key"] = key
				tier["owned"] = packet.read_boolean()
				tier["state"] = packet.read_byte()
				tier["selected"] = packet.read_boolean()
				tier["recovery_fee"] = packet.read_int()

				_of123e16b(packet, tier)

				info.tiers.append(tier)


			info["owned_paints"] = _o9a2eb9de(packet)
			info["sale_paints"] = _o9a2eb9de(packet)


			_o9b760723(packet, info.tiers)

		Opcodes.Vehicle.Riders:
			info["instance"] = packet.read_string()
			info["riders"] = []

			var rider_count: int = packet.read_byte()

			for i in range(rider_count):
				info.riders.append({
					"instance": packet.read_string(), 
					"offset": Vector2(
						packet.read_short() / _odfe5dcce, 
						packet.read_short() / _odfe5dcce
					), 
					"orientation": packet.read_byte()
				})

			info["time"] = _o285c200a(packet)

		Opcodes.Vehicle.Seat:
			info["instance"] = packet.read_string()
			info["sequence"] = packet.read_int()
			info["offset"] = Vector2(
				packet.read_short() / _odfe5dcce, 
				packet.read_short() / _odfe5dcce
			)

		Opcodes.Vehicle.Boarded:
			info["instance"] = packet.read_string()

		Opcodes.Vehicle.Settings:
			info["instance"] = packet.read_string()
			info["tier"] = packet.read_string()
			info["axes"] = {}

			var axis_count: int = packet.read_byte()


			for i in range(axis_count):
				var permission: int = packet.read_byte()
				var level: int = packet.read_byte()
				var allowed: Array = []

				for j in range(packet.read_byte()):

					allowed.append({
						"id": packet.read_string(), 
						"name": packet.read_string()
					})

				info.axes[permission] = {
					"level": level, 
					"allowed": allowed
				}



			info["notice"] = packet.read_string() if packet.read_boolean() else ""

		Opcodes.Vehicle.Nearby:
			info["hulls"] = []

			var hull_count: int = packet.read_byte()

			for i in range(hull_count):

				var instance: String = packet.read_string()
				var tier: String = packet.read_string()
				var owner: String = packet.read_string()
				var crew: int = packet.read_byte()
				var capacity: int = packet.read_byte()

				info.hulls.append({
					"instance": instance, 
					"tier": tier, 
					"owner": owner, 
					"crew": crew, 
					"capacity": capacity
				})

		Opcodes.Vehicle.Overboard:
			info["instance"] = packet.read_string()
			info["key"] = packet.read_string()
			info["x"] = packet.read_int() / _o2ffb39c0
			info["y"] = packet.read_int() / _o2ffb39c0


			info["shatter"] = packet.read_boolean()

	return info









static func _of123e16b(packet: IncomingPacket, tier: Dictionary) -> void :

	tier["speed_level"] = packet.read_byte()
	tier["turn_level"] = packet.read_byte()
	tier["hold_level"] = packet.read_byte()
	tier["crew_level"] = packet.read_byte()
	tier["stack_level"] = packet.read_byte()

	tier["livery"] = _o5507b900(packet)


	tier["speed"] = packet.read_short()
	tier["turn"] = packet.read_short() / _o2d644b25
	tier["crew"] = packet.read_byte()
	tier["hold"] = packet.read_byte()


	tier["stack"] = packet.read_short()


	tier["speed_cost"] = packet.read_int()
	tier["turn_cost"] = packet.read_int()
	tier["hold_cost"] = packet.read_int()
	tier["crew_cost"] = packet.read_int()
	tier["stack_cost"] = packet.read_int()


	tier["speed_max"] = packet.read_byte()
	tier["turn_max"] = packet.read_byte()
	tier["hold_max"] = packet.read_byte()
	tier["crew_max"] = packet.read_byte()
	tier["stack_max"] = packet.read_byte()







static func _o5507b900(packet: IncomingPacket) -> Dictionary:
	var livery: Dictionary = BoatLivery.create()


	for part in BoatLivery.PARTS:
		livery[part] = packet.read_string()

	livery[BoatLivery._oba96718a] = packet.read_byte()
	livery[BoatLivery._o8fe164c4] = packet.read_byte()

	return livery







static func _o9a2eb9de(packet: IncomingPacket) -> Array[String]:
	var paints: Array[String] = []


	if packet.remaining() <= 0:
		return paints

	for i in range(packet.read_byte()):
		paints.append(packet.read_string())

	return paints










static func _o9b760723(packet: IncomingPacket, tiers: Array) -> void :
	for tier in tiers:
		tier["pre_sale"] = false


	if packet.remaining() <= 0:
		return

	for i in range(packet.read_byte()):

		var key: String = packet.read_string()
		var discount: int = packet.read_byte()
		var full_price: int = packet.read_int()
		var price: int = packet.read_int()
		var membership: int = Enums.SubscriptionTier.None
		var ladder: Array[Dictionary] = []


		if packet.remaining() > 0:
			var rungs: int = packet.read_byte()

			membership = packet.read_byte()

			for j in range(rungs):
				var rung_discount: int = packet.read_byte()
				var rung_price: int = packet.read_int()

				ladder.append({"discount": rung_discount, "price": rung_price})

		for tier in tiers:

			if tier.key != key:
				continue

			tier["pre_sale"] = true
			tier["discount"] = discount
			tier["full_price"] = full_price
			tier["price"] = price
			tier["membership"] = membership
			tier["ladder"] = ladder






static func _o285c200a(packet: IncomingPacket) -> int:

	if packet.remaining() < 8:
		return -1

	return packet.read_long()




static func handle(info: Dictionary) -> void :
	NetEvents.vehicle_received.emit(info)

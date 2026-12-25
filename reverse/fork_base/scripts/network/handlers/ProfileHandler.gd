class_name ProfileHandler

extends RefCounted

















const _o64b657bb: int = 4294967295















static func read(packet: IncomingPacket) -> Dictionary:
	var info: Dictionary = {
		"opcode": packet.read_byte()
	}

	match info.opcode:

		Opcodes.Profile.View:
			info.merge(_o703f3c36(packet))


		Opcodes.Profile.State:
			info.merge(_ob42d9b64(packet))


		Opcodes.Profile.Unlock:
			info["kind"] = packet.read_byte()
			info["key"] = packet.read_string()
			info["tier"] = packet.read_byte()


		Opcodes.Profile.Definitions:
			info["definitions"] = _o6e87e5c7(packet)

	return info





static func handle(info: Dictionary) -> void :
	match info.opcode:

		Opcodes.Profile.View:
			NetEvents.profile_view_received.emit(info)


		Opcodes.Profile.State:
			NetEvents.profile_state_received.emit(info)


		Opcodes.Profile.Unlock:
			NetEvents.profile_unlocked.emit(info)


		Opcodes.Profile.Definitions:
			NetEvents.profile_definitions_received.emit(info)



















static func _o703f3c36(packet: IncomingPacket) -> Dictionary:
	var view: Dictionary = {
		"reason": packet.read_byte()
	}


	if view.reason != Enums.ProfileRefusal.None:
		return view

	view["own"] = packet.read_boolean()
	view["online"] = packet.read_boolean()
	view["world"] = packet.read_short()
	view["character_id"] = packet.read_string()
	view["display_name"] = packet.read_string()
	view["last_seen"] = packet.read_long()
	view["account_type"] = packet.read_byte()
	view["rank"] = packet.read_byte()
	view["guild"] = _o69a9e0ce(packet)
	view["icons"] = packet._o663fed79()
	view["featured"] = packet.read_string_array()
	view["badges"] = _o5cd0e223(packet)
	view["frame"] = packet.read_string()
	view["banner"] = packet.read_string()
	view["primary"] = packet.read_int()
	view["accent"] = packet.read_int()
	view["board"] = _oaf3e1749(packet)
	view["values"] = _odf8479b9(packet)
	view["privacy"] = packet.read_byte()
	view["appearance"] = packet._o4da1c6e9()
	view["equipment"] = _ofc517b5d(packet)
	view["skills"] = _o83111769(packet)
	view["pets"] = _o4ae9a289(packet)

	return view







static func _o4ae9a289(packet: IncomingPacket) -> Array[Dictionary]:
	var pets: Array[Dictionary] = []


	if packet.remaining() < 1:
		return pets

	var count: int = packet.read_unsigned_byte()

	for i in range(count):
		var pet: Dictionary = {
			"key": packet.read_string(), 
			"name": packet.read_string(), 
			"level": packet.read_unsigned_byte(), 
			"slots_max": packet.read_unsigned_byte()
		}
		var perks: Array[String] = []

		for slot in range(PetHandler._o5eccee40):
			perks.append(packet.read_string())

		pet["perks"] = perks
		pets.append(pet)

	return pets






static func _o69a9e0ce(packet: IncomingPacket) -> Dictionary:
	var guild: Dictionary = {}
	var guild_name: String = packet.read_string()


	if guild_name.is_empty():
		return guild

	guild["name"] = guild_name
	guild["rank"] = packet.read_byte()
	guild["rank_name"] = packet.read_string()

	return guild





static func _o5cd0e223(packet: IncomingPacket) -> Array:
	var badges: Array = []
	var count: int = packet.read_short()

	for i in range(count):
		var badge: Dictionary = {}

		badge["family"] = packet.read_string()
		badge["tier"] = packet.read_byte()
		badge["completed"] = packet.read_long()

		badges.append(badge)

	return badges




static func _oaf3e1749(packet: IncomingPacket) -> Array:
	var board: Array = []
	var count: int = packet.read_unsigned_byte()

	for i in range(count):
		board.append(packet.read_byte())

	return board






static func _odf8479b9(packet: IncomingPacket) -> Dictionary:
	var values: Dictionary = {}
	var count: int = packet.read_unsigned_byte()

	for i in range(count):
		var block: int = packet.read_byte()
		var amount: int = packet.read_unsigned_byte()
		var numbers: Array = []

		for j in range(amount):
			numbers.append(packet.read_long())


		if numbers.is_empty():
			continue


		values[block] = numbers[0] if numbers.size() == 1 else numbers

	return values






static func _ofc517b5d(packet: IncomingPacket) -> Array[Dictionary]:
	var slots: Array[Dictionary] = []
	var worn: Dictionary = packet._o259cef6e()

	for type in worn:
		var slot: Dictionary = worn[type]

		slot["type"] = type
		slots.append(slot)

	return slots






static func _o83111769(packet: IncomingPacket) -> Dictionary:
	var skills: Dictionary = {}

	skills["total_experience"] = packet.read_long()
	skills["combat_level"] = packet.read_short()
	skills["total_level"] = packet.read_short()
	skills["skills"] = packet._o83111769()

	return skills












static func _ob42d9b64(packet: IncomingPacket) -> Dictionary:
	var state: Dictionary = {}
	var caps: Dictionary = {}

	state["badges"] = _o5cd0e223(packet)
	state["progress"] = _o60eaa56c(packet)
	state["frames"] = packet.read_string_array()
	state["banners"] = packet.read_string_array()
	state["loadout"] = _o52ee9ac5(packet)
	state["tier"] = packet.read_byte()

	caps["icons"] = packet.read_byte()
	caps["storedIcons"] = packet.read_byte()
	caps["featured"] = packet.read_byte()
	caps["board"] = packet.read_byte()

	state["caps"] = caps

	return state




static func _o60eaa56c(packet: IncomingPacket) -> Dictionary:
	var progress: Dictionary = {}
	var count: int = packet.read_int()

	for i in range(count):
		var stat: String = packet.read_string()

		progress[stat] = packet.read_long()

	return progress








static func _o52ee9ac5(packet: IncomingPacket) -> Dictionary:
	var loadout: Dictionary = {}

	loadout["icons"] = packet.read_string_array()
	loadout["accountIcon"] = packet.read_boolean()
	loadout["featured"] = packet.read_string_array()
	loadout["frame"] = packet.read_string()
	loadout["banner"] = packet.read_string()
	loadout["primary"] = packet.read_int() & _o64b657bb
	loadout["accent"] = packet.read_int() & _o64b657bb
	loadout["board"] = _oaf3e1749(packet)
	loadout["privacy"] = packet.read_byte()
	loadout["askedIcons"] = packet.read_boolean()
	loadout["page"] = packet.read_byte()

	return loadout





static func _o6e87e5c7(packet: IncomingPacket) -> Dictionary:
	var parsed: Variant = JSON.parse_string(packet.read_long_string())


	if not parsed is Dictionary:
		return {}

	return parsed

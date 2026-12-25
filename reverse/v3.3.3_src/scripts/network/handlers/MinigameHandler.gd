class_name MinigameHandler

extends RefCounted













static func read(packet: IncomingPacket) -> Dictionary:
	var info: Dictionary = {"opcode": packet.read_byte()}

	match info.opcode:
		Opcodes.Minigame.Spectate:
			info["instances"] = _of7d88c30(packet)
		Opcodes.Minigame.Update:
			read_update(packet, info)
		Opcodes.Minigame.Draft:
			read_draft(packet, info)
		Opcodes.Minigame.Hub:
			read_hub(packet, info)
		Opcodes.Minigame.Profile:
			read_profile(packet, info)
		Opcodes.Minigame.Result:
			read_result(packet, info)

	return info





static func _of7d88c30(packet: IncomingPacket) -> Array:
	var count: int = packet.read_short()
	var instances: Array = []

	for i in range(count):
		var owner_id: String = packet.read_string()
		var owner_display_name: String = packet.read_string()

		instances.append({
			"owner": owner_id, 
			"owner_display": owner_display_name, 
			"wave": packet.read_int(), 
			"party_size": packet.read_int(), 
			"difficulty": packet.read_byte(), 
			"peril": packet.read_short()
		})

	return instances







static func read_update(packet: IncomingPacket, info: Dictionary) -> void :
	info["participant"] = packet.read_boolean()
	info["draft_pending"] = packet.read_boolean()
	info["practice"] = packet.read_boolean()
	info["phase"] = packet.read_byte()
	info["wave"] = packet.read_short()
	info["max_waves"] = packet.read_short()
	info["act"] = packet.read_byte()
	info["environment"] = packet.read_string()
	info["difficulty"] = packet.read_byte()
	info["peril"] = packet.read_short()
	info["tokens"] = packet.read_int()
	info["laurels"] = packet.read_int()
	info["streak"] = packet.read_byte()
	info["intermission"] = packet.read_short()
	info["mutator"] = packet.read_byte()
	info["class"] = packet.read_byte()
	info["points"] = packet.read_short()

	var count: int = packet.read_byte()
	var modifiers: Dictionary = {}

	for i in range(count):
		var modifier: int = packet.read_byte()

		modifiers[modifier] = packet.read_byte()

	info["modifiers"] = modifiers

	var boons: Array[int] = []

	for i in range(packet.read_byte()):
		boons.append(packet.read_byte())

	info["boons"] = boons


	if info.participant:
		read_arena_levels(packet, info)
	else:
		info["levels"] = {}
		info["axes"] = []



	info["fallen"] = packet.read_boolean() if packet.remaining() >= 1 else false
	info["wave_seconds"] = packet.read_short() if packet.remaining() >= 2 else ColosseumState._oa66d025e



	info["point_levels"] = packet.read_short() if packet.remaining() >= 2 else 0



	info["spell_levels"] = _ocadef13f(packet) if packet.remaining() >= 1 else {}



	info["heal_shares"] = _oc3051646(packet) if packet.remaining() >= 1 else {}



	info["effective_levels"] = _o09297476(packet) if packet.remaining() >= 1 else {}





static func _ocadef13f(packet: IncomingPacket) -> Dictionary:
	var levels: Dictionary = {}

	for i in range(packet.read_byte()):
		var key: String = packet.read_string()

		levels[key] = packet.read_short()

	return levels






static func _o09297476(packet: IncomingPacket) -> Dictionary:
	var levels: Dictionary = {}

	for i in range(packet.read_byte()):
		var skill: int = packet.read_byte()

		levels[skill] = packet.read_short()

	return levels






static func _oc3051646(packet: IncomingPacket) -> Dictionary:
	var shares: Dictionary = {}

	for i in range(packet.read_byte()):
		var key: String = packet.read_string()

		shares[key] = packet.read_string().to_float()

	return shares





static func read_draft(packet: IncomingPacket, info: Dictionary) -> void :
	info["drafter"] = packet.read_string()
	info["drafter_name"] = packet.read_string()
	info["yours"] = packet.read_boolean()

	var count: int = packet.read_byte()
	var offers: Array = []

	for i in range(count):
		offers.append({
			"modifier": packet.read_byte(), 
			"rank": packet.read_byte(), 
			"peril": packet.read_short(), 
			"laurels": packet.read_short()
		})

	info["offers"] = offers







static func read_hub(packet: IncomingPacket, info: Dictionary) -> void :
	info["seconds"] = packet.read_short()
	info["tokens"] = packet.read_int()
	info["points"] = packet.read_short()
	info["ready"] = packet.read_boolean()
	info["rerolled"] = packet.read_boolean()
	info["fallen"] = packet.read_boolean()
	info["ready_count"] = packet.read_byte()
	info["alive_count"] = packet.read_byte()

	read_arena_levels(packet, info)

	var offer: Array = []

	for i in range(packet.read_byte()):
		offer.append({
			"boon": packet.read_byte(), 
			"rarity": packet.read_byte(), 
			"peril": packet.read_short(), 
			"laurels": packet.read_short(), 
			"tokens": packet.read_int()
		})

	info["offer"] = offer

	var alchemist: Array = []

	for i in range(packet.read_byte()):
		alchemist.append({
			"key": packet.read_string(), 
			"waves": packet.read_byte(), 
			"price": packet.read_int()
		})

	info["alchemist"] = alchemist

	var general: Array = []

	for i in range(packet.read_byte()):
		general.append({
			"key": packet.read_string(), 
			"item": packet.read_string(), 
			"count": packet.read_short(), 
			"price": packet.read_int()
		})

	info["general"] = general
	info["point_price"] = packet.read_int()
	info["revive_price"] = packet.read_int()
	info["reroll_price"] = packet.read_int()



	info["point_levels"] = packet.read_short() if packet.remaining() >= 2 else 0





static func read_profile(packet: IncomingPacket, info: Dictionary) -> void :
	info["completions"] = packet.read_int()
	info["best_laurels"] = packet.read_int()
	info["best_party_laurels"] = packet.read_int()
	info["best_wave"] = packet.read_short()
	info["best_peril"] = packet.read_short()
	info["fastest_clear"] = packet.read_int()
	info["veteran_required"] = packet.read_byte()
	info["champion_required"] = packet.read_byte()
	info["warrior_completions"] = packet.read_int()
	info["mage_completions"] = packet.read_int()
	info["ranger_completions"] = packet.read_int()
	info["class"] = packet.read_byte()
	info["runs_left"] = packet.read_byte()
	info["daily_runs"] = packet.read_byte()
	info["learner"] = packet.read_boolean()
	info["best_act"] = packet.read_byte()





static func read_result(packet: IncomingPacket, info: Dictionary) -> void :
	info["outcome"] = packet.read_byte()
	info["tokens"] = packet.read_int()
	info["laurels"] = packet.read_int()
	info["waves"] = packet.read_short()
	info["kills"] = packet.read_int()
	info["peril"] = packet.read_short()
	info["seconds"] = packet.read_int()
	info["class"] = packet.read_byte()
	info["boons"] = packet.read_byte()
	info["spent"] = packet.read_int()






static func read_arena_levels(packet: IncomingPacket, info: Dictionary) -> void :
	var levels: Dictionary = {}

	for i in range(packet.read_byte()):
		var skill: int = packet.read_byte()

		levels[skill] = packet.read_short()

	info["levels"] = levels

	var axes: Array[int] = []

	for i in range(packet.read_byte()):
		axes.append(packet.read_byte())

	info["axes"] = axes

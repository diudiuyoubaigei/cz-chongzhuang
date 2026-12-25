extends GutTest












var saved_packer: RefCounted = null






const _ofcd39658: String = "res://scenes/entities/player.tscn"
const _o89ca83f6: String = "Player Animation"


const _o09e16f6f: String = "res://scenes/gui/elements/skills.tscn"


const _o0ee6bff5: int = 18


const PLAYER_INSTANCE: String = "1-arena"
const _o6496500d: String = "1-unspawned"


const REAL_LEVEL: int = 96
const _ofb3b8f98: int = 31


const _o477d58a2: Dictionary = {
	Modules.Skills.Health: 40, Modules.Skills.Accuracy: 15, Modules.Skills.Strength: 15, 
	Modules.Skills.Defense: 15, Modules.Skills.Divinity: 10
}


const _o3051e4e2: Dictionary = {
	Modules.Skills.Health: 40, Modules.Skills.Defense: 15, Modules.Skills.Divinity: 10, Modules.Skills.Magic: 15
}


const WARRIOR_AXES: Array[int] = [Modules.Skills.Strength, Modules.Skills.Defense, Modules.Skills.Divinity]







func _o7594f807() -> void :
	StateHub.colosseum.clear()

	saved_packer = Network.packer
	Network.packer = EchoPacker.new()
	Network.send_queue.clear()


func _o8d502f94() -> void :
	StateHub.colosseum.clear()

	Network.packer = saved_packer
	Network.send_queue.clear()




func make_player() -> Player:
	var player: Player = (load(_ofcd39658) as PackedScene).instantiate() as Player
	var rig: PlayerAnimation = player.get_node(_o89ca83f6) as PlayerAnimation


	for stock in [rig.shadow_sprite, rig.base_sprite, rig.mask_sprite]:
		autofree(stock)

	add_child_autofree(player)

	for equipment in rig.equipments.values():
		autofree(equipment)

	for layer in rig.shadow_caster.layers:
		autofree(layer)

	player._o97410544({
		"instance": PLAYER_INSTANCE, 
		"x": 10.0, 
		"y": 12.0, 
		"name": "Thessaly", 
		"movement_speed": 250, 
		"level": REAL_LEVEL, 
		"pvp": false, 
		"rank": Modules.Ranks.None, 
		"account_type": Modules.AccountType.Normal, 
		"name_icons": [], 
		"equipments": {}, 
		"appearance": {}, 
		"guild": {}, 
		"element_statuses": []
	})

	return player





func _o6bce35e8(entries: Array) -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Update)

	outgoing.write_short(entries.size())

	for entry in entries:
		outgoing.write_string(entry[0])
		outgoing.write_byte(1)
		outgoing.write_byte(_o0ee6bff5)
		outgoing.write_short(entry[1])

	return IncomingPacket.new(outgoing.buffer)





func read_update(controller: EntityController, packet: IncomingPacket) -> void :
	var count: int = packet.read_short()

	for i in range(count):
		controller._o2869cf70(packet.read_string(), packet)








func _o42188376(phase: int, levels: Dictionary = _o477d58a2, participant: bool = true, 
		type: int = Modules.ColosseumClass.Warrior, points: int = 0) -> Dictionary:
	return {
		"opcode": Opcodes.Minigame.Update, 
		"participant": participant, 
		"draft_pending": false, 
		"practice": false, 
		"phase": phase, 
		"wave": 5, 
		"max_waves": 40, 
		"act": 1, 
		"environment": "colosseum", 
		"difficulty": Modules.ColosseumDifficulty.Normal, 
		"peril": 0, 
		"tokens": 0, 
		"laurels": 0, 
		"streak": 0, 
		"intermission": 1800, 
		"mutator": Modules.ColosseumMutator.None, 
		"class": type, 
		"points": points, 
		"modifiers": {}, 
		"boons": [], 
		"levels": levels if participant else {}, 
		"axes": WARRIOR_AXES if participant else []
	}









func _o276c7901(participant: bool, tail: bool = false, fallen: bool = false, wave_seconds: int = -1) -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Minigame, Opcodes.Minigame.Update)

	outgoing.write_boolean(participant)
	outgoing.write_boolean(false)
	outgoing.write_boolean(false)
	outgoing.write_byte(Modules.ColosseumPhase.Combat)
	outgoing.write_short(2)
	outgoing.write_short(40)
	outgoing.write_byte(1)
	outgoing.write_string("colosseum")
	outgoing.write_byte(Modules.ColosseumDifficulty.Normal)
	outgoing.write_short(10)
	outgoing.write_int(7)
	outgoing.write_int(120)
	outgoing.write_byte(1)
	outgoing.write_short(0)
	outgoing.write_byte(Modules.ColosseumMutator.None)
	outgoing.write_byte(Modules.ColosseumClass.Warrior if participant else Modules.ColosseumClass.None)
	outgoing.write_short(0)
	outgoing.write_byte(1)
	outgoing.write_byte(0)
	outgoing.write_byte(1)
	outgoing.write_byte(1 if participant else 0)


	if participant:
		outgoing.write_byte(2)
		outgoing.write_byte(_o477d58a2.size())

		for skill in _o477d58a2:
			outgoing.write_byte(skill)
			outgoing.write_short(_o477d58a2[skill])

		outgoing.write_byte(WARRIOR_AXES.size())

		for axis in WARRIOR_AXES:
			outgoing.write_byte(axis)


	if tail:
		outgoing.write_boolean(fallen)
		outgoing.write_short(wave_seconds)

	return IncomingPacket.new(outgoing.buffer)





func _o265b0d50(levels: Dictionary, points: int) -> Dictionary:
	return {
		"opcode": Opcodes.Minigame.Hub, 
		"seconds": 1800, 
		"tokens": 0, 
		"points": points, 
		"ready": false, 
		"rerolled": false, 
		"fallen": false, 
		"ready_count": 0, 
		"alive_count": 1, 
		"levels": levels, 
		"axes": [Modules.Skills.Strength, Modules.Skills.Defense, Modules.Skills.Divinity], 
		"offer": [], 
		"alchemist": [], 
		"general": [], 
		"point_price": 10, 
		"revive_price": 50, 
		"reroll_price": 25
	}


func _o77ac3753() -> Skills:
	var skills: Skills = (load(_o09e16f6f) as PackedScene).instantiate() as Skills

	add_child_autofree(skills)

	return skills




func _oc8eeb466(skills: Skills) -> Dictionary:
	var shown: Dictionary = {}

	for type in skills._oee47e40f:
		var row: SkillElement = skills._oee47e40f[type]

		shown[type] = row.level_label.get_parsed_text()

	return shown





func _ob6b53635() -> void :
	var player: Player = make_player()
	var controller: EntityController = autofree(EntityController.new())
	var packet: IncomingPacket = _o6bce35e8([[PLAYER_INSTANCE, _ofb3b8f98]])

	controller.track_entity(PLAYER_INSTANCE, player)

	assert_eq(player.entity_info.level, REAL_LEVEL, "spawned at the real level")

	read_update(controller, packet)

	assert_eq(Modules.UpdateFlag.CombatLevel, _o0ee6bff5, "appended after Variety, as on the server")
	assert_eq(player.level, _ofb3b8f98, "the short is the level")
	assert_eq(player.entity_info.level, _ofb3b8f98, "and the name shows it")
	assert_eq(packet.remaining(), 0, "every byte of the packet is read")

	read_update(controller, _o6bce35e8([[PLAYER_INSTANCE, REAL_LEVEL]]))

	assert_eq(player.entity_info.level, REAL_LEVEL, "the exit puts the real level back")


func _oe6bcaf07() -> void :
	var player: Player = make_player()
	var controller: EntityController = autofree(EntityController.new())
	var packet: IncomingPacket = _o6bce35e8([[_o6496500d, 12], [PLAYER_INSTANCE, _ofb3b8f98]])

	controller.track_entity(PLAYER_INSTANCE, player)

	read_update(controller, packet)

	assert_eq(packet.remaining(), 0, "every byte of the packet is read")
	assert_eq(player.level, _ofb3b8f98, "the entry after it reads its own flag")
	assert_true(controller.update_flag_queue.has(_o6496500d), "the flag waits for its player")




func _o20532346() -> void :
	var packet: IncomingPacket = _o276c7901(true)
	var info: Dictionary = MinigameHandler.read(packet)

	assert_eq(info.opcode, Opcodes.Minigame.Update)
	assert_eq_deep(info.boons, [2])
	assert_eq_deep(info.levels, _o477d58a2)
	assert_eq_deep(info.axes, WARRIOR_AXES)
	assert_eq(packet.remaining(), 0, "every byte of the packet is read")


func _o4d7e75ef() -> void :
	var packet: IncomingPacket = _o276c7901(false)
	var info: Dictionary = MinigameHandler.read(packet)

	assert_false(info.participant)
	assert_true(info.levels.is_empty(), "no levels")
	assert_true(info.axes.is_empty(), "no axes")
	assert_eq(packet.remaining(), 0, "every byte of the packet is read")


func _o61e48dfa() -> void :
	var info: Dictionary = MinigameHandler.read(_o276c7901(true))

	assert_false(info.fallen, "no flag reads as standing")
	assert_eq(info.wave_seconds, ColosseumState._oa66d025e, "no clock reads as none")


func _ofacb5d20() -> void :
	var packet: IncomingPacket = _o276c7901(true, true, true, 412)
	var info: Dictionary = MinigameHandler.read(packet)

	assert_eq_deep(info.levels, _o477d58a2)
	assert_true(info.fallen, "the seat has fallen")
	assert_eq(info.wave_seconds, 412, "the wave clock")
	assert_eq(packet.remaining(), 0, "every byte of the packet is read")

	packet = _o276c7901(false, true, false, 90)
	info = MinigameHandler.read(packet)

	assert_false(info.fallen, "a spectator is not fallen")
	assert_eq(info.wave_seconds, 90, "a spectator sees the wave clock")
	assert_eq(packet.remaining(), 0, "every byte of the packet is read")


func _o26b72e09() -> void :
	var skills: Skills = _o77ac3753()

	StateHub.colosseum.apply(MinigameHandler.read(_o276c7901(true, true, true, -1)))

	assert_true(skills.scroll.visible, "the real grid shows")
	assert_false(skills._o58c3c921.visible, "the arena view is gone")
	assert_true(StateHub.colosseum._o73f50fb1.is_empty(), "no arena level stands in for the real ones")


func _occ86f3b8() -> void :
	StateHub.colosseum.apply(MinigameHandler.read(_o276c7901(true)))

	assert_eq_deep(StateHub.colosseum._o73f50fb1, _o477d58a2)




func _oad1f4208() -> void :
	var skills: Skills = _o77ac3753()

	assert_true(skills.scroll.visible, "the real grid")
	assert_true(skills.totals.visible, "and its totals")
	assert_false(skills._o58c3c921.visible, "no arena view")
	assert_true(skills._oee47e40f.is_empty(), "and no arena row")



func _o06e6fda2() -> void :
	var skills: Skills = _o77ac3753()

	StateHub.colosseum.apply(_o42188376(Modules.ColosseumPhase.Combat))

	assert_false(skills.scroll.visible, "the real grid is hidden")
	assert_false(skills.totals.visible, "and its totals")
	assert_true(skills._o58c3c921.visible, "the arena view shows")
	assert_eq_deep(_oc8eeb466(skills), {
		Modules.Skills.Health: "40", Modules.Skills.Accuracy: "15", Modules.Skills.Strength: "15", 
		Modules.Skills.Defense: "15", Modules.Skills.Divinity: "10"
	})
	assert_eq(skills._od33eaf77.text, "0", "no points before the first boss")



func _o807a4685() -> void :
	var skills: Skills = _o77ac3753()
	var levels: Dictionary = {
		Modules.Skills.Health: 50, Modules.Skills.Accuracy: 20, Modules.Skills.Strength: 20, 
		Modules.Skills.Defense: 20, Modules.Skills.Divinity: 10
	}

	StateHub.colosseum.apply(_o42188376(Modules.ColosseumPhase.Intermission, _o477d58a2, true, Modules.ColosseumClass.Warrior, 4))
	StateHub.colosseum.apply(_o265b0d50(levels, 4))

	assert_eq(_oc8eeb466(skills)[Modules.Skills.Health], "50", "the hub raised health")
	assert_eq(skills._od33eaf77.text, "4", "the hub points")

	StateHub.colosseum.apply(_o42188376(Modules.ColosseumPhase.Combat, levels, true, Modules.ColosseumClass.Warrior, 4))

	assert_true(StateHub.colosseum.hub.is_empty(), "the hub ends with the break")
	assert_eq(_oc8eeb466(skills)[Modules.Skills.Strength], "20", "its levels hold through the act")

	for row in skills._oee47e40f.values():
		assert_false(row in skills.container.get_children(), "an arena row is never a real one")


func _o66cb1c45() -> void :
	var skills: Skills = _o77ac3753()

	StateHub.colosseum.apply(_o42188376(Modules.ColosseumPhase.Combat, _o3051e4e2, true, Modules.ColosseumClass.Mage))

	assert_eq(skills._oee47e40f.size(), 4, "four rows")
	assert_true(skills._oee47e40f.has(Modules.Skills.Magic), "magic")
	assert_false(skills._oee47e40f.has(Modules.Skills.Strength), "no strength")


func _od1c85fb1() -> void :
	var skills: Skills = _o77ac3753()

	StateHub.colosseum.apply(_o42188376(Modules.ColosseumPhase.Combat, {}, false))

	assert_true(skills.scroll.visible, "a spectator keeps the real grid")
	assert_true(skills._oee47e40f.is_empty(), "with no arena row")

	StateHub.colosseum.apply(_o42188376(Modules.ColosseumPhase.Combat, {}, true, Modules.ColosseumClass.None))

	assert_true(skills.scroll.visible, "a run without classes fights on the real skills")



func _o072c86c4() -> void :
	var skills: Skills = _o77ac3753()

	StateHub.colosseum.apply(_o42188376(Modules.ColosseumPhase.Intermission))
	StateHub.colosseum.apply(_o265b0d50({Modules.Skills.Health: 90, Modules.Skills.Strength: 60}, 2))
	StateHub.colosseum.apply(_o42188376(Modules.ColosseumPhase.Ended))

	assert_true(skills.scroll.visible, "the real grid is back")
	assert_true(skills.totals.visible, "with its totals")
	assert_false(skills._o58c3c921.visible, "the arena view is gone")
	assert_true(skills._oee47e40f.is_empty(), "with every arena row")
	assert_true(StateHub.colosseum._o73f50fb1.is_empty(), "nothing of the run is kept")

	StateHub.colosseum.apply(_o42188376(Modules.ColosseumPhase.Combat))

	assert_eq(_oc8eeb466(skills)[Modules.Skills.Health], "40", "the next run starts at its own levels")




func _of956c4ef() -> void :
	var skills: Skills = _o77ac3753()

	StateHub.colosseum.apply(_o42188376(Modules.ColosseumPhase.Combat, _o477d58a2, true, Modules.ColosseumClass.Warrior, 2))

	for type in WARRIOR_AXES:
		var row: SkillElement = skills._oee47e40f[type]

		assert_true(row.raise_mark.visible, "an axis is marked")
		assert_ne(row.mouse_filter, Control.MOUSE_FILTER_IGNORE, "and takes presses")
		assert_false(row.is_in_group(UIManager._o3d81a6a8), "and pad focus")

	for type in [Modules.Skills.Health, Modules.Skills.Accuracy]:
		var row: SkillElement = skills._oee47e40f[type]

		assert_false(row.raise_mark.visible, "health and the coupled skill are not marked")
		assert_eq(row.mouse_filter, Control.MOUSE_FILTER_IGNORE, "nor pressable")
		assert_true(row.is_in_group(UIManager._o3d81a6a8), "nor focusable")


func _o84df21e8() -> void :
	var skills: Skills = _o77ac3753()

	StateHub.colosseum.apply(_o42188376(Modules.ColosseumPhase.Combat))

	for row in skills._oee47e40f.values():
		assert_false((row as SkillElement).raise_mark.visible)


func _o1533552a() -> void :
	var skills: Skills = _o77ac3753()

	StateHub.colosseum.apply(_o42188376(Modules.ColosseumPhase.Combat, _o477d58a2, true, Modules.ColosseumClass.Warrior, 2))

	(skills._oee47e40f[Modules.Skills.Strength] as SkillElement).pressed.emit()

	assert_eq(Network.send_queue.size(), 1, "one packet")
	assert_eq(Network.send_queue[0], PackedByteArray([
		Packets.Minigame, Opcodes.Minigame.LevelUp, Modules.Minigame.Colosseum, Modules.Skills.Strength
	]), "a level point on strength")


func _oa3321c8b() -> void :
	var skills: Skills = _o77ac3753()

	StateHub.colosseum.apply(_o42188376(Modules.ColosseumPhase.Combat))

	(skills._oee47e40f[Modules.Skills.Strength] as SkillElement).pressed.emit()

	assert_eq(Network.send_queue.size(), 0)






class EchoPacker:
	extends RefCounted




	func pack(buffer: PackedByteArray) -> PackedByteArray:
		return buffer

extends GutTest
















var saved_instance: String = ""


var saved_fade_duration: float = 0.0






const _o9f00d4d3 = preload("res://tests/fixtures/ShowcaseWire.gd")


const _ofe7f9e0c: String = "res://scenes/entities/pet.tscn"
const _ofcd39658: String = "res://scenes/entities/player.tscn"


const _o11c8df74: String = "res://scenes/gui/elements/profile.tscn"


const _o6015dba0: String = "res://scenes/gui/elements/in_app_purchase.tscn"


const OWN_INSTANCE: String = "1-own"
const _ob0fa20ce: String = "1-other"
const _o0835feaa: String = "thessaly"


const PET_INSTANCE: String = "7-pet"


const PIP: Dictionary = {
	"id": 0, "key": "rat", "name": "Pip", "level": 14, "experience": 261000, "level_start": 253500, "level_next": 294000, 
	"satiety": 52000, "satiety_max": 100000, "well_fed_until": 1764331200000, "summon_index": 0, 
	"perks_active": true, "slots_open": 3, "slots_max": 6, "perks": ["battletutor2", "saddlebag1", "", "", "", ""], "pack_size": 4, 
	"pack_used": 2, "registered": true, "built_in": 0, "formation_spot": 2
}


const MO: Dictionary = {
	"id": 1, "key": "cat", "name": "", "level": 1, "experience": 0, "level_start": 0, "level_next": 1500, "satiety": 100000, 
	"satiety_max": 100000, "well_fed_until": 0, "summon_index": -1, "perks_active": false, "slots_open": 1, "slots_max": 6, 
	"perks": ["", "", "", "", "", ""], "pack_size": 0, "pack_used": 0, "registered": true, "built_in": 0, 
	"formation_spot": -1
}








func before_all() -> void :
	saved_fade_duration = Modules.GameSettings.fade_duration
	Modules.GameSettings.fade_duration = 0.0


func after_all() -> void :
	Modules.GameSettings.fade_duration = saved_fade_duration


func _o7594f807() -> void :
	saved_instance = Modules.INSTANCE
	Modules.INSTANCE = OWN_INSTANCE


func _o8d502f94() -> void :
	Modules.INSTANCE = saved_instance
	StateHub.pets.clear()
	StateHub._o1b5342b0 = StateHub._o8159f5ee
	StateHub.profile.clear()


	await wait_process_frames(1)






func _o04f81a72(entry: Dictionary) -> PackedByteArray:
	var parts: Array = [
		_o9f00d4d3._o5746915a(entry.id), 
		_o9f00d4d3.text(entry.key), 
		_o9f00d4d3.text(entry.name), 
		_o9f00d4d3.u8(entry.level), 
		_o9f00d4d3._oa5acfff2(entry.experience), 
		_o9f00d4d3._oa5acfff2(entry.level_start), 
		_o9f00d4d3._oa5acfff2(entry.level_next), 
		_o9f00d4d3._oa5acfff2(entry.satiety), 
		_o9f00d4d3._oa5acfff2(entry.satiety_max), 
		_o9f00d4d3._o35a593dd(entry.well_fed_until), 
		_o9f00d4d3.u8(entry.summon_index), 
		_o9f00d4d3.u8(1 if entry.perks_active else 0), 
		_o9f00d4d3.u8(entry.slots_open), 
		_o9f00d4d3.u8(entry.slots_max)
	]

	for perk in entry.perks:
		parts.append(_o9f00d4d3.text(perk))

	parts.append(_o9f00d4d3.u8(entry.pack_size))
	parts.append(_o9f00d4d3.u8(entry.pack_used))
	parts.append(_o9f00d4d3.u8(1 if entry.registered else 0))
	parts.append(_o9f00d4d3.u8(entry.built_in))
	parts.append(_o9f00d4d3.u8(entry.get("formation_spot", entry.summon_index)))

	return _o9f00d4d3.join(parts)





func _o0fc53e17(opcode: int, body: PackedByteArray) -> IncomingPacket:
	return IncomingPacket.new(_o9f00d4d3.join([_o9f00d4d3.u8(Packets.Pet), _o9f00d4d3.u8(opcode), body]))









func _of7d909a4(
	cap: int, entries: Array, worn: String = "trail", owned: Array = [], random_on: bool = false
) -> IncomingPacket:
	var parts: Array = [_o9f00d4d3.u8(cap), _o9f00d4d3.text(worn), _o9f00d4d3.u8(owned.size())]

	for key in owned:
		parts.append(_o9f00d4d3.text(key))

	parts.append(_o9f00d4d3.u8(1 if random_on else 0))
	parts.append(_o9f00d4d3.u8(entries.size()))

	for entry in entries:
		parts.append(_o04f81a72(entry))

	return _o0fc53e17(Opcodes.Pet.State, _o9f00d4d3.join(parts))









func _o5ddd2d40(
	pet_name: String, slot: int = 0, formation: String = "trail", claimant: String = "", den_id: int = 0
) -> IncomingPacket:
	var body: PackedByteArray = _o9f00d4d3.join([
		_o9f00d4d3.u8(Modules.EntityType.Pet), 
		_o9f00d4d3.text(PET_INSTANCE), 
		_o9f00d4d3.text("rat"), 
		_o9f00d4d3._oa5acfff2(4050), 
		_o9f00d4d3._oa5acfff2(6050), 
		_o9f00d4d3.u8(1), 
		_o9f00d4d3.u8(1), 
		_o9f00d4d3._o5746915a(6), 
		_o9f00d4d3.u8(1), 
		_o9f00d4d3._o5746915a(14), 
		_o9f00d4d3._oa5acfff2(10), 
		_o9f00d4d3._oa5acfff2(10), 
		_o9f00d4d3.u8(0), 
		_o9f00d4d3.u8(0), 
		_o9f00d4d3.u8(0), 
		_o9f00d4d3.text(OWN_INSTANCE), 
		_o9f00d4d3.u8(0), 
		_o9f00d4d3.text(pet_name), 
		_o9f00d4d3.u8(slot), 
		_o9f00d4d3.text(formation), 
		_o9f00d4d3.text(claimant), 
		_o9f00d4d3._o5746915a(den_id)
	])

	return IncomingPacket.new(_o9f00d4d3.join([_o9f00d4d3.u8(Packets.Entity), body]))




func _oec086a8b(known: Array) -> void :
	for id in Node.get_orphan_node_ids():
		var stray: Node = instance_from_id(id) as Node

		if not known.has(id) and stray != null and stray.get_parent() == null and not stray.is_queued_for_deletion():
			autofree(stray)




func _o60e63eaa(owner_instance: String) -> Pet:
	var known: Array = Node.get_orphan_node_ids()
	var pet: Pet = (load(_ofe7f9e0c) as PackedScene).instantiate() as Pet

	pet.instance = PET_INSTANCE
	pet.key = "rat"
	pet.owner_instance = owner_instance
	pet.pet_name = "Pip"
	pet.display_name = "Pip"
	pet.level = 14

	_oec086a8b(known)

	return pet





func _ofbabe0f2(pet: Pet, owner_name: String) -> EntityController:
	var known: Array = Node.get_orphan_node_ids()
	var controller: EntityController = autofree(EntityController.new())

	controller.add_child(pet)
	controller.entities[pet.instance] = pet


	if not owner_name.is_empty():
		var owner_player: Player = (load(_ofcd39658) as PackedScene).instantiate() as Player

		owner_player.instance = pet.owner_instance
		owner_player.display_name = owner_name

		controller.add_child(owner_player)
		controller.entities[owner_player.instance] = owner_player

	_oec086a8b(known)

	return controller





func _oe9df1521(owner_instance: String, claimant: String = "") -> Pet:
	var known: Array = Node.get_orphan_node_ids()
	var pet: Pet = (load(_ofe7f9e0c) as PackedScene).instantiate() as Pet

	add_child_autofree(pet)

	pet._o97410544({
		"instance": PET_INSTANCE + owner_instance + claimant, 
		"key": "rat", 
		"x": 10.5, 
		"y": 12.5, 
		"movement_speed": 200, 
		"owner_instance": owner_instance, 
		"claimant": claimant, 
		"name": "", 
		"level": 0
	})

	_oec086a8b(known)

	return pet


func _o59d8411a() -> Profile:
	var host: Control = Control.new()

	host.size = Vector2(800, 450)
	add_child_autofree(host)

	var profile: Profile = (load(_o11c8df74) as PackedScene).instantiate() as Profile

	host.add_child(profile)

	return profile




func _o0c6ecc3c() -> void :
	assert_eq(Opcodes.Pet.Pickup, 0, "Pickup keeps its ordinal")
	assert_eq(Opcodes.Pet.Summon, 1, "Summon follows it")
	assert_eq(Opcodes.Pet.State, 12, "State is the first the server sends")
	assert_eq(Opcodes.Pet.Info, 14, "Info follows Update")
	assert_eq(Opcodes.Pet.Definitions, 15, "Definitions follows Info")
	assert_eq(Opcodes.Pet.Formation, 16, "Formation follows Definitions")
	assert_eq(Opcodes.Pet.Register, 17, "Register is appended after it")
	assert_eq(Opcodes.Pet.Adopt, 18, "Adopt follows Register")
	assert_eq(Opcodes.Pet.Keeper, 19, "Keeper is appended last")
	assert_eq(Enums.ContainerType.PetPack, 13, "the pack follows the stake chest")
	assert_eq(Enums.ProfilePage.Pets, 4, "the Pets page follows Customise")
	assert_eq(Enums.PetPerkEffect.AdventuringTokens, 19, "twenty perk effects")
	assert_eq(Enums.PetPerkRarity.Legendary, 2, "three rarities")


func _o3772f0b2() -> void :
	var packet: IncomingPacket = _of7d909a4(3, [PIP, MO], "orbit", ["orbit", "conga"])
	var info: Dictionary = PetHandler.read(packet)

	assert_eq(info.opcode, Opcodes.Pet.State, "the opcode")
	assert_eq(info.summon_cap, 3, "the summon cap")
	assert_eq(info.formation, "orbit", "the formation worn")
	assert_eq(info.formations, ["orbit", "conga"] as Array[String], "the formations owned")
	assert_eq(info.pets.size(), 2, "both pets")
	assert_eq(info.pets[0], PIP, "the lead, every field")
	assert_eq(info.pets[1], MO, "the resting pet, every field")
	assert_eq(info.pets[1].summon_index, -1, "resting reads as minus one")
	assert_eq(packet.remaining(), 0, "nothing is left unread")


func _o0c07902a() -> void :
	var packet: IncomingPacket = _o0fc53e17(Opcodes.Pet.Update, _o04f81a72(PIP))
	var info: Dictionary = PetHandler.read(packet)

	assert_eq(info.opcode, Opcodes.Pet.Update, "the opcode")
	assert_eq(info.pet, PIP, "every field")
	assert_eq(packet.remaining(), 0, "nothing is left unread")


func _o5cefd469() -> void :
	var saved: Dictionary = Utils.pet_definitions
	var table: Dictionary = {"pets": {"newt": {"name": "Newt"}}, "perks": {"saddlebag1": {"effect": "pack"}}}
	var json: PackedByteArray = JSON.stringify(table).to_utf8_buffer()
	var packet: IncomingPacket = _o0fc53e17(Opcodes.Pet.Definitions, _o9f00d4d3.join([_o9f00d4d3._oa5acfff2(json.size()), json]))
	var info: Dictionary = PetHandler.read(packet)

	assert_eq(info.definitions, table, "the parsed table")
	assert_eq(packet.remaining(), 0, "nothing is left unread")

	watch_signals(StateHub)
	PetHandler.handle(info)

	assert_eq(Utils.pet_definitions, table, "the held table is replaced")
	assert_signal_emitted(StateHub, "pets_changed")

	Utils.pet_definitions = saved


func _oc3c9c988() -> void :
	var packet: IncomingPacket = _o0fc53e17(Opcodes.Pet.Info, _o9f00d4d3.join([
		_o9f00d4d3.text(PET_INSTANCE), _o9f00d4d3.text("Pip"), _o9f00d4d3.u8(15), _o9f00d4d3.u8(2), _o9f00d4d3.text("v_flight")
	]))
	var info: Dictionary = PetHandler.read(packet)

	assert_eq(info, {
		"opcode": Opcodes.Pet.Info, "instance": PET_INSTANCE, "name": "Pip", "level": 15, "slot": 2, "formation": "v_flight"
	}, "the info")
	assert_eq(packet.remaining(), 0, "nothing is left unread")



func _o2e763a38() -> void :
	watch_signals(StateHub)

	PetHandler.handle(PetHandler.read(_of7d909a4(2, [PIP, MO])))

	assert_eq(StateHub.pets.keys(), [0, 1], "keyed by den id in den order")
	assert_eq(StateHub._o1b5342b0, 2, "the cap")
	assert_signal_emit_count(StateHub, "pets_changed", 1, "the den changed")

	var fed: Dictionary = MO.duplicate(true)

	fed.summon_index = 1

	PetHandler.handle(PetHandler.read(_o0fc53e17(Opcodes.Pet.Update, _o04f81a72(fed))))

	assert_eq(StateHub.pets.keys(), [0, 1], "an update keeps the order")
	assert_eq(StateHub.pets[1].summon_index, 1, "and replaces the entry")
	assert_signal_emitted_with_parameters(StateHub, "pet_changed", [1])
	assert_signal_emit_count(StateHub, "pets_changed", 1, "one pet changing is not the den changing")

	var kip: Dictionary = MO.duplicate(true)

	kip.id = 2
	kip.key = "dog"

	PetHandler.handle(PetHandler.read(_o0fc53e17(Opcodes.Pet.Update, _o04f81a72(kip))))

	assert_eq(StateHub.pets.keys(), [0, 1, 2], "a new pet joins at the end")
	assert_signal_emit_count(StateHub, "pets_changed", 2, "and changes the den")


func _oac8b5f18() -> void :
	var bandit: Dictionary = PIP.duplicate(true)
	var scraps: Dictionary = MO.duplicate(true)

	bandit.key = "raccoon"
	bandit.name = "Bandit"
	scraps.key = "raccoon"
	scraps.id = 4

	PetHandler.handle(PetHandler.read(_of7d909a4(2, [bandit, scraps])))

	assert_eq(StateHub.pets.keys(), [0, 4], "two entries")
	assert_eq(StateHub.pets[0].level, PIP.level, "the first keeps its level")
	assert_eq(StateHub.pets[4].level, MO.level, "and the second its own")

	var fed: Dictionary = scraps.duplicate(true)

	fed.level = 2

	PetHandler.handle(PetHandler.read(_o0fc53e17(Opcodes.Pet.Update, _o04f81a72(fed))))

	assert_eq(StateHub.pets[4].level, 2, "an update lands on its own pet")
	assert_eq(StateHub.pets[0].level, PIP.level, "and leaves the other alone")


func _o0cebca33() -> void :
	var raised: Array = []
	var saved: Callable = PetHandler.level_up_announcer

	PetHandler.level_up_announcer = func(pet_name: String, level: int) -> void : raised.append([pet_name, level])

	PetHandler.handle(PetHandler.read(_of7d909a4(1, [PIP])))

	assert_eq(raised.size(), 0, "a State never fires")

	var same: Dictionary = PIP.duplicate(true)

	same.summon_index = 1

	PetHandler.handle(PetHandler.read(_o0fc53e17(Opcodes.Pet.Update, _o04f81a72(same))))

	assert_eq(raised.size(), 0, "the same level does not fire")

	var higher: Dictionary = PIP.duplicate(true)

	higher.level = PIP.level + 1

	PetHandler.handle(PetHandler.read(_o0fc53e17(Opcodes.Pet.Update, _o04f81a72(higher))))
	PetHandler.handle(PetHandler.read(_o0fc53e17(Opcodes.Pet.Update, _o04f81a72(higher))))

	assert_eq(raised, [["Pip", PIP.level + 1]], "a higher level fires once, with the name and level")

	PetHandler.handle(PetHandler.read(_o0fc53e17(Opcodes.Pet.Update, _o04f81a72(MO))))

	assert_eq(raised.size(), 1, "a pet new to the den does not fire")

	PetHandler.level_up_announcer = saved


func _o57f96038() -> void :
	StateHub._oe7cb99de({"summon_cap": 5, "pets": [PIP]})
	StateHub.reset()

	assert_true(StateHub.pets.is_empty(), "no pets")
	assert_eq(StateHub._o1b5342b0, StateHub._o8159f5ee, "the free cap")




func _o99bb0bf7() -> void :
	var packet: IncomingPacket = _o5ddd2d40("Pip", 3, "honor_guard")
	var info: Dictionary = packet._oc57aaf64()

	assert_eq(info.owner_instance, OWN_INSTANCE, "the owner")
	assert_false(info.boarded, "ashore")
	assert_eq(info.name, "Pip", "the name")
	assert_eq(info.level, 14, "the level")
	assert_eq(info.slot, 3, "the formation slot")
	assert_eq(info.formation, "honor_guard", "the formation")
	assert_eq(info.claimant, "", "no claimant")
	assert_eq(info.den_id, 0, "the den id last")
	assert_eq(packet.remaining(), 0, "nothing is left unread")


func _o420bc8cf() -> void :
	var packet: IncomingPacket = _o5ddd2d40("Mochi", 0, "trail", OWN_INSTANCE, PetHandler._o45c397c3)
	var info: Dictionary = packet._oc57aaf64()

	assert_eq(info.claimant, OWN_INSTANCE, "the claimant")
	assert_eq(info.den_id, PetHandler._o45c397c3, "and no den record")
	assert_eq(packet.remaining(), 0, "nothing is left unread")


func _od708612a() -> void :
	assert_eq(_o5ddd2d40("")._oc57aaf64().name, "", "an unnamed pet sends an empty name")
	assert_eq(Utils._o96694261("rat", ""), "Rat", "which shows the species")
	assert_eq(Utils._o96694261("rat", "Pip"), "Pip", "and a name shows itself")

	var pet: Pet = autofree(_o60e63eaa(OWN_INSTANCE))

	pet.set_identity("", 15)

	assert_eq(pet.display_name, "Rat", "a cleared name falls back to the species")
	assert_eq(pet.level, 15, "the level moves")
	assert_eq(pet._od4ebe11f(), "Rat " + (tr("ENTITY_LEVEL") % [15]), "the hover names both")


func _o4c63a188() -> void :
	var pet: Pet = autofree(_o60e63eaa(_ob0fa20ce))

	assert_true(pet.is_interactable(), "a pet takes TAB")
	assert_false(pet._odbd8dee1(), "someone else's pet is not yours")



func _o6e0d9432() -> void :
	var scenery: Pet = _oe9df1521("")
	var owned: Pet = _oe9df1521(_ob0fa20ce)
	var menu: OptionMenu = autofree(OptionMenu.new())

	assert_true(scenery._oab1e2283(), "no owner")
	assert_false(scenery.interaction_area.input_pickable, "no pick area for a click, a hover or a tap")
	assert_false(scenery.interaction_area.monitorable, "nothing nearby detects it")
	assert_false(scenery.is_interactable(), "TAB and the pad pass it by")
	assert_false(Pet.formation_tracks.has(""), "no formation track")
	assert_eq(menu._o4addb0ac(scenery), [], "no menu rows")
	assert_eq(scenery.animation.base_sprite.texture != null, true, "it still draws")

	assert_false(owned._oab1e2283(), "an owned pet has its owner")
	assert_true(owned.interaction_area.input_pickable, "and keeps its pick area")



func _o4567853c() -> void :
	var mine: Pet = _oe9df1521("", OWN_INSTANCE)
	var theirs: Pet = _oe9df1521("", _ob0fa20ce)
	var scenery: Pet = _oe9df1521("")
	var menu: OptionMenu = autofree(OptionMenu.new())

	assert_true(mine._o46ac097a(), "the local player claimed it")
	assert_false(mine._o34859d9c(), "so it is not scenery to them")
	assert_true(mine.interaction_area.input_pickable, "it keeps its pick area")
	assert_true(mine.is_interactable(), "and takes TAB")
	assert_eq(menu._o4addb0ac(mine), [Modules._oa5ebe96e.PickUpPet, Modules._oa5ebe96e.FeedPet], 
		"Feed reads first, then Pick up, and no Examine")
	assert_false(Pet.formation_tracks.has(""), "no formation track")

	assert_false(theirs._o46ac097a(), "someone else claimed this one")
	assert_true(theirs._o34859d9c(), "so it is scenery here")
	assert_false(theirs.interaction_area.input_pickable, "no pick area")
	assert_false(theirs.is_interactable(), "no TAB")
	assert_eq(menu._o4addb0ac(theirs), [], "no rows")

	assert_false(scenery._o46ac097a(), "a decoration pet has no claimant")
	assert_eq(menu._o4addb0ac(scenery), [], "and no rows")


func _o153865d0() -> void :
	assert_eq(EntityListElement._off630529[Modules._oa5ebe96e.FeedPet], "PETS_FEED", "Feed")
	assert_eq(EntityListElement._off630529[Modules._oa5ebe96e.PickUpPet], "PICK_UP", "Pick up")
	assert_eq(tr("PETS_FEED"), "Feed", "in English")
	assert_eq(tr("PICK_UP"), "Pick up", "in English")


func _o57c246c7() -> void :
	assert_eq(Enums.PetInteraction.Feed, 0, "Feed")
	assert_eq(Enums.PetInteraction.Pickup, 1, "Pick up")
	assert_eq(Opcodes.Pet.Interact, 20, "Interact follows Keeper")




func _o0040bbf9() -> void :
	var menu: OptionMenu = autofree(OptionMenu.new())
	var pet: Pet = _o60e63eaa(OWN_INSTANCE)

	_ofbabe0f2(pet, "")

	assert_true(pet._odbd8dee1(), "the pet is yours")
	assert_eq(menu._o4addb0ac(pet), [
		Modules._oa5ebe96e.RestPet, Modules._oa5ebe96e.Interact, Modules._oa5ebe96e.Examine
	], "Interact reads first, then Rest, then Examine")


func _oa2f65ffe() -> void :
	var menu: OptionMenu = autofree(OptionMenu.new())
	var seen: Pet = _o60e63eaa(_ob0fa20ce)
	var unseen: Pet = _o60e63eaa(_ob0fa20ce)

	_ofbabe0f2(seen, _o0835feaa)
	_ofbabe0f2(unseen, "")

	assert_eq(menu._o4addb0ac(seen), [Modules._oa5ebe96e.ViewOwner, Modules._oa5ebe96e.Examine], 
		"View owner, then Examine")
	assert_eq(menu._o46450500(seen).display_name, _o0835feaa, "the owner is found beside the pet")
	assert_eq(menu._o4addb0ac(unseen), [Modules._oa5ebe96e.Examine], "no owner in view, no card to open")


func _oa532231d() -> void :
	var menu: OptionMenu = autofree(OptionMenu.new())
	var pet: Pet = _o60e63eaa(_ob0fa20ce)

	_ofbabe0f2(pet, _o0835feaa)

	assert_eq(menu.get_pet_examine_text(pet), tr("PET_EXAMINE") % ["Pip", 14, "Rat", "Thessaly"], "the full line")
	assert_eq(tr("PET_EXAMINE") % ["Pip", 14, "Rat", "Thessaly"], "Pip, a level 14 Rat. Belongs to Thessaly.", 
		"in English")


func _ofb81dbae() -> void :
	assert_eq(EntityListElement._off630529[Modules._oa5ebe96e.RestPet], "PET_OPTION_REST", "Rest")
	assert_eq(EntityListElement._off630529[Modules._oa5ebe96e.ViewOwner], "PET_OPTION_VIEW_OWNER", "View owner")
	assert_ne(tr("PET_OPTION_VIEW_OWNER"), "PET_OPTION_VIEW_OWNER", "and the caption is translated")




func _oef4f9837() -> void :
	var profile: Profile = _o59d8411a()

	StateHub.pets = {1: MO.duplicate(true), 0: PIP.duplicate(true)}
	StateHub.pets[1].summon_index = 0
	StateHub.pets[0].summon_index = 1

	profile._o6724214b(0)

	assert_eq(profile._o9370fe2b, Enums.ProfilePage.Pets, "the Pets page")
	assert_true(profile.pets_page.visible, "shows")
	assert_eq(profile.pets_page.selected_id, 0, "with the pet selected")
	assert_eq(profile.title_label.text, "PROFILE_PAGE_PETS", "and the title names it")


func _ob70e77a4() -> void :
	var profile: Profile = _o59d8411a()

	profile.customise_page._o329bbeee = {"page": Enums.ProfilePage.Pets}

	assert_eq(profile._o1a8fe8bd(), Enums.ProfilePage.Pets, "Pets opens")

	profile.customise_page._o329bbeee = {"page": Enums.ProfilePage.Customise}

	assert_eq(profile._o1a8fe8bd(), ProfileState._o540a2fd7, "Customise never does")


func _o2c4290ec() -> void :
	var profile: Profile = _o59d8411a()

	profile._o8c2aadb2 = Enums.ProfilePage.Pets
	profile._o36e19c63("Thessaly", 0, 0, 0.0, [])

	assert_eq(profile._o9370fe2b, Enums.ProfilePage.Pets, "their Pets page")

	profile._o36e19c63("Thessaly", 0, 0, 0.0, [])

	assert_eq(profile._o9370fe2b, Enums.ProfilePage.Overview, "the next card opens on its Overview")




func _o8cfc698e() -> void :
	var host: Control = Control.new()

	host.size = Vector2(800, 450)
	add_child_autofree(host)

	var store: InAppStore = (load(_o6015dba0) as PackedScene).instantiate() as InAppStore

	host.add_child(store)
	store._ob5f3663d()

	var captions: Array[String] = []
	var pets_row: MembershipFeatureElement = null

	for row in store._oaf4529a1.get_children():
		var element: MembershipFeatureElement = row as MembershipFeatureElement

		captions.append(element.name_label.text)


		if element.name_label.text == tr("STORE_FEATURE_PETS_OUT"):
			pets_row = element

	assert_not_null(pets_row, "the pets row is drawn")
	assert_eq(captions.find(tr("STORE_FEATURE_PETS_OUT")), captions.find(tr("STORE_FEATURE_AUTO_LOOT")) + 1, 
		"right after the auto-loot rules")
	assert_eq(tr("STORE_FEATURE_PETS_OUT"), "Pets out at once", "in English")

	var values: Array[String] = []

	for cell in pets_row.cells:
		values.append((cell.get_node("Value") as Label).text)

	assert_eq(values, ["2", "3", "5"], "two, three and five pets")

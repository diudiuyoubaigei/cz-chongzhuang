extends GutTest



















var saved_instance: String = ""
var saved_fade_duration: float = 0.0
var saved_pet_definitions: Dictionary = {}
var saved_items: Dictionary = {}


var _o7f614cef: EntityInputRouter = null


var saved_packer: RefCounted = null






const _o9f00d4d3 = preload("res://tests/fixtures/ShowcaseWire.gd")


const _o11c8df74: String = "res://scenes/gui/elements/profile.tscn"
const _of7ef26a5: String = "res://resources/slot_element.tscn"
const _ofe7f9e0c: String = "res://scenes/entities/pet.tscn"
const _oa07efba3: String = "res://scenes/entities/mob.tscn"
const _oa96aa19c: String = "res://scenes/gui/elements/settings.tscn"


const _o54c7283b: int = 16


const OWN_INSTANCE: String = "1-own"


const _oe3d3cf0a: Dictionary = {
	"pets": {
		"levels": [0, 15, 60, 135, 240], "slotLevels": [1, 5, 10, 15, 20, 25], "summonCaps": [1, 2, 3, 5], 
		"satiety": 1000, "hungerNotice": 200
	}, 
	"perks": {
		"battletutor1": {"name": "Battle Tutor I", "line": "battletutor", "tier": 1, "rarity": 0, "effect": Enums.PetPerkEffect.CombatExperience, "value": 2}, 
		"battletutor2": {"name": "Battle Tutor II", "line": "battletutor", "tier": 2, "rarity": 1, "effect": Enums.PetPerkEffect.CombatExperience, "value": 4}, 
		"saddlebag1": {"name": "Saddlebag I", "line": "saddlebag", "tier": 1, "rarity": 0, "effect": Enums.PetPerkEffect.BagSlots, "value": 4}, 
		"everlastingbowl": {"name": "Everlasting Bowl III", "line": "everlastingbowl", "tier": 3, "rarity": 2, "effect": Enums.PetPerkEffect.HungerRate, "value": 100}
	}
}


const _o5eb5b8a2: Dictionary = {
	"pet_food_kibble": {"name": "Pet Kibble", "petFood": 150}, 
	"pet_food_feast": {"name": "Royal Feast", "petFood": 1000, "wellFed": 7200}, 
	"battletutor1": {"name": "Battle Tutor I", "petPerk": "battletutor1"}, 
	"battletutor2": {"name": "Battle Tutor II", "petPerk": "battletutor2"}, 
	"logs": {"name": "Logs"}
}


const PIP: Dictionary = {
	"id": 0, "key": "rat", "name": "Pip", "level": 14, "experience": 261000, "level_start": 253500, "level_next": 294000, 
	"satiety": 52000, "satiety_max": 100000, "well_fed_until": 0, "summon_index": 0, "perks_active": true, 
	"slots_open": 3, "slots_max": 6, "perks": ["battletutor1", "saddlebag1", "", "", "", ""], "pack_size": 4, "pack_used": 2
}


const MO: Dictionary = {
	"id": 1, "key": "cat", "name": "", "level": 1, "experience": 0, "level_start": 0, "level_next": 1500, "satiety": 100000, 
	"satiety_max": 100000, "well_fed_until": 0, "summon_index": -1, "perks_active": true, "slots_open": 1, "slots_max": 6, 
	"perks": ["", "", "", "", "", ""], "pack_size": 0, "pack_used": 0
}








func before_all() -> void :
	saved_fade_duration = Modules.GameSettings.fade_duration
	Modules.GameSettings.fade_duration = 0.0

	saved_pet_definitions = Utils.pet_definitions
	Utils.pet_definitions = _oe3d3cf0a.duplicate(true)

	for key in _o5eb5b8a2:

		if Utils.item_definitions.has(key):
			saved_items[key] = Utils.item_definitions[key]

		Utils.item_definitions[key] = _o5eb5b8a2[key]


func after_all() -> void :
	Modules.GameSettings.fade_duration = saved_fade_duration
	Utils.pet_definitions = saved_pet_definitions

	for key in _o5eb5b8a2:

		if saved_items.has(key):
			Utils.item_definitions[key] = saved_items[key]
		else:
			Utils.item_definitions.erase(key)


func _o7594f807() -> void :
	saved_instance = Modules.INSTANCE
	Modules.INSTANCE = OWN_INSTANCE

	saved_packer = Network.packer
	Network.packer = EchoPacker.new()

	Network.send_queue.clear()


func _o8d502f94() -> void :
	Modules.INSTANCE = saved_instance
	StateHub.pets = {}
	StateHub._o1b5342b0 = StateHub._o8159f5ee
	Network.send_queue.clear()
	Network.packer = saved_packer


	await wait_process_frames(1)








func _oa4ae98aa(den: Dictionary, cap: int = 1, held: Array = []) -> Profile:
	var host: Control = Control.new()

	host.size = Vector2(800, 450)
	add_child_autofree(host)

	var profile: Profile = (load(_o11c8df74) as PackedScene).instantiate() as Profile

	host.add_child(profile)

	StateHub.pets = den
	StateHub._o1b5342b0 = cap

	profile._oce8466ad(_o014649ab(held))
	profile.show()
	profile._o6724214b(PetHandler._o45c397c3)


	Network.send_queue.clear()

	return profile




func _o014649ab(held: Array) -> ContainerNode:
	var inventory: ContainerNode = ContainerNode.new()
	var grid: GridContainer = GridContainer.new()

	inventory.add_child(grid)
	inventory.grid = grid
	add_child_autofree(inventory)

	for index in held.size():
		var slot: SlotElement = (load(_of7ef26a5) as PackedScene).instantiate() as SlotElement

		grid.add_child(slot)
		slot.index = index
		slot.key = held[index][0]
		slot.count = held[index][1]

	return inventory


func _o1d5b0441() -> Array[IncomingPacket]:
	var sent: Array[IncomingPacket] = []

	for sealed in Network.send_queue:
		sent.append(IncomingPacket.new(sealed))

	return sent


func _obf27be55() -> IncomingPacket:
	var sent: Array[IncomingPacket] = _o1d5b0441()

	assert_eq(sent.size(), 1, "one packet")


	if sent.is_empty():
		return null

	assert_eq(sent[0].id, Packets.Pet, "on the pet packet")

	return sent[0]




func _oec086a8b(known: Array) -> void :
	for id in Node.get_orphan_node_ids():
		var stray: Node = instance_from_id(id) as Node

		if not known.has(id) and stray != null and stray.get_parent() == null and not stray.is_queued_for_deletion():
			autofree(stray)





func _o60e63eaa(owner_instance: String, instance: String) -> Pet:
	var known: Array = Node.get_orphan_node_ids()
	var pet: Pet = (load(_ofe7f9e0c) as PackedScene).instantiate() as Pet

	pet.instance = instance
	pet.key = "rat"
	pet.owner_instance = owner_instance

	add_child_autofree(pet)
	_oec086a8b(known)

	return pet


func _o7ddbe2a1() -> Mob:
	var known: Array = Node.get_orphan_node_ids()
	var mob: Mob = (load(_oa07efba3) as PackedScene).instantiate() as Mob

	mob.instance = "9-mob"

	add_child_autofree(mob)
	_oec086a8b(known)

	return mob




func _o94f8ff38(button: MouseButton) -> InputEventMouseButton:
	var press: InputEventMouseButton = InputEventMouseButton.new()

	press.button_index = button
	press.pressed = true

	return press





func _oa8a402bf() -> void :
	var profile: Profile = _oa4ae98aa({})
	var page: ProfilePets = profile.pets_page

	assert_true(page._o21087048.visible, "the empty state shows")
	assert_false(page.identity.visible or page._o84010ab5.visible or page.actions.visible, "in place of a pet")
	assert_eq(page._o57a5e03a.text, "PETS_EMPTY_TITLE", "no pets yet")
	assert_true(page._o7daa3bbe.visible, "and the Pet Keeper is named")
	assert_eq(page.tiles[0].mode, PetTileElement.TileMode.FREE, "one free tile")
	assert_eq(page.tiles[0].detail_label.text, tr("PETS_TILE_FREE_EMPTY"), "which says to summon a pet")
	assert_eq(page.tiles[1].mode, PetTileElement.TileMode.LOCKED, "the next is locked")
	assert_eq(page.tiles[1].name_label.text, tr("MEMBERSHIP_TIER_1"), "by tier 1")
	assert_eq(page.tiles[4].name_label.text, tr("MEMBERSHIP_TIER_3"), "and the last by tier 3")
	assert_true(profile._o27631c1e.disabled, "an empty den has nothing to open")
	assert_true(profile._o5d07ff91.disabled, "nor anyone to rest")
	assert_eq(profile._o34758ae6.text, tr("PETS_OUT_OWN") % [0, 1], "none of one out")


func _odfeedfc4() -> void :
	var profile: Profile = _oa4ae98aa({1: MO.duplicate(true)})

	assert_eq(profile.pets_page._o57a5e03a.text, "PETS_NONE_OUT_TITLE", "none out")
	assert_false(profile.pets_page._o7daa3bbe.visible, "and no shop line")
	assert_false(profile._o27631c1e.disabled, "the den opens")



func _o2c571445() -> void :
	var profile: Profile = _oa4ae98aa({0: PIP.duplicate(true), 1: MO.duplicate(true)}, 2)
	var page: ProfilePets = profile.pets_page

	assert_eq(page.selected_id, 0, "the lead is picked")
	assert_true(page.identity.visible and page._o84010ab5.visible and page.actions.visible, "the pane shows")
	assert_true(page._o02e95044.visible, "with the crown")
	assert_eq(page.name_label.text, "Pip", "its name")
	assert_eq(page.level_label.text, tr("PETS_LEVEL") % 14, "its level")
	assert_almost_eq(page.level_progress.value, 0.185, 0.001, "the bar a fifth of the way")
	assert_eq(page.experience_label.text, "2,610 / 2,940", "in active minutes")
	assert_eq(page._o25fadf9e.text, tr("PETS_SATIETY_PERCENT") % 52, "half fed")
	assert_eq(page._o0e09b21a[0].mode, PetPerkRow.SlotMode.PERK, "the first slot holds a perk")
	assert_eq(page._o0e09b21a[0].name_label.text, "Battle Tutor I", "by name")
	assert_eq(page._o0e09b21a[0]._ocd95bb9a.text, tr("PETS_EFFECT_COMBAT_EXPERIENCE") % 2, "and effect")
	assert_eq(page._o0e09b21a[2].mode, PetPerkRow.SlotMode.OPEN, "the third is open")
	assert_eq(page._o0e09b21a[3].mode, PetPerkRow.SlotMode.LOCKED, "the fourth waits on a level")
	assert_eq(page._o0e09b21a[3].name_label.text, tr("PETS_SLOT_LOCKED") % 15, "level 15")
	assert_eq(page.perks_readout.text, tr("PETS_PERKS_COUNT") % [2, 3], "two of three slots held")
	assert_eq(page.pack_button.text, "2/4", "the pack reads its fill alone")
	assert_not_null(page.pack_button.icon, "beside the pack icon")
	assert_eq(page._o54d667ab.text, tr("PETS_PACK_TOOLTIP"), "and its tooltip says what it opens")
	assert_true(page.rename_button.visible, "the pencil sits after the name")
	assert_eq(page.rename_button.get_index(), page.name_label.get_index() + 1, "right after it")
	assert_true(page._o18eae5bd.disabled, "the lead cannot be made lead")
	assert_true(page._oe8e9c415.disabled, "and a packed pet cannot rest")
	assert_eq(page.tiles[1].mode, PetTileElement.TileMode.FREE, "the second slot is free")
	assert_eq(page.tiles[2].mode, PetTileElement.TileMode.LOCKED, "the third is locked")
	assert_eq(page.tiles[2].name_label.text, tr("MEMBERSHIP_TIER_2"), "by tier 2")
	assert_false(profile._o5d07ff91.disabled, "a pet out can be rested")


func _odb9a88da() -> void :
	var hungry: Dictionary = PIP.duplicate(true)

	hungry.satiety = 0
	hungry.perks_active = false

	var profile: Profile = _oa4ae98aa({0: hungry})
	var page: ProfilePets = profile.pets_page

	assert_eq(page._o25fadf9e.text, tr("PETS_HUNGRY"), "hungry")
	assert_eq(page.perks_readout.text, tr("PETS_PERKS_OFF"), "the perks are off")
	assert_eq(page._o0e09b21a[0].name_label.modulate, PetPerkRow._o1c73e358, "and greyed")
	assert_true(page.tiles[0]._o740bdc65.visible, "its tile shows the empty bowl")
	assert_true(page.pack_button.disabled, "its pack stays shut")
	assert_eq(page._o54d667ab.text, tr("PETS_PACK_HUNGRY_TOOLTIP") % "Pip", "and Pack says to feed it first")


func _o69d9ee56() -> void :
	var retired: Dictionary = PIP.duplicate(true)

	retired.perks = ["gonepert99", "", "", "", ""]

	var profile: Profile = _oa4ae98aa({0: retired})
	var page: ProfilePets = profile.pets_page

	assert_eq(page._o0e09b21a[0].name_label.text, tr("PETS_PERK_RETIRED"), "a retired perk")
	assert_ne(page._o0e09b21a[0].name_label.text, "gonepert99", "not the key")
	assert_eq(page._o0e09b21a[0]._ocd95bb9a.text, "", "with no effect line")


func _o725d272b() -> void :
	var bowl: Dictionary = PIP.duplicate(true)

	bowl.perks = ["everlastingbowl", "", "", "", ""]
	bowl.satiety = 0

	var page: ProfilePets = _oa4ae98aa({0: bowl}).pets_page

	assert_eq(page._o25fadf9e.text, tr("PETS_NEVER_HUNGRY"), "never hungry")
	assert_true(page._oc889667b.disabled, "Feed has nothing to do")
	assert_false(page.tiles[0]._o740bdc65.visible, "and no empty bowl")


func _ob6791a19() -> void :
	var profile: Profile = _oa4ae98aa({0: PIP.duplicate(true), 1: MO.duplicate(true)}, 2)
	var page: ProfilePets = profile.pets_page

	page.tiles[3].pressed.emit()

	assert_true(page.membership_popup.visible, "a locked tile offers membership")
	assert_eq(profile.frame.modulate, Menu._o8efdd8d0, "over a dimmed card")

	page.membership_popup.close()
	page.tiles[1].pressed.emit()

	assert_true(page.den_popup.visible, "a free tile opens the den")
	assert_eq(profile.frame.modulate, Menu._o8efdd8d0, "over a dimmed card")

	page.den_popup.close()

	assert_eq(profile.frame.modulate, Menu._o6a98f8eb, "which brightens as it closes")




func _oa4b5c526() -> void :
	var profile: Profile = _oa4ae98aa({0: PIP.duplicate(true), 1: MO.duplicate(true)}, 1, [["catpet", 1]])
	var page: ProfilePets = profile.pets_page

	page.open_den()

	var rows: Array = page.den_popup.list.get_children()
	var pip: PetDenRow = rows[0]
	var mo: PetDenRow = rows[1]

	assert_eq(rows.size(), 2, "a row a pet")
	assert_eq(page.den_popup.count_label.text, tr("PETS_DEN_COUNT") % [2, 1, 1], "two pets, one of one out")
	assert_eq(pip.status_label.text, tr("PETS_STATUS_LEAD"), "Pip leads")
	assert_eq(pip._o588ff071.text, "PETS_REST", "and can be rested")
	assert_true(pip._o588ff071.disabled, "but not with its pack full")
	assert_false(pip.keeper_button.visible, "away from the keeper there is no Adopt")
	assert_true(pip._o25f72630.disabled, "and no spare rat to bond")
	assert_eq(mo._o588ff071.text, "PETS_SUMMON", "the cat can be summoned")
	assert_false(mo._o25f72630.disabled, "and bonded, with a spare cat in the bag")
	assert_eq(page.den_popup.get_actions(MO, 1, 1, {}).primary.tooltip, tr("PETS_SUMMON_FULL") % 1, "a full cap says so")


func _oaf5c49c3() -> void :
	var profile: Profile = _oa4ae98aa({0: PIP.duplicate(true), 1: MO.duplicate(true)}, 1)
	var page: ProfilePets = profile.pets_page

	page.den_popup.summon_requested.emit(1)

	assert_true(page.membership_popup.visible, "every slot taken offers membership")
	assert_eq(Network.send_queue.size(), 0, "and sends nothing")

	page.membership_popup.close()
	StateHub._o1b5342b0 = 2
	page.den_popup.summon_requested.emit(1)

	var packet: IncomingPacket = _obf27be55()

	assert_eq(packet.read_byte(), Opcodes.Pet.Summon, "Summon")
	assert_eq(packet.read_unsigned_short(), 1, "the cat, by den id")
	assert_eq(packet.remaining(), 0, "nothing more")


func _o0aeeb46a() -> void :
	var held: Array = [["pet_food_feast", 1], ["logs", 5], ["pet_food_kibble", 20], ["pet_food_kibble", 3]]
	var profile: Profile = _oa4ae98aa({0: PIP.duplicate(true)}, 1, held)
	var page: ProfilePets = profile.pets_page

	page._oc889667b.pressed.emit()

	var rows: Array = page.feed_popup.list.get_children()

	assert_true(page.feed_popup.visible, "feeding opens")
	assert_eq(rows.size(), 2, "two foods, the logs left out")
	assert_eq((rows[0] as PetFoodRow).key, "pet_food_kibble", "kibble first, the cheapest")
	assert_eq((rows[0] as PetFoodRow).count_label.text, "23", "both stacks counted")
	assert_eq((rows[1] as PetFoodRow)._ocd95bb9a.text, tr("PETS_FOOD_FILLS"), "the feast fills")

	(rows[0] as PetFoodRow)._oc889667b.pressed.emit()

	var packet: IncomingPacket = _obf27be55()

	assert_eq(packet.read_byte(), Opcodes.Pet.Feed, "Feed")
	assert_eq(packet.read_unsigned_short(), 0, "the rat, by den id")
	assert_eq(packet.read_string(), "pet_food_kibble", "on kibble")

	Network.send_queue.clear()
	page.feed_popup.accepted.emit()

	assert_eq(_obf27be55().read_byte(), Opcodes.Pet.FeedAll, "Feed all")
	assert_false(page.feed_popup.visible, "closes feeding")


func _o757009a1() -> void :
	var page: ProfilePets = _oa4ae98aa({0: PIP.duplicate(true)}).pets_page

	page._ocfbad5e7()

	assert_true(page.feed_popup._o8a19e3f8.visible, "the empty line shows")
	assert_false(page.feed_popup.list.visible, "in place of a list")


func _oa6a70ca7() -> void :
	var page: ProfilePets = _oa4ae98aa({0: PIP.duplicate(true)}).pets_page

	page.rename_button.pressed.emit()

	assert_true(page.rename_popup.visible, "the popup opens")
	assert_eq(page.rename_field.text, "Pip", "on the name")

	page.rename_field.text = "   "
	page.rename_popup.accepted.emit()

	assert_eq(Network.send_queue.size(), 0, "an empty name is not sent")
	assert_true(page.rename_popup.visible, "and the popup stays")

	page.rename_field.text = "  Captain Pip "
	page.rename_popup.accepted.emit()

	var packet: IncomingPacket = _obf27be55()

	assert_eq(packet.read_byte(), Opcodes.Pet.Rename, "Rename")
	assert_eq(packet.read_unsigned_short(), 0, "the rat, by den id")
	assert_eq(packet.read_string(), "Captain Pip", "trimmed")
	assert_false(page.rename_popup.visible, "and the popup closes")
	assert_eq(page.rename_field.max_length, 16, "the field holds 16 characters")


func _o9ffd5c10() -> void :
	var profile: Profile = _oa4ae98aa({})

	for popup in profile.pets_page._ob7e2bc2c():
		assert_true(profile.popups.has(popup), "%s dims the card" % popup.name)




func _o81bcff2b() -> void :
	var held: Array = [["logs", 1], ["battletutor2", 1]]
	var profile: Profile = _oa4ae98aa({0: PIP.duplicate(true)}, 1, held)
	var page: ProfilePets = profile.pets_page

	profile._ob80d8660(0)

	assert_eq(Network.send_queue.size(), 0, "logs are not a charm")

	profile._ob80d8660(1)

	assert_eq(Network.send_queue.size(), 0, "nothing goes before the answer")

	profile.notification_popup.handle_accepted()

	var packet: IncomingPacket = _obf27be55()

	assert_eq(packet.read_byte(), Opcodes.Pet.ApplyPerk, "ApplyPerk")
	assert_eq(packet.read_unsigned_short(), 0, "on the rat, by den id")
	assert_eq(packet.read_unsigned_byte(), 0, "Battle Tutor II goes where Tutor I sits")
	assert_eq(packet.read_unsigned_short(), 1, "from inventory slot 1")

	StateHub.pets[0].perks = ["saddlebag1", "", "", "", ""]
	Network.send_queue.clear()
	page._o1129afa2(-1, 1)
	profile.notification_popup.handle_accepted()

	packet = _obf27be55()
	packet.read_byte()
	packet.read_unsigned_short()

	assert_eq(packet.read_unsigned_byte(), 1, "a new line goes to the first open slot")



func _ob175360f() -> void :
	var held: Array = [["battletutor1", 1], ["logs", 1]]
	var profile: Profile = _oa4ae98aa({0: PIP.duplicate(true)}, 1, held)
	var rows: Array[PetPerkRow] = profile.pets_page._o0e09b21a
	var charm: Dictionary = {"from": 0, "from_container": Modules.ContainerType.Inventory}

	assert_true(rows[2]._o91614b18(Vector2.ZERO, charm), "an open slot takes a charm")
	assert_false(rows[2]._o91614b18(Vector2.ZERO, {"from": 1, "from_container": Modules.ContainerType.Inventory}), 
		"but not logs")
	assert_false(rows[4]._o91614b18(Vector2.ZERO, charm), "a locked slot takes nothing")


	StateHub.pets[0].perks = ["saddlebag1", "", "", "", ""]
	rows[2]._off9626ff(Vector2.ZERO, charm)
	profile.notification_popup.handle_accepted()

	var packet: IncomingPacket = _obf27be55()

	assert_eq(packet.read_byte(), Opcodes.Pet.ApplyPerk, "ApplyPerk")
	assert_eq(packet.read_unsigned_short(), 0, "on the rat, by den id")
	assert_eq(packet.read_unsigned_byte(), 2, "in the slot dropped on")




func _o9800672d() -> void :
	var body: PackedByteArray = _o9f00d4d3.join([
		_o9f00d4d3.u8(2), 
		_o9f00d4d3.text("rat"), _o9f00d4d3.text("Pip"), _o9f00d4d3.u8(14), _o9f00d4d3.u8(4), 
		_o9f00d4d3.text("battletutor2"), _o9f00d4d3.text(""), _o9f00d4d3.text("saddlebag1"), _o9f00d4d3.text(""), _o9f00d4d3.text(""), _o9f00d4d3.text(""), 
		_o9f00d4d3.text("cat"), _o9f00d4d3.text(""), _o9f00d4d3.u8(3), _o9f00d4d3.u8(2), 
		_o9f00d4d3.text(""), _o9f00d4d3.text(""), _o9f00d4d3.text(""), _o9f00d4d3.text(""), _o9f00d4d3.text(""), _o9f00d4d3.text("")
	])
	var pets: Array[Dictionary] = ProfileHandler._o4ae9a289(IncomingPacket.new(_o9f00d4d3.join([_o9f00d4d3.u8(Packets.Profile), body])))

	assert_eq(pets.size(), 2, "both pets")
	assert_eq(pets[0], {"key": "rat", "name": "Pip", "level": 14, "slots_max": 4, "perks": ["battletutor2", "", "saddlebag1", "", "", ""]}, 
		"the first whole")
	assert_eq(pets[1].name, "", "an unnamed pet reads empty")
	assert_eq(pets[1].level, 3, "with its level")
	assert_eq(pets[1].slots_max, 2, "and the slots its rarity ever opens")


func _ofa008036() -> void :
	assert_eq(ProfileHandler._o4ae9a289(IncomingPacket.new(_o9f00d4d3.u8(Packets.Profile))), [] as Array[Dictionary], "none")



func _o9c18543b() -> void :
	var profile: Profile = _oa4ae98aa({1: MO.duplicate(true)})
	var page: ProfilePets = profile.pets_page

	profile._o8c2aadb2 = Enums.ProfilePage.Pets
	profile._occac88a3({
		"display_name": "thessaly", 
		"pets": [
			{"key": "rat", "name": "Pip", "level": 14, "perks": ["battletutor2", "", "", "", "", ""]}, 
			{"key": "cat", "name": "", "level": 3, "perks": ["", "", "", "", "", ""]}
		]
	})

	assert_eq(profile._o9370fe2b, Enums.ProfilePage.Pets, "their Pets page")
	assert_true(page.tiles[0].visible and page.tiles[1].visible, "their two pets on the rail")
	assert_false(page.tiles[2].visible, "and nothing past them")
	assert_eq(page.name_label.text, "Pip", "the first picked")
	assert_eq(page.level_label.text, tr("PETS_LEVEL") % 14, "its level")
	assert_false(page._o1884a7b8.visible, "no satiety")
	assert_false(page._o375c79de.visible, "no progress of theirs")
	assert_false(page.actions.visible, "no actions")
	assert_false(page.rename_button.visible, "no pencil")
	assert_false(page._o02e95044.visible, "no crown")
	assert_eq(page._o0e09b21a[0].mode, PetPerkRow.SlotMode.PERK, "their perk")
	assert_false(page._o0e09b21a[0].editable, "which takes no charm")
	assert_eq(page._o0e09b21a[1].name_label.text, tr("PETS_SLOT_EMPTY"), "an open slot reads empty, not as a call to drop")
	assert_false(profile._o27631c1e.visible or profile._o5d07ff91.visible, "no den and no rest")
	assert_eq(profile._o34758ae6.text, tr("PETS_OUT_OTHER") % 2, "two pets out")
	assert_false(profile._o67871f8a(), "and no inventory docks")

	page.tiles[1].pressed.emit()

	assert_eq(page.name_label.text, Utils._o3b7d4d2d("cat"), "a tile picks the other")


func _of0b10020() -> void :
	var profile: Profile = _oa4ae98aa({})

	profile._o8c2aadb2 = Enums.ProfilePage.Pets
	profile._occac88a3({"display_name": "thessaly", "pets": []})

	assert_true(profile.pets_page._o21087048.visible, "the empty state")
	assert_eq(profile.pets_page._o57a5e03a.text, "PETS_NONE_OUT_OTHER", "no pets out")
	assert_false(profile.pets_page._o5a1292df.visible or profile.pets_page._o7daa3bbe.visible, "and nothing else")





func _o3046f789() -> void :
	var router: RecordingRouter = RecordingRouter.new()
	var own: Pet = _o60e63eaa(OWN_INSTANCE, "7-own-pet")
	var other: Pet = _o60e63eaa("1-other", "7-other-pet")
	var mob: Mob = _o7ddbe2a1()

	_o7f614cef = EntityInputRouter.active
	EntityInputRouter.active = router

	for entity in [own, other, mob]:
		entity.handle_input_event(get_viewport(), _o94f8ff38(MOUSE_BUTTON_LEFT), 0)
		entity.handle_input_event(get_viewport(), _o94f8ff38(MOUSE_BUTTON_RIGHT), 0)

	EntityInputRouter.active = _o7f614cef

	var reports: Array = router.reports

	router.free()

	assert_eq(reports, [
		["7-own-pet", MOUSE_BUTTON_RIGHT], ["7-other-pet", MOUSE_BUTTON_RIGHT], 
		["9-mob", MOUSE_BUTTON_LEFT], ["9-mob", MOUSE_BUTTON_RIGHT]
	], "pets report their right press alone")


func _o57f0d76d() -> void :
	var router: RecordingRouter = RecordingRouter.new()
	var pet: Pet = _o60e63eaa("1-other", "7-pet")
	var mob: Mob = _o7ddbe2a1()

	router.candidates = [pet, mob]

	assert_eq(router._obb2da402(pet, _o94f8ff38(MOUSE_BUTTON_LEFT)), mob, "the left press lands on the mob")
	assert_eq(router._obb2da402(pet, _o94f8ff38(MOUSE_BUTTON_RIGHT)), pet, "the right press picks the pet")

	router.free()




func _o3667bb00() -> void :
	var saved_touch: bool = Platform._o8fc0f70e
	var router: RecordingRouter = RecordingRouter.new()
	var pet: Pet = _o60e63eaa("1-other", "7-pet")
	var mob: Mob = _o7ddbe2a1()
	var menus: Array[String] = []
	var clicks: Array[String] = []
	var on_menu: Callable = func(instance: String, _at: Vector2 = Vector2.ZERO) -> void : menus.append(instance)
	var on_click: Callable = func(instance: String, _at: Vector2 = Vector2.ZERO) -> void : clicks.append(instance)

	_o7f614cef = EntityInputRouter.active
	Platform._o8fc0f70e = true
	Cursor.on_entity_right_click.connect(on_menu)
	Cursor.on_entity_click.connect(on_click)

	add_child_autofree(router)
	pet.handle_input_event(get_viewport(), _o94f8ff38(MOUSE_BUTTON_LEFT), 0)

	assert_eq(router.reports, [["7-pet", MOUSE_BUTTON_LEFT]], "on touch a pet reports its press, the touch right click")


	router.candidates = [pet]
	router.left_button_down = true
	router._od16ac9f3(pet, _o94f8ff38(MOUSE_BUTTON_LEFT))

	assert_true(router._o3866c731, "the tap is the ground's")
	assert_true(router._o511c2910, "and a hold is armed")

	router._oeeffa861()

	assert_eq(menus, ["7-pet"], "the long press opens the pet's menu")

	router.reset_press()
	router._od16ac9f3(pet, _o94f8ff38(MOUSE_BUTTON_LEFT))
	router._o26fb32b8(router._o55c5c829, false)

	assert_eq(clicks, [], "a tap on the pet sends no click")


	router.candidates = [pet, mob]
	router._od16ac9f3(pet, _o94f8ff38(MOUSE_BUTTON_LEFT))

	assert_false(router._o3866c731, "a mob beneath takes the tap")

	router._oeeffa861()
	router.reset_press()
	router._od16ac9f3(pet, _o94f8ff38(MOUSE_BUTTON_LEFT))
	router._o26fb32b8(router._o55c5c829, false)

	assert_eq(menus, ["7-pet", "7-pet"], "the hold opens the pet's menu")
	assert_eq(clicks, ["9-mob"], "the tap lands on the mob")

	Cursor.on_entity_right_click.disconnect(on_menu)
	Cursor.on_entity_click.disconnect(on_click)
	Platform._o8fc0f70e = saved_touch
	EntityInputRouter.active = _o7f614cef



func _oe160994e() -> void :
	var common: Dictionary = PIP.duplicate(true)

	common.slots_max = 2

	var page: ProfilePets = _oa4ae98aa({0: common}).pets_page
	var shown: Array[bool] = []

	for row in page._o0e09b21a:
		shown.append(row.visible)

	assert_eq(shown, [true, true, false, false, false, false], "two rows for a common pet")

	var divine: Dictionary = PIP.duplicate(true)

	divine.slots_max = 6

	page._o3a8d4c02(divine, true, true)
	shown.clear()

	for row in page._o0e09b21a:
		shown.append(row.visible)

	assert_eq(shown, [true, true, true, true, true, true], "all six for a divine pet")



func _ofe378b28() -> void :
	var long: Dictionary = PIP.duplicate(true)

	long.name = "W".repeat(_o54c7283b)

	var profile: Profile = _oa4ae98aa({0: long})
	var page: ProfilePets = profile.pets_page
	var tile: PetTileElement = page.tiles[0]
	var plate: Control = page.name_label.get_parent().get_parent() as Control

	await wait_process_frames(2)

	assert_eq(page.name_label.text, long.name, "the whole name is kept for the ellipsis to cut")
	assert_lte(tile.name_label.get_global_rect().end.x, tile.get_global_rect().end.x, "the tile holds its name")
	assert_lte(page.name_label.get_global_rect().end.x, plate.get_global_rect().end.x, "the plate holds the name")
	assert_lte(page.rename_button.get_global_rect().end.x, plate.get_global_rect().end.x, "and the rename button")


func _o1241e1e3() -> void :
	var keys: Array[int] = []

	for event in Utils._o5ddd6abf("pets", Utils.FAMILY_KBM):
		keys.append((event as InputEventKey).keycode)

	assert_eq(keys, [KEY_J], "J opens the Pets page")

	var state: SceneState = (load(_oa96aa19c) as PackedScene).get_state()
	var row: String = ""

	for index in state.get_node_count():

		if state.get_node_name(index) == "Pets" and str(state.get_node_path(index, true)).ends_with("Panel Keys Group/Body/List"):
			row = str(state.get_node_path(index))

	assert_ne(row, "", "Settings has a Pets row among the panel keys")






class EchoPacker extends RefCounted:



	func pack(buffer: PackedByteArray) -> PackedByteArray:
		return buffer


class RecordingRouter extends EntityInputRouter:

	var candidates: Array[Entity] = []


	var reports: Array = []


	func _oc0979064(entity: Entity, _viewport: Node, event: InputEventMouseButton) -> void :
		reports.append([entity.instance, event.button_index])


	func _o456e7d53(_reporting_entity: Entity, _event: InputEventMouseButton) -> Array[Entity]:
		return candidates

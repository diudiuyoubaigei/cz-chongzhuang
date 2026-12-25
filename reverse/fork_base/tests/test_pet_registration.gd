extends GutTest




















var saved_instance: String = ""
var saved_fade_duration: float = 0.0
var saved_pet_definitions: Dictionary = {}
var saved_items: Dictionary = {}


var saved_packer: RefCounted = null






const _o9f00d4d3 = preload("res://tests/fixtures/ShowcaseWire.gd")


const _o11c8df74: String = "res://scenes/gui/elements/profile.tscn"
const _of7ef26a5: String = "res://resources/slot_element.tscn"
const _ofe7f9e0c: String = "res://scenes/entities/pet.tscn"


const OWN_INSTANCE: String = "1-own"


const _oe3d3cf0a: Dictionary = {
	"pets": {"slotLevels": [1, 5, 10, 15, 20, 25], "summonCaps": [1, 2, 3, 5]}, 
	"perks": {
		"battletutor1": {"name": "Battle Tutor I", "line": "battletutor", "tier": 1, "rarity": 0, "effect": Enums.PetPerkEffect.CombatExperience, "value": 2}, 
		"battletutor2": {"name": "Battle Tutor II", "line": "battletutor", "tier": 2, "rarity": 1, "effect": Enums.PetPerkEffect.CombatExperience, "value": 4}, 
		"crafttutor2": {"name": "Craft Tutor II", "line": "crafttutor", "tier": 2, "rarity": 1, "effect": Enums.PetPerkEffect.ArtisanExperience, "value": 4}, 
		"luckypaw1": {"name": "Lucky Paw I", "line": "luckypaw", "tier": 1, "rarity": 0, "effect": Enums.PetPerkEffect.DropChance, "value": 2}, 
		"saddlebag1": {"name": "Saddlebag I", "line": "saddlebag", "tier": 1, "rarity": 0, "effect": Enums.PetPerkEffect.BagSlots, "value": 4}
	}
}


const _o5eb5b8a2: Dictionary = {
	"battletutor1": {"name": "Battle Tutor I", "petPerk": "battletutor1"}, 
	"battletutor2": {"name": "Battle Tutor II", "petPerk": "battletutor2"}
}


const PIP: Dictionary = {
	"id": 0, "key": "rat", "name": "Pip", "level": 14, "experience": 261000, "level_start": 253500, "level_next": 294000, 
	"satiety": 52000, "satiety_max": 100000, "well_fed_until": 0, "summon_index": 0, "perks_active": true, 
	"slots_open": 3, "slots_max": 6, "perks": ["battletutor1", "saddlebag1", "", "", "", ""], "pack_size": 4, "pack_used": 0, 
	"registered": true, "built_in": 0, "formation_spot": 0
}


const FANG: Dictionary = {
	"id": 1, "key": "fox", "name": "Fang", "level": 12, "experience": 200000, "level_start": 190000, "level_next": 230000, 
	"satiety": 80000, "satiety_max": 100000, "well_fed_until": 0, "summon_index": 1, "perks_active": true, 
	"slots_open": 3, "slots_max": 6, "perks": ["crafttutor2", "saddlebag1", "luckypaw1", "", "", ""], "pack_size": 4, "pack_used": 0, 
	"registered": true, "built_in": 1, "formation_spot": 1
}


const SCRAP: Dictionary = {
	"id": 2, "key": "cat", "name": "", "level": 0, "experience": 0, "level_start": 0, "level_next": 0, "satiety": 0, 
	"satiety_max": 0, "well_fed_until": 0, "summon_index": 1, "perks_active": false, "slots_open": 0, "slots_max": 6, 
	"perks": ["", "", "", "", "", ""], "pack_size": 0, "pack_used": 0, "registered": false, "built_in": 0, 
	"formation_spot": 1
}


const FOX_STAMP: Dictionary = {"perks": ["luckypaw1"], "built_in": "crafttutor2"}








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








func _oa4ae98aa(den: Dictionary, cap: int = 2, held: Array = []) -> Profile:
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
		slot.pet_stamp = held[index][2] if held[index].size() > 2 else {}

	return inventory


func _obf27be55() -> IncomingPacket:
	assert_eq(Network.send_queue.size(), 1, "one packet")


	if Network.send_queue.is_empty():
		return null

	var packet: IncomingPacket = IncomingPacket.new(Network.send_queue[0])

	assert_eq(packet.id, Packets.Pet, "on the pet packet")

	return packet




func _ob4d6c933(profile: Profile) -> String:
	return profile.notification_popup.message_label.text.trim_prefix("[center]").trim_suffix("[/center]")




func _o04f81a72(entry: Dictionary) -> PackedByteArray:
	var parts: Array = [
		_o9f00d4d3._o5746915a(entry.id), _o9f00d4d3.text(entry.key), _o9f00d4d3.text(entry.name), _o9f00d4d3.u8(entry.level), _o9f00d4d3._oa5acfff2(entry.experience), 
		_o9f00d4d3._oa5acfff2(entry.level_start), _o9f00d4d3._oa5acfff2(entry.level_next), _o9f00d4d3._oa5acfff2(entry.satiety), _o9f00d4d3._oa5acfff2(entry.satiety_max), 
		_o9f00d4d3._o35a593dd(entry.well_fed_until), _o9f00d4d3.u8(entry.summon_index), _o9f00d4d3.u8(1 if entry.perks_active else 0), 
		_o9f00d4d3.u8(entry.slots_open), 
		_o9f00d4d3.u8(entry.slots_max)
	]

	for perk in entry.perks:
		parts.append(_o9f00d4d3.text(perk))

	parts.append_array([
		_o9f00d4d3.u8(entry.pack_size), _o9f00d4d3.u8(entry.pack_used), _o9f00d4d3.u8(1 if entry.registered else 0), _o9f00d4d3.u8(entry.built_in), 
		_o9f00d4d3.u8(entry.get("formation_spot", entry.summon_index))
	])

	return _o9f00d4d3.join(parts)





func _o72eacfde(key: String, stamp: Variant) -> PackedByteArray:
	var parts: Array = [
		_o9f00d4d3._o5746915a(3), _o9f00d4d3.text(key), _o9f00d4d3._oa5acfff2(1), _o9f00d4d3.u8(0), _o9f00d4d3.u8(0), _o9f00d4d3.u8(100), _o9f00d4d3.u8(0), _o9f00d4d3.u8(0), _o9f00d4d3._o5746915a(0)
	]


	if stamp == null:
		parts.append(_o9f00d4d3.u8(0))
	else:
		parts.append(_o9f00d4d3.u8(1))
		parts.append(_o9f00d4d3.u8(stamp.perks.size()))

		for perk in stamp.perks:
			parts.append(_o9f00d4d3.text(perk))

		parts.append(_o9f00d4d3.text(stamp.built_in))


	parts.append(_o9f00d4d3.u8(0))

	return _o9f00d4d3.join(parts)






func make_raccoon(id: int, pet_name: String, level: int) -> Dictionary:
	var raccoon: Dictionary = PIP.duplicate(true)

	raccoon.id = id
	raccoon.key = "raccoon"
	raccoon.name = pet_name
	raccoon.level = level
	raccoon.summon_index = -1
	raccoon.formation_spot = -1

	return raccoon





func _o75810f5b(key: String, count: int) -> ActionMenu:
	var inventory: ContainerNode = (load("res://scenes/gui/elements/inventory.tscn") as PackedScene).instantiate() as ContainerNode

	_o57cdab87(inventory)
	inventory._obb391281([{
		"index": 0, "key": key, "count": count, "tab": 0, "locked": false, "durability": -1, "enchantments": {}, 
		"trophy": {}, "charges": 0, "pet_stamp": {}
	}])

	var slot: SlotElement = inventory.grid.get_child(0) as SlotElement
	var menu: ActionMenu = inventory.get_node("Action Menu") as ActionMenu

	inventory.set_action_menu_properties(slot)
	menu.update(0, slot)
	menu._oeb1ed3c5 = 0

	return menu


func _o81953903() -> Array:
	assert_eq(Network.send_queue.size(), 1, "one packet")


	if Network.send_queue.is_empty():
		return []

	var packet: IncomingPacket = IncomingPacket.new(Network.send_queue[0])
	var opcode: int = packet.read_byte()

	Network.send_queue.clear()


	if opcode != Opcodes.ContainerOpcode.Select:
		return [opcode]

	packet.read_byte()
	packet.read_byte()
	packet.read_byte()

	var index: int = packet.read_short()

	packet.read_short()

	return [opcode, index, packet.read_string()]




func _o60e63eaa(level: int) -> Pet:
	var known: Array = Node.get_orphan_node_ids()
	var pet: Pet = (load(_ofe7f9e0c) as PackedScene).instantiate() as Pet

	pet.instance = "7-pet"
	pet.key = "rat"
	pet.owner_instance = OWN_INSTANCE

	add_child_autofree(pet)

	for id in Node.get_orphan_node_ids():
		var stray: Node = instance_from_id(id) as Node


		if not known.has(id) and stray != null and stray.get_parent() == null and not stray.is_queued_for_deletion():
			autofree(stray)

	pet.set_identity("", level)

	return pet




func _of6877ea1() -> void :
	var fang: Dictionary = FANG.duplicate(true)
	var packet: IncomingPacket = IncomingPacket.new(_o9f00d4d3.join([_o9f00d4d3.u8(Packets.Pet), _o9f00d4d3.u8(Opcodes.Pet.Update), _o04f81a72(fang)]))
	var info: Dictionary = PetHandler.read(packet)

	assert_eq(info.pet, fang, "every field")
	assert_eq(info.pet.registered, true, "registered")
	assert_eq(info.pet.built_in, 1, "slot 1 built in")
	assert_eq(packet.remaining(), 0, "nothing is left unread")

	packet = IncomingPacket.new(_o9f00d4d3.join([_o9f00d4d3.u8(Packets.Pet), _o9f00d4d3.u8(Opcodes.Pet.Update), _o04f81a72(SCRAP)]))
	info = PetHandler.read(packet)

	assert_false(info.pet.registered, "a default pet reads unregistered")
	assert_eq(info.pet.level, 0, "at level 0")


func _o48211148() -> void :
	var packet: IncomingPacket = IncomingPacket.new(_o9f00d4d3.join([_o9f00d4d3.u8(Packets.Pet), _o9f00d4d3.u8(Opcodes.Pet.Keeper), 
		_o9f00d4d3.u8(Enums.PetKeeperView.Adopt)]))
	var info: Dictionary = PetHandler.read(packet)

	watch_signals(NetEvents)
	PetHandler.handle(info)

	assert_eq(info, {"opcode": Opcodes.Pet.Keeper, "view": Enums.PetKeeperView.Adopt}, "the service chosen")
	assert_eq(packet.remaining(), 0, "and nothing more")
	assert_signal_emitted(NetEvents, "pet_keeper_received", "on its signal")


func _o351a8643() -> void :
	var stamped: Dictionary = IncomingPacket.new(_o9f00d4d3.join([_o9f00d4d3.u8(Packets.ContainerPacket), _o72eacfde("foxpet", FOX_STAMP)]))._ocf119f93()
	var plain: IncomingPacket = IncomingPacket.new(_o9f00d4d3.join([_o9f00d4d3.u8(Packets.ContainerPacket), _o72eacfde("logs", null)]))

	assert_eq(stamped.charges, 0, "the charges read first")
	assert_eq(stamped.pet_stamp, {"perks": ["luckypaw1"] as Array[String], "built_in": "crafttutor2"}, "then the perks")
	assert_eq(plain._ocf119f93().pet_stamp, {}, "an item that is not a pet has none")
	assert_eq(plain.remaining(), 0, "and stops at the flag")





func _oe2073515() -> void :
	var profile: Profile = _oa4ae98aa({0: PIP.duplicate(true), 2: SCRAP.duplicate(true)})
	var page: ProfilePets = profile.pets_page

	page.tiles[1].pressed.emit()

	assert_eq(page.selected_id, 2, "the cat is picked")
	assert_eq(page.name_label.text, Utils._o3b7d4d2d("cat"), "by species")
	assert_true(page._oc0db9ec0.visible, "the keeper line shows")
	assert_eq(page._oc0db9ec0.text, "PETS_NOT_REGISTERED", "saying to visit the Pet Keeper")
	assert_false(page._o5f288a8f.visible or page._o1884a7b8.visible, "no level or satiety")
	assert_false(page._o84010ab5.visible, "no perk rows")
	assert_true(page._o62d223b5.visible, "what registering gives in their place")
	assert_false(page._o6cedb931.visible or page._o39439262.visible, "no second species and no Bound")
	assert_false(page.rename_button.visible or page.pack_button.visible, "no Rename or Pack")
	assert_true(page._o18eae5bd.visible and page._oe8e9c415.visible, "Make lead and Rest")
	assert_false(page.keeper_button.visible, "and no Register away from the keeper")
	assert_eq(page.tiles[1].detail_label.text, tr("PETS_NOT_REGISTERED_SHORT"), "its tile has no level")
	assert_false(page.tiles[1]._o740bdc65.visible, "and no empty bowl")

	page._oe8e9c415.pressed.emit()

	var packet: IncomingPacket = _obf27be55()

	assert_eq(packet.read_byte(), Opcodes.Pet.Rest, "Rest turns it back into its item")
	assert_eq(packet.read_unsigned_short(), 2, "the cat, by den id")


func _o18702ef9() -> void :
	var page: ProfilePets = _oa4ae98aa({0: PIP.duplicate(true)}).pets_page

	assert_true(page._o39439262.visible, "Bound")
	assert_false(page._oc0db9ec0.visible or page._o62d223b5.visible, "and nothing of a default pet")


func _oe36d97ed() -> void :
	var profile: Profile = _oa4ae98aa({2: SCRAP.duplicate(true)}, 1, [["battletutor1", 1]])

	profile.pets_page._o1129afa2(-1, 0)

	assert_string_contains(_ob4d6c933(profile), tr("misc:PET_NOT_REGISTERED").replace("{{name}}", Utils._o3b7d4d2d("cat")), 
		"it says why")
	assert_eq(Network.send_queue.size(), 0, "and sends nothing")





func _o924b5bc1() -> void :
	var held: Array = [["battletutor1", 1], ["foxpet", 1, FOX_STAMP], ["catpet", 1]]
	var profile: Profile = _oa4ae98aa({0: PIP.duplicate(true), 2: SCRAP.duplicate(true)}, 2, held)
	var page: ProfilePets = profile.pets_page

	page._oc33320fb(Enums.PetKeeperView.Register)

	var rows: Array = page.den_popup.list.get_children()
	var bag: Array = page.den_popup._o95d2cc79.get_children()

	assert_true(page.den_popup.visible, "the keeper's view opens")
	assert_eq(page.den_popup.title_label.text, "PETS_KEEPER_REGISTER", "named for registering")
	assert_eq(rows.size(), 1, "the cat alone, Pip left out")
	assert_eq((rows[0] as PetDenRow).keeper_button.text, "PETS_REGISTER", "Register on the cat")
	assert_false((rows[0] as PetDenRow)._o25f72630.visible, "which has no Bond")
	assert_eq((rows[0] as PetDenRow).detail_label.text, tr("PETS_NOT_REGISTERED_SHORT"), "and no level")
	assert_false(page.den_popup._o9217f45e.visible, "no adoption line")
	assert_true(page.den_popup._o0faed388.visible, "the bag has its heading")
	assert_eq(bag.size(), 2, "a row a pet item, the charm left out")
	assert_eq((bag[0] as PetDenRow).detail_label.text, Utils._oa84e9c36(FOX_STAMP), "the fox with its perks")
	assert_false((bag[0] as PetDenRow)._o588ff071.disabled, "which can be registered")
	assert_false((bag[0] as PetDenRow)._o25f72630.visible, "with no fox to bond into")
	assert_false((bag[1] as PetDenRow)._o588ff071.disabled, "a second cat registers as a pet of its own")
	assert_false((bag[1] as PetDenRow)._o25f72630.visible, "and a default cat takes no Bond")
	assert_eq(page.selected_id, 2, "the pane moves to the cat")
	assert_true(page.keeper_button.visible, "and offers the keeper's action too")
	assert_eq(page.keeper_button.text, "PETS_REGISTER", "Register")

	page.den_popup.close()
	profile.hide()

	assert_false(page._o08d86a52, "closing the page ends keeper mode")
	assert_false(page.den_popup.keeper, "and the den is the den again")



func _o5ca27076() -> void :
	var held: Array = [["foxpet", 1, FOX_STAMP]]
	var profile: Profile = _oa4ae98aa({0: PIP.duplicate(true), 2: SCRAP.duplicate(true)}, 2, held)
	var page: ProfilePets = profile.pets_page

	page._oc33320fb(Enums.PetKeeperView.Adopt)

	var rows: Array = page.den_popup.list.get_children()

	assert_eq(page.den_popup.title_label.text, "PETS_KEEPER_ADOPT", "named for adoption")
	assert_eq(rows.size(), 1, "Pip alone, the cat left out")
	assert_eq((rows[0] as PetDenRow).keeper_button.text, "PETS_ADOPT", "Adopt on Pip")
	assert_false(page.den_popup._o0faed388.visible or page.den_popup._o95d2cc79.visible or page.den_popup._ocbad4b96.visible, 
		"no bag")
	assert_false(page.den_popup._o9217f45e.visible, "and no empty line")
	assert_eq(page.keeper_button.text, "PETS_ADOPT", "the pane offers Adopt on Pip")

	page.select_pet(2)

	assert_false(page.keeper_button.visible, "and nothing on the cat")


func _o2a1ddf7b() -> void :
	var page: ProfilePets = _oa4ae98aa({2: SCRAP.duplicate(true)}).pets_page

	page._oc33320fb(Enums.PetKeeperView.Adopt)

	assert_eq(page.den_popup.list.get_child_count(), 0, "no rows")
	assert_true(page.den_popup._o9217f45e.visible, "the empty line")
	assert_false(page.keeper_button.visible, "and no keeper's action on the cat")



func _o35b99abd() -> void :
	var held: Array = [["raccoonpet", 1]]
	var profile: Profile = _oa4ae98aa({0: make_raccoon(0, "Bandit", 14), 5: make_raccoon(5, "", 3)}, 2, held)
	var page: ProfilePets = profile.pets_page

	page._oc33320fb(Enums.PetKeeperView.Adopt)

	var rows: Array = page.den_popup.list.get_children()
	var species: String = Utils._o3b7d4d2d("raccoon")

	assert_eq(rows.size(), 2, "a row each")
	assert_eq([(rows[0] as PetDenRow)._o5a2a3c79, (rows[1] as PetDenRow)._o5a2a3c79], [0, 5], "by den id")
	assert_eq((rows[0] as PetDenRow).name_label.text, "Bandit", "the named one")
	assert_eq((rows[1] as PetDenRow).name_label.text, species, "the other by species")
	assert_eq((rows[0] as PetDenRow).detail_label.text, tr("PETS_DEN_SPECIES") % [14, species], "at its level")
	assert_eq((rows[1] as PetDenRow).detail_label.text, tr("PETS_DEN_SPECIES") % [3, species], "and the other at its own")

	page._oc33320fb(Enums.PetKeeperView.Register)

	var bag: PetDenRow = page.den_popup._o95d2cc79.get_child(0) as PetDenRow

	assert_false(bag._o588ff071.disabled, "the bag raccoon registers as a third")
	assert_true(bag._o25f72630.visible and not bag._o25f72630.disabled, "or bonds")


func _oacd5597e() -> void :
	var held: Array = [["logs", 1], ["raccoonpet", 1]]
	var profile: Profile = _oa4ae98aa({0: make_raccoon(0, "Bandit", 14), 5: make_raccoon(5, "Patch", 3)}, 2, held)
	var page: ProfilePets = profile.pets_page

	page.open_den()
	(page.den_popup.list.get_child(1) as PetDenRow)._o25f72630.pressed.emit()

	assert_string_contains(_ob4d6c933(profile), "Patch", "the pet it feeds is named")

	profile.notification_popup.handle_accepted()

	var packet: IncomingPacket = _obf27be55()

	assert_eq(packet.read_byte(), Opcodes.Pet.Bond, "Bond")
	assert_eq(packet.read_unsigned_short(), 5, "Patch, by den id")
	assert_eq(packet.read_unsigned_short(), 1, "the raccoon in slot 1")
	assert_eq(packet.remaining(), 0, "nothing more")


func _o135d34eb() -> void :
	var held: Array = [["logs", 1], ["raccoonpet", 1]]
	var profile: Profile = _oa4ae98aa({5: make_raccoon(5, "Patch", 3)}, 2, held)
	var page: ProfilePets = profile.pets_page

	page._oc33320fb(Enums.PetKeeperView.Register)
	(page.den_popup._o95d2cc79.get_child(0) as PetDenRow)._o25f72630.pressed.emit()
	profile.notification_popup.handle_accepted()

	var packet: IncomingPacket = _obf27be55()

	assert_eq(packet.read_byte(), Opcodes.Pet.Bond, "Bond")
	assert_eq(packet.read_unsigned_short(), 5, "into the one raccoon")
	assert_eq(packet.read_unsigned_short(), 1, "from the bag row's slot")

	Network.send_queue.clear()
	StateHub.pets[0] = make_raccoon(0, "Bandit", 14)
	page.display_den()
	(page.den_popup._o95d2cc79.get_child(0) as PetDenRow)._o25f72630.pressed.emit()

	assert_eq(Network.send_queue.size(), 0, "with two, nothing is sent")
	assert_false(profile.notification_popup.pending_accept.is_valid(), "and nothing is asked: the rows pick")


func _oe5f2b5c5() -> void :
	var page: ProfilePets = _oa4ae98aa({0: PIP.duplicate(true)}).pets_page

	page._oc33320fb(Enums.PetKeeperView.Register)

	assert_true(page.den_popup._ocbad4b96.visible, "the empty line")
	assert_false(page.den_popup._o95d2cc79.visible, "in place of a list")

	page.leave_keeper_mode()

	assert_false(page.den_popup._o0faed388.visible or page.den_popup._ocbad4b96.visible, "gone with the keeper")




func _oeb8691a3() -> void :
	var profile: Profile = _oa4ae98aa({2: SCRAP.duplicate(true)})
	var page: ProfilePets = profile.pets_page

	page._oc33320fb(Enums.PetKeeperView.Register)
	page.den_popup.close()
	page.keeper_button.pressed.emit()

	assert_eq(_ob4d6c933(profile), tr("PETS_REGISTER_CONFIRM") % Utils._o3b7d4d2d("cat"), "it binds, it says")
	assert_eq(Network.send_queue.size(), 0, "nothing goes before the answer")

	profile.notification_popup.handle_accepted()

	var packet: IncomingPacket = _obf27be55()

	assert_eq(packet.read_byte(), Opcodes.Pet.Register, "Register")
	assert_eq(packet.read_unsigned_short(), 2, "the cat, by den id")
	assert_eq(packet.read_unsigned_short(), PetHandler._o45c397c3, "and no inventory index")
	assert_eq(packet.remaining(), 0, "nothing more")


func _o1aea8944() -> void :
	var profile: Profile = _oa4ae98aa({}, 1, [["battletutor1", 1], ["foxpet", 1, FOX_STAMP]])
	var page: ProfilePets = profile.pets_page

	page._oc33320fb(Enums.PetKeeperView.Register)
	(page.den_popup._o95d2cc79.get_child(0) as PetDenRow)._o588ff071.pressed.emit()

	assert_eq(_ob4d6c933(profile), tr("PETS_REGISTER_CONFIRM") % Utils._o3b7d4d2d("fox"), "it binds, it says")

	profile.notification_popup.handle_accepted()

	var packet: IncomingPacket = _obf27be55()

	assert_eq(packet.read_byte(), Opcodes.Pet.Register, "Register")
	assert_eq(packet.read_unsigned_short(), PetHandler._o45c397c3, "no den id")
	assert_eq(packet.read_unsigned_short(), 1, "from inventory slot 1")
	assert_eq(packet.remaining(), 0, "nothing more")


func _o30e02ca6() -> void :
	var profile: Profile = _oa4ae98aa({0: PIP.duplicate(true)})
	var page: ProfilePets = profile.pets_page

	page._oc33320fb(Enums.PetKeeperView.Adopt)
	page.den_popup.close()
	page.keeper_button.pressed.emit()

	assert_eq(_ob4d6c933(profile), tr("PETS_ADOPT_CONFIRM") % ["Pip", Utils._odaa9ab7d(25000)], "the pet and the price")
	assert_string_contains(_ob4d6c933(profile), "Pip", "named")
	assert_eq(Network.send_queue.size(), 0, "nothing goes before the answer")

	profile.notification_popup.handle_accepted()

	var packet: IncomingPacket = _obf27be55()

	assert_eq(packet.read_byte(), Opcodes.Pet.Adopt, "Adopt")
	assert_eq(packet.read_unsigned_short(), 0, "the rat, by den id")


func _o3d11b8d8() -> void :
	var packed: Dictionary = PIP.duplicate(true)

	packed.pack_used = 2

	var profile: Profile = _oa4ae98aa({0: packed})

	profile.pets_page.handle_adopt_requested(0)

	assert_eq(_ob4d6c933(profile), tr("PETS_ADOPT_PACK") % "Pip", "it says to empty the pack")
	assert_false(profile.notification_popup.pending_accept.is_valid(), "a notice, not a question")
	assert_eq(Network.send_queue.size(), 0, "and nothing is sent")


func _o910ce968() -> void :
	var profile: Profile = _oa4ae98aa({0: PIP.duplicate(true)}, 1, [["battletutor2", 1], ["logs", 1]])
	var page: ProfilePets = profile.pets_page
	var charm: Dictionary = {"from": 0, "from_container": Modules.ContainerType.Inventory}

	page._o0e09b21a[1]._off9626ff(Vector2.ZERO, charm)

	assert_eq(_ob4d6c933(profile), tr("PETS_APPLY_REPLACE_CONFIRM") % ["Battle Tutor II", 1, "Pip", "Battle Tutor I"], 
		"Battle Tutor II goes to its line's slot 1, replacing Tutor I")

	profile.notification_popup.handle_declined()
	StateHub.pets[0].perks = ["", "saddlebag1", "", "", ""]
	page._o0e09b21a[1]._off9626ff(Vector2.ZERO, charm)

	assert_eq(_ob4d6c933(profile), tr("PETS_APPLY_REPLACE_CONFIRM") % ["Battle Tutor II", 2, "Pip", "Saddlebag I"], 
		"dropped over Saddlebag, it names what it destroys")

	profile.notification_popup.handle_declined()
	page._o0e09b21a[2]._off9626ff(Vector2.ZERO, charm)

	assert_eq(_ob4d6c933(profile), tr("PETS_APPLY_CONFIRM") % ["Battle Tutor II", 3, "Pip"], "an empty slot loses nothing")
	assert_eq(Network.send_queue.size(), 0, "and nothing went while asking")


func _o63cc0e1e() -> void :
	var profile: Profile = _oa4ae98aa({0: PIP.duplicate(true)}, 1, [["battletutor1", 1]])

	profile.pets_page._o1129afa2(-1, 0)

	assert_eq(_ob4d6c933(profile), tr("misc:PET_PERK_LOWER").replace("{{name}}", "Pip"), "it says why")
	assert_eq(Network.send_queue.size(), 0, "and sends nothing")




func _o9184d4ed() -> void :
	var row: PetPerkRow = _oa4ae98aa({0: PIP.duplicate(true)}).pets_page._o0e09b21a[0]

	assert_false(row.has_signal("clear_requested"), "no clear signal")
	assert_false(row.has_method("handle_input"), "and no right click or context button route")
	assert_false(row._od5646f52.text.contains(tr("PETS_CLEAR")), "and the tooltip offers none")


func _odae3c390() -> void :
	var profile: Profile = _oa4ae98aa({1: FANG.duplicate(true)}, 1, [["battletutor2", 1]])
	var rows: Array[PetPerkRow] = profile.pets_page._o0e09b21a
	var charm: Dictionary = {"from": 0, "from_container": Modules.ContainerType.Inventory}

	assert_true(rows[0]._oe4c71be5.visible, "Craft Tutor II wears the tag")
	assert_false(rows[1]._oe4c71be5.visible, "Saddlebag does not")
	assert_false(rows[0]._o91614b18(Vector2.ZERO, charm), "no drop on the built-in perk")
	assert_true(rows[1]._o91614b18(Vector2.ZERO, charm), "one on another perk")

	profile.pets_page._o1129afa2(0, 0)

	assert_eq(_ob4d6c933(profile), tr("misc:PET_BUILT_IN"), "aimed at it, it says why")
	assert_eq(Network.send_queue.size(), 0, "and sends nothing")



func _oda3d716b() -> void :
	var page: ProfilePets = _oa4ae98aa({0: PIP.duplicate(true), 1: FANG.duplicate(true)}).pets_page

	assert_eq(page._o0e09b21a[0]._ocd95bb9a.text, tr("PETS_EFFECT_COMBAT_EXPERIENCE") % 2, "the lead's Battle Tutor works")

	page.tiles[1].pressed.emit()

	assert_eq(page.selected_id, 1, "the fox is picked")
	assert_eq(page._o0e09b21a[0]._ocd95bb9a.text, tr("PETS_LEAD_ONLY"), "Craft Tutor is off behind the lead")
	assert_eq(page._o0e09b21a[1]._ocd95bb9a.text, tr("PETS_EFFECT_BAG_SLOTS") % 4, "Saddlebag stays active")
	assert_eq(page._o0e09b21a[2]._ocd95bb9a.text, tr("PETS_LEAD_ONLY"), "and Lucky Paw is off")
	assert_string_contains(page._o0e09b21a[2]._od5646f52.text, tr("PETS_PERK_LEAD_ONLY") % "Fang", "the tooltip says why")



func _of14e40a2() -> void :
	var effect: Dictionary = Enums.PetPerkEffect

	assert_eq(ProfilePets._o37a9cde0({"effect": effect.GoldFind, "value": 6}), tr("PETS_EFFECT_GOLD_FIND") % 6, "Gold Finder")
	assert_eq(ProfilePets._o37a9cde0({"effect": effect.WellFedDuration, "value": 200}), tr("PETS_EFFECT_WELL_FED_DURATION") % 200, 
		"Long Feast")
	assert_eq(ProfilePets._o37a9cde0({"effect": effect.HungerRate, "value": 50}), tr("PETS_EFFECT_HUNGER_RATE") % 50, 
		"a lower bowl slows hunger")
	assert_eq(ProfilePets._o37a9cde0({"effect": effect.HungerRate, "value": 100}), tr("PETS_EFFECT_NEVER_HUNGRY"), 
		"the top bowl stops it")

	for key in EffectKeys._oec008d50:
		assert_false(ProfilePets._oa982b412.get(effect[key], ProfilePets.PerkTarget.OWNER) == ProfilePets.PerkTarget.OWNER, 
			"%s works on the pet" % key)

	for key in ["GoldFind", "StaminaRegen", "Durability", "HearthExperience", "ArtisanExperience", "DivinityExperience"]:
		assert_false(ProfilePets._oa982b412.has(effect[key]), "%s is the lead's alone" % key)

	assert_eq(ProfilePets._oe3b59678.size(), effect.size(), "every effect has a line")




func _oc571e91e() -> void :
	var text: String = Utils._oa84e9c36(FOX_STAMP)
	var slot: SlotElement = (load(_of7ef26a5) as PackedScene).instantiate() as SlotElement

	assert_eq(text, "\n".join([tr("PETS_STAMP_COMES_WITH") % "Lucky Paw I", tr("PETS_STAMP_BUILT_IN") % "Craft Tutor II"]), 
		"Comes with, then Built-in")
	assert_eq(Utils._oa84e9c36({}), "", "nothing for any other item")

	add_child_autofree(slot)
	slot._o68835b94("foxpet", 1, {}, false, false, {}, 0, FOX_STAMP)

	assert_string_contains(slot.text, text, "the hover names them")
	assert_eq(slot.pet_stamp, FOX_STAMP, "and the slot keeps them")


func _o6189d15d() -> void :
	var inventory: ContainerNode = (load("res://scenes/gui/elements/inventory.tscn") as PackedScene).instantiate() as ContainerNode

	_o57cdab87(inventory)
	inventory._obb391281([{
		"index": 0, "key": "foxpet", "count": 1, "tab": 0, "locked": false, "durability": -1, "enchantments": {}, 
		"trophy": {}, "charges": 0, "pet_stamp": FOX_STAMP
	}])

	var slot: SlotElement = inventory.grid.get_child(0) as SlotElement
	var menu: ActionMenu = inventory.get_node("Action Menu") as ActionMenu

	menu.update(0, slot)

	assert_string_contains(menu.description_label.text, Utils._oa84e9c36(FOX_STAMP), "Comes with and Built-in on the card")
	assert_false(slot.durability_bar.visible, "and no durability bar on an item without one")


func _o9af65098() -> void :
	var menu: ActionMenu = _o75810f5b("raccoonpet", 2)
	var types: Array[String] = []

	for child in menu.buttons.get_children():
		types.append((child as ActionButton).type)

	var summon: ActionButton = menu._obb6cc386(Modules._oa5ebe96e.Summon)

	assert_eq(types, [Modules._oa5ebe96e.Summon] as Array[String], "Summon alone, no Drop or Drop Many")
	assert_eq(summon.texture_normal, Resources._o288e26dc[Modules._oa5ebe96e.Summon].normal, "the paw")
	assert_eq((summon.texture_normal as AtlasTexture).region, Rect2(0, 272, 21, 19), "cut from its row of the sheet")
	assert_eq((summon.get_node(ActionMenu._o3102f925) as Tooltip).text, "PETS_SUMMON", "captioned Summon")
	assert_eq(_o75810f5b("logs", 2).buttons.get_child_count(), 2, "any other item keeps Drop and Drop Many")


func _o60af50a6() -> void :
	var menu: ActionMenu = _o75810f5b("raccoonpet", 2)

	menu._obb6cc386(Modules._oa5ebe96e.Summon).pressed.emit()

	assert_eq(_o81953903(), [Opcodes.ContainerOpcode.Select, 0, Modules._oa5ebe96e.Summon], "the button")

	menu = _o75810f5b("raccoonpet", 2)
	menu._oc75806db(0, 2)

	assert_eq(_o81953903(), [Opcodes.ContainerOpcode.Select, 0, Modules._oa5ebe96e.Summon], "a ctrl+click")

	menu = _o75810f5b("raccoonpet", 2)
	menu._odd194e20(2)

	assert_eq(_o81953903(), [Opcodes.ContainerOpcode.Select, 0, Modules._oa5ebe96e.Summon], "a drop of many")

	menu = _o75810f5b("raccoonpet", 2)
	menu._o0fe3a137(Modules._oa5ebe96e.DropOne)

	assert_eq(_o81953903(), [Opcodes.ContainerOpcode.Select, 0, Modules._oa5ebe96e.Summon], "a drop")


func _o397d09fe() -> void :
	var profile: Profile = _oa4ae98aa({})
	var page: ProfilePets = profile.pets_page

	profile._o8c2aadb2 = Enums.ProfilePage.Pets
	profile._occac88a3({
		"display_name": "thessaly", "pets": [{"key": "cat", "name": "", "level": 0, "perks": ["", "", "", "", "", ""]}]
	})

	assert_eq(page.name_label.text, Utils._o3b7d4d2d("cat"), "by species")
	assert_false(page._o5f288a8f.visible, "no level")
	assert_false(page._o39439262.visible, "nothing about binding")
	assert_eq(page.tiles[0].detail_label.text, tr("PETS_NOT_REGISTERED_SHORT"), "and none on its tile")


func _o9303151a() -> void :
	var pet: Pet = _o60e63eaa(0)

	assert_eq(pet._od4ebe11f(), pet.display_name, "the name alone")

	pet.set_identity("", 5)

	assert_eq(pet._od4ebe11f(), pet.display_name + " " + (tr("ENTITY_LEVEL") % [5]), "with its level once trained")






class EchoPacker extends RefCounted:



	func pack(buffer: PackedByteArray) -> PackedByteArray:
		return buffer


class EffectKeys extends RefCounted:

	const _oec008d50: Array[String] = ["BagSlots", "PetExperience", "HungerRate", "WellFedDuration", "FoodEfficiency"]

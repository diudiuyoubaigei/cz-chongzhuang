extends GutTest










var enchanter: Enchanter


var _o93395e68: int = 0






const SWORD: String = "bronzesword"
const RING: String = "ringgold"
const _o5bd85a61: String = "bronzepickaxe"


const _o48b089ab: String = "ironroundshield"



const SLOTS: Array = [
	{"index": 0, "key": SWORD, "count": 1, "locked": false, "enchantments": {}}, 
	{"index": 1, "key": "shardt3", "count": 10, "locked": false}, 
	{"index": 2, "key": "shardtfailed", "count": 5, "locked": false}, 
	{"index": 3, "key": RING, "count": 1, "locked": false, "enchantments": {43: {"level": 2}}}, 
	{"index": 4, "key": "shardt5", "count": 8, "locked": false}
]



const NEW_KEY: String = "test_curse"
const NEW_ID: int = 200
const NEW_DEFINITION: Dictionary = {
	"id": NEW_ID, "name": "Test Curse", "fits": ["melee"], "maxLevel": 3, "chance": [5, 10, 15], "slowMs": 2500, 
	"radius": 3, "description": "Slows for {{slow}} s within {{radius}} tiles, {{chance}}% of hits."
}


const FIRE_BIT: int = 1 << (Modules.Element.Fire - 1)
const _o0c581bc5: int = 1 << (Modules.Element.Water - 1)


const LOCALES: Array[String] = [
	"en", "fr", "es", "nl", "id", "pt", "ro", "ru", "tl", "pl", "ar", "nb", "hi", "de", "ja", "it", "tr", "ko", "zh"
]



const _ob7581ef1: Dictionary = {
	"melee": 11, "bow": 11, "staff": 8, "rod": 8, "pickaxe": 5, "axe": 5, "scythe": 5, "helmet": 9, "chestplate": 7, 
	"legplates": 7, "boots": 8, "shield": 5, "cape": 0, "pendant": 4, "ring": 6
}






func _o7594f807() -> void :
	Network.send_queue.clear()

	_o93395e68 = StateHub.player.rank


func _o8d502f94() -> void :
	StateHub.player.rank = _o93395e68
	StateHub.inventory.clear()
	Network.send_queue.clear()


	Utils.enchantment_definitions.erase(NEW_KEY)
	Resources.SpriteOverrides.erase("enchantments/testcurse.png")
	Utils._o778be3cb += 1

	enchanter = null







func _ofe452643(opcode: int, data: Dictionary) -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Enchant, opcode)

	outgoing.write_data(data)

	return IncomingPacket.new(outgoing.buffer)





func _o4c522ded(opcode: int, data: Dictionary) -> PackedByteArray:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Enchant, opcode)

	outgoing.write_data(data)

	return outgoing.buffer




func open_panel(member: bool = false) -> Enchanter:
	StateHub.player.rank = Modules.Ranks.TierOne if member else Modules.Ranks.None
	StateHub.inventory.apply({"opcode": Opcodes.ContainerOpcode.Batch, "type": Modules.ContainerType.Inventory, 
		"slots": SLOTS.duplicate(true)})

	enchanter = load("res://scenes/gui/elements/enchanter.tscn").instantiate()

	add_child_autofree(enchanter)
	enchanter.open()

	return enchanter







func _o0b132279(item: int, shard: int, slots: int, pool: Array[int]) -> Dictionary:
	return {"opcode": Opcodes.Enchant.Odds, "item": item, "shard": shard, "success_ppm": 150000, 
		"extra_ppm": 59405, "slots": slots, "held": 0, "pool": pool}



func _oe315b146() -> void :
	assert_eq(Opcodes.Enchant.Select, 0, "SELECT keeps its place")
	assert_eq(Opcodes.Enchant.Confirm, 1, "CONFIRM keeps its place")
	assert_eq(Opcodes.Enchant.Odds, 2, "ODDS is appended")
	assert_eq(Opcodes.Enchant.AutoPreview, 3, "AUTO_PREVIEW follows")
	assert_eq(Opcodes.Enchant.AutoStart, 4, "AUTO_START follows")
	assert_eq(Opcodes.Enchant.AutoStop, 5, "AUTO_STOP follows")
	assert_eq(Opcodes.Enchant.AutoProgress, 6, "AUTO_PROGRESS follows")
	assert_eq(Opcodes.Enchant.AutoEnd, 7, "AUTO_END closes the list")
	assert_eq(Enums.Enchantment.size(), 68, "every pinned id is mirrored")
	assert_eq(Enums.Enchantment.Executioner, 8, "Double Edged became Executioner in place")
	assert_eq(Enums.Enchantment.Prismatic_3, 48, "the Prismatic versions close the first wave")
	assert_eq(Enums.Enchantment.MeleeWard, 49, "the second wave is appended after them")
	assert_eq(Enums.Enchantment.Reverence, 67, "and Reverence closes the enum")

func _o4d793be7() -> void :
	var info: Dictionary = EnchantHandler.read(_ofe452643(Opcodes.Enchant.Select, 
		{"index_short": 12, "shard_bool": true, "cleansing_bool": true}))

	assert_eq(info.index, 12, "index")
	assert_true(info.is_shard, "shard flag")
	assert_true(info.is_disenchant, "Cleansing flag")

func _o2f195206() -> void :
	var info: Dictionary = EnchantHandler.read(_ofe452643(Opcodes.Enchant.Odds, {
		"item_short": 4, "shard_short": 7, "success_int": 150000, "extra_int": 59405, "slots_u8": 2, 
		"held_u8": 1, "count_u8": 3, "pool_bytes": PackedByteArray([0, 19, 46])
	}))

	assert_eq(info.opcode, Opcodes.Enchant.Odds, "opcode")
	assert_eq([info.item, info.shard], [4, 7], "the pair it answers")
	assert_eq(info.success_ppm, 150000, "per-shard chance")
	assert_eq(info.extra_ppm, 59405, "extra slot chance")
	assert_eq([info.slots, info.held], [2, 1], "slots and held")
	assert_eq(info.pool, [0, 19, 46], "the pool, Prismatic once")

func _o76d19a27() -> void :
	var info: Dictionary = EnchantHandler.read(_ofe452643(Opcodes.Enchant.Odds, {
		"item_short": 4, "shard_short": 7, "success_int": 0, "extra_int": 0, "slots_u8": 2, "held_u8": 0, 
		"count_u8": 0
	}))

	assert_eq(info.pool, [], "a Cleansing Shard selection has no pool")

func _oe3d1c0cb() -> void :
	var info: Dictionary = EnchantHandler.read(_ofe452643(Opcodes.Enchant.AutoPreview, {
		"status_u8": Modules.AutoEnchantStatus.NeedsConfirm, "match_int": 2500, "shards_int": 2667, 
		"cleansing_int": 399, "enough_u8": 41
	}))

	assert_eq(info.status, Modules.AutoEnchantStatus.NeedsConfirm, "status")
	assert_eq(info.match_ppm, 2500, "match chance")
	assert_eq([info.expected_shards, info.expected_cleansing], [2667, 399], "expected costs")
	assert_eq(info.enough_percent, 41, "coverage")

func _oc4bfe827() -> void :
	var block: PackedByteArray = PackedByteArray([2, 0, 3, 46, FIRE_BIT | _o0c581bc5])
	var progress: Dictionary = EnchantHandler.read(_ofe452643(Opcodes.Enchant.AutoProgress, {
		"shards_int": 30, "cleansing_int": 4, "successes_int": 5, "block_bytes": block
	}))

	assert_eq([progress.shards_used, progress.cleansing_used, progress.successes], [30, 4, 5], "counters")
	assert_eq(progress.enchantments, {0: {"level": 3}, 46: {"level": FIRE_BIT | _o0c581bc5}}, "block")

	var end: Dictionary = EnchantHandler.read(_ofe452643(Opcodes.Enchant.AutoEnd, {
		"reason_u8": Modules.AutoEnchantStop.OutOfCleansing, "shards_int": 31, "cleansing_int": 5, 
		"successes_int": 6, "block_bytes": PackedByteArray([0])
	}))

	assert_eq(end.reason, Modules.AutoEnchantStop.OutOfCleansing, "reason leads")
	assert_eq([end.shards_used, end.cleansing_used, end.successes], [31, 5, 6], "then the counters")
	assert_eq(end.enchantments, {}, "an empty block")

func _o89237930() -> void :
	var odds: PackedByteArray = _o4c522ded(Opcodes.Enchant.Odds, EnchantHandler.build_odds(3, 5))

	assert_eq(odds, PackedByteArray([Packets.Enchant, Opcodes.Enchant.Odds, 0, 3, 0, 5]), "ODDS: two shorts")

	var targets: Array = [{"id": 0, "min": 2}, {"id": EnchantHandler._o4195d86f, "min": 0}]
	var preview: PackedByteArray = _o4c522ded(Opcodes.Enchant.AutoPreview, 
		EnchantHandler._o93181848(3, 5, 6, targets))

	assert_eq(preview, PackedByteArray([Packets.Enchant, Opcodes.Enchant.AutoPreview, 0, 3, 0, 5, 0, 6, 2, 0, 2, 
		254, 0]), "AUTO_PREVIEW: three shorts, the count, then id and level pairs")

	var start: PackedByteArray = _o4c522ded(Opcodes.Enchant.AutoStart, 
		EnchantHandler._o93181848(3, 5, 6, [{"id": EnchantHandler._o8f387368, "min": 1}], true, true))

	assert_eq(start, PackedByteArray([Packets.Enchant, Opcodes.Enchant.AutoStart, 0, 3, 0, 5, 0, 6, 1, 255, 1, 1]), 
		"AUTO_START: the preview, then the wipe answer")



func _o7e4ef1a7() -> void :
	var line: String = EnchantData.get_line(Enums.Enchantment.LifeSteal, 3, "melee")

	assert_string_contains(line, "Life Steal III", "name and numeral")
	assert_string_contains(line, "15%", "the amount at level 3")
	assert_string_contains(line, "30%", "the chance")
	assert_false(line.contains("{{"), "every placeholder filled")

func _o5997eaa9() -> void :
	for id in EnchantData.get_ids():

		if EnchantData.is_retired(id):
			continue

		var effect: String = EnchantData._od05d54c2(id, 1) if not EnchantData._od7313965(id) else\
		EnchantData._o55035afb(FIRE_BIT)

		assert_false(effect.contains("{{"), EnchantData._o85a26e9e(id) + " fills every placeholder")
		assert_false(effect.begins_with("ENCHANT_"), EnchantData._o85a26e9e(id) + " has a translated template")






func add_new_enchantment(definition: Dictionary = NEW_DEFINITION) -> void :
	Utils.enchantment_definitions[NEW_KEY] = definition.duplicate(true)
	Utils._o778be3cb += 1

func _oda62c3a7() -> void :
	add_new_enchantment()

	assert_true(EnchantData._o7b35eb6e(NEW_ID), "known from the data alone")
	assert_eq(EnchantData.get_display_name(NEW_ID), "Test Curse", "named by the data")
	assert_eq(EnchantData._od05d54c2(NEW_ID, 2), "Slows for 2.5 s within 3 tiles, 10% of hits.", 
		"a new field, a millisecond field and a level field, all filled")
	assert_eq(EnchantData._od05d54c2(NEW_ID, 0), "Slows for 2.5 s within 3 tiles, 5/10/15% of hits.", 
		"the codex reads every level")
	assert_true(EnchantData.get_line(NEW_ID, 2, "melee").contains("Test Curse II: Slows"), "the tooltip line")
	assert_not_null(EnchantData._o06142e06(NEW_ID), "a frame badge without art")
	assert_true(EnchantData._od2ad77c3("melee").has(NEW_ID), "in the codex for what it fits")

func _o05bd2e5a() -> void :
	var definition: Dictionary = NEW_DEFINITION.duplicate(true)

	definition.erase("description")
	add_new_enchantment(definition)

	assert_eq(EnchantData._od05d54c2(NEW_ID, 1), "", "no text rather than its key")
	assert_false(EnchantData.get_line(NEW_ID, 1, "melee").contains(":"), "the name alone")

func _of30d2f4d() -> void :
	add_new_enchantment()

	var sent: ImageTexture = ImageTexture.create_from_image(Image.create(7, 7, false, Image.FORMAT_RGBA8))

	Resources.SpriteOverrides["enchantments/testcurse.png"] = sent

	assert_eq(EnchantData._o06142e06(NEW_ID), sent, "the sent badge")
	assert_eq(EnchantData.get_icon(NEW_ID), sent, "and the codex shows it while no icon was sent")

func _ob49dca75() -> void :
	var updater: Node = (load("res://scripts/Updater.gd") as GDScript).new()

	autofree(updater)
	updater.cache_data = {"major_version": "1", "version": "2"}

	assert_true(updater.get_lacking_updates().has(Opcodes.Update.Enchantments), "asked for while missing")

	updater.cache_data[updater._oae1c6475] = {NEW_KEY: NEW_DEFINITION.duplicate(true)}

	assert_false(updater.get_lacking_updates().has(Opcodes.Update.Enchantments), "not once held")

	updater._oc43e2cca(updater._oae1c6475, Utils.enchantment_definitions, "enchantment")

	assert_eq(EnchantData.get_display_name(NEW_ID), "Test Curse", "the cache load reaches the panels")

func _ofde4b8be() -> void :
	assert_eq(Opcodes.Update.Enchantments, Opcodes.Update.Pets + 1, "after Pets, as on the server")

func _of3512c81() -> void :
	var line: String = EnchantData.get_line(Enums.Enchantment.LifeSteal, 2, "ring")

	assert_string_contains(line, tr("ENCHANT_INERT"), "says it does nothing here")
	assert_string_contains(line, EnchantData._oa5b3cec7, "greyed")

func _o900fd21c() -> void :
	var lines: Array[String] = EnchantData._ofc7649b2({Enums.Enchantment.EarthsRiches: {"level": 2}}, RING)

	assert_eq(lines.size(), 2, "the line and the note")
	assert_string_contains(lines[1], tr("ENCHANT_LEGACY_RING"), "the legacy note closes the list")

	var tool_lines: Array[String] = EnchantData._ofc7649b2({Enums.Enchantment.EarthsRiches: {"level": 2}}, _o5bd85a61)

	assert_eq(tool_lines.size(), 1, "a pickaxe carries it plainly")

func _o5109c16f() -> void :
	var line: String = EnchantData.get_line(Enums.Enchantment.Prismatic_2, FIRE_BIT | _o0c581bc5, "melee")

	assert_string_contains(line, tr("ENCHANT_NAME_PRISMATIC") + " II", "its version numeral")
	assert_string_contains(line, tr("ELEMENT_FIRE"), "names Fire")
	assert_string_contains(line, tr("ELEMENT_WATER"), "names Water")
	assert_false(EnchantData._o10021b4d(Enums.Enchantment.Prismatic_2), "no level printed")

func _oa9a5731e() -> void :
	assert_string_contains(EnchantData.get_line(Enums.Enchantment.AntiStun, 3), tr("ENCHANT_RETIRED"), "retired")
	assert_eq(EnchantData._ofc7649b2({200: {"level": 1}}, SWORD), [], "an unknown id is left out")
	assert_eq(Utils._o43913d66({}), "", "no enchantments, no block")

func _o0fd95575() -> void :
	for id in EnchantData.get_ids():
		assert_not_null(EnchantData._o06142e06(id, FIRE_BIT), EnchantData._o85a26e9e(id) + " has a badge")
		assert_not_null(EnchantData.get_icon(id, FIRE_BIT), EnchantData._o85a26e9e(id) + " has a codex icon")



func _o17452f45() -> void :
	var melee: Array[int] = EnchantData._od2ad77c3("melee")

	assert_eq(EnchantData._o1fa4d813().size(), 15, "one block per gear kind")
	assert_true(melee.has(Enums.Enchantment.Executioner), "Executioner rolls on melee")
	assert_true(melee.has(Enums.Enchantment.Prismatic_1), "Prismatic rolls on melee")
	assert_false(melee.has(Enums.Enchantment.AntiStun), "retired ones are left out")
	assert_false(EnchantData._od2ad77c3("ring").has(Enums.Enchantment.EarthsRiches), "legacy ones do not roll")
	assert_string_contains(EnchantData._o2ef65e3a(Enums.Enchantment.LifeSteal), "5/10/15/20/25", "every level")

func _o85e93c10() -> void :
	var row: EnchantRow = load("res://resources/collection_log/enchant_row.tscn").instantiate()

	add_child_autofree(row)
	row.populate({"ordinal": Enums.Enchantment.Thorns, "discovered": true, "best": 4})

	assert_eq(row.name_label.text, EnchantData.get_display_name(Enums.Enchantment.Thorns), "name")
	assert_string_contains(row.best_label.text, "IV", "best level as a numeral")
	assert_string_contains(row.description_label.text, "10/12.5/15/17.5/20", "every level of the amount")



func _of38c5df1() -> void :
	open_panel()

	assert_true(enchanter._odaec4b52.visible, "no item yet")
	assert_eq(enchanter.odds_lines[0].text, tr("ENCHANTER_NO_SHARD"), "asks for a shard")
	assert_true(enchanter.go_button.disabled, "nothing to press")
	assert_eq(enchanter.result_label.text, tr("ENCHANTER_RESULT_NONE"), "no result yet")

func _o548418d7() -> void :
	open_panel()

	enchanter.handle_select(0, false)
	enchanter.handle_select(1, true)

	assert_eq(enchanter.last_request.opcode, Opcodes.Enchant.Odds, "asks the server for odds")
	assert_eq(enchanter.odds_lines[0].text, tr("ENCHANTER_ODDS_WAITING"), "waits for them")

	enchanter._o0d457cef(_o0b132279(0, 1, 2, [0, 1, 19]))

	assert_string_contains(enchanter.odds_lines[0].text, "15%", "per-shard chance off the wire")
	assert_string_contains(enchanter.odds_lines[1].text, "5.94%", "extra slot chance off the wire")
	assert_false(enchanter.go_button.disabled, "ready to enchant")
	assert_string_contains(enchanter.item_holds_label.text, "2", "holds two")

func _od0bfc0b5() -> void :
	open_panel()

	var slots: Array = SLOTS.duplicate(true)

	slots.append({"index": 5, "key": "shardt1", "count": 1, "locked": false})
	StateHub.inventory.apply({"opcode": Opcodes.ContainerOpcode.Batch, "type": Modules.ContainerType.Inventory, 
		"slots": slots})

	var one: Array = enchanter._o6275dcc9(_o0b132279(0, 5, 2, [0]))
	var five: Array = enchanter._o6275dcc9(_o0b132279(0, 4, 2, [0]))

	assert_eq(one[0][0], enchanter.fill("ENCHANTER_ODDS_SHARD_ONE", {"chance": Enchanter.format_ppm(150000)}), 
		"a tier 1 shard names one level")
	assert_eq(five[0][0], enchanter.fill("ENCHANTER_ODDS_SHARD", {"chance": Enchanter.format_ppm(150000), "tier": 5}), 
		"a tier 5 shard names the range")
	assert_false(tr("ENCHANTER_ODDS_SHARD_ONE").contains("{{tier}}"), "the one-level line needs no tier")

func _o1bae67c8() -> void :
	open_panel()


	var slots: Array = SLOTS.duplicate(true)

	slots[0]["key"] = _o48b089ab
	StateHub.inventory.apply({"opcode": Opcodes.ContainerOpcode.Batch, "type": Modules.ContainerType.Inventory, 
		"slots": slots})

	enchanter.handle_select(0, false)
	enchanter.handle_select(2, true, true)

	assert_eq(enchanter.go_button.text, tr("ENCHANTER_BUTTON_DISMANTLE"), "the button says dismantle")
	assert_false(enchanter.go_button.disabled, "it can be pressed")
	assert_eq(enchanter.odds_lines[1].text, tr("ENCHANTER_DISMANTLE_WARNING"), "and warns")

func _o5acdded8() -> void :
	open_panel()

	enchanter.handle_select(3, false)
	enchanter.handle_select(2, true, true)

	assert_eq(enchanter.go_button.text, tr("ENCHANTER_BUTTON_CLEANSE"), "the button says cleanse")
	assert_eq(enchanter.odds_lines[0].text, tr("ENCHANTER_CLEANSE_WIPES"), "and says what it does")

func _oec162a42() -> void :
	open_panel()

	enchanter.handle_select(0, false)
	enchanter.handle_select(1, true)
	enchanter._o0d457cef(_o0b132279(0, 1, 1, [0]))
	enchanter.handle_go()

	assert_eq(enchanter.last_request.opcode, Opcodes.Enchant.Confirm, "enchanting sends the confirm")

	StateHub.inventory.slots[0].enchantments = {0: {"level": 2}}
	StateHub.inventory.slots[1].count = 7

	enchanter._oae61ac17()

	assert_string_contains(enchanter.result_label.text, "Life Steal II", "names what landed")
	assert_string_contains(enchanter.result_label.text, "3", "and how many shards it took")



func _o2c6e9138() -> void :
	open_panel(false)

	enchanter.show_auto()

	assert_eq(enchanter._of0cf7b10[0].text, tr("ENCHANTER_MEMBERS_ONLY"), "says why")
	assert_true(enchanter._o06bf0ddf.visible, "offers the membership route")
	assert_true(enchanter._o216f4103.disabled, "cannot start")

func _of4608ff6() -> void :
	var open_ranks: Array = [Modules.Ranks.Moderator, Modules.Ranks.Admin, Modules.Ranks.HollowAdmin, 
		Modules.Ranks.Artist, Modules.Ranks.TierOne, Modules.Ranks.TierThree, Modules.Ranks.TierFour, 
		Modules.Ranks.TierSeven]
	var closed_ranks: Array = [Modules.Ranks.None, Modules.Ranks.Veteran, Modules.Ranks.Patron, Modules.Ranks.Cheater, 
		Modules.Ranks.Booster, Modules.Ranks.Streamer]

	open_panel(false)
	enchanter.show_auto()

	for rank in open_ranks + closed_ranks:
		var member: bool = open_ranks.has(rank)

		StateHub.player.rank = rank
		enchanter.refresh()

		assert_eq(enchanter._o4513696d(), member, "rank %d may auto-enchant: %s" % [rank, member])
		assert_eq(enchanter._o06bf0ddf.visible, not member, "rank %d sees the membership route: %s" % [rank, 
			not member])


	StateHub.player.rank = Modules.Ranks.Admin

	assert_false(StateHub.player._o7cca90d3(), "staff have no tier that runs out")

func _o4040ee39() -> void :
	open_panel(true)

	enchanter.show_auto()
	enchanter._ob80d8660(0)
	enchanter._ob80d8660(1)

	assert_eq(enchanter._of0cf7b10[0].text, tr("ENCHANTER_AUTO_INPUTS"), "waits for every input")

	enchanter._ob80d8660(2)

	assert_eq([enchanter.auto_item, enchanter.auto_shard, enchanter.auto_cleansing], [0, 1, 2], "sorted by key")
	assert_eq(enchanter.last_request.opcode, Opcodes.Enchant.Odds, "the rows wait on the odds")

	enchanter._o0d457cef(_o0b132279(0, 1, 2, [0, 1, 19, 46]))

	assert_true(enchanter._o9bce67bd[1].visible, "one row per slot")
	assert_false(enchanter._od59ff176(1).disabled, "which can be ticked")
	assert_true(enchanter._o9bce67bd[2].visible, "a row past the slots stays in place")
	assert_true(enchanter._od59ff176(2).disabled, "but is disabled")
	assert_true(enchanter.get_choice(2).disabled, "menu and all")
	assert_lt(enchanter._od59ff176(2).modulate.a, 1.0, "and greyed out")
	assert_eq(enchanter.last_request.opcode, Opcodes.Enchant.AutoPreview, "asks for a preview")
	assert_eq(enchanter.last_request.payload.targets_bytes, PackedByteArray([255, 1, 254, 0]), 
		"Any at level 1, then the unticked row")

	var choice: OptionButton = enchanter.get_choice(0)

	assert_eq(choice.item_count, 4, "Any and the pool, no Prismatic below tier 5")

func _o506e052d() -> void :
	open_panel(true)

	enchanter.show_auto()

	for index in [0, 4, 2]:
		enchanter._ob80d8660(index)

	enchanter._o0d457cef(_o0b132279(0, 4, 2, [0, 1, 46]))
	enchanter._o63da814c(true, 1)
	enchanter._obe4669ce(enchanter.get_choice(0).get_item_index(0), 0)

	var second: OptionButton = enchanter.get_choice(1)

	assert_eq(second.get_item_index(0), -1, "Life Steal taken by the first row")
	assert_ne(second.get_item_index(Enums.Enchantment.Prismatic_3), -1, "Prismatic III offered with tier 5 shards")

	enchanter._obe4669ce(second.get_item_index(Enums.Enchantment.Prismatic_1), 1)

	assert_eq(enchanter.get_choice(0).get_item_index(Enums.Enchantment.Prismatic_2), -1, "Prismatic only once")
	assert_eq(enchanter._o9bce67bd[1].get_node("Level/Label").text, "", "Prismatic has no level")

	for part in ["Minus", "Level", "Plus"]:
		assert_eq(enchanter._o9bce67bd[1].get_node(part).modulate.a, 0.0, "Prismatic hides the stepper: " + part)

	assert_eq(enchanter._of3846c7d(1).focus_mode, Control.FOCUS_NONE, "the hidden stepper takes no focus")
	assert_gt(enchanter._o9bce67bd[0].get_node("Level").modulate.a, 0.0, "a levelled row keeps its stepper")

func _oa9d68ce8() -> void :
	open_panel(true)

	enchanter.show_auto()

	for index in [0, 1, 2]:
		enchanter._ob80d8660(index)

	enchanter._o0d457cef(_o0b132279(0, 1, 1, [0, 1]))
	enchanter._obe3c0b9f({"status": Modules.AutoEnchantStatus.Ready, "match_ppm": 500000, 
		"expected_shards": 14, "expected_cleansing": 1, "enough_percent": 30})

	assert_false(enchanter._o216f4103.disabled, "READY starts")
	assert_string_contains(enchanter._of0cf7b10[0].text, "1 in 2", "the match chance")

	enchanter._obe3c0b9f({"status": Modules.AutoEnchantStatus.CannotRoll, "match_ppm": 0, 
		"expected_shards": 0, "expected_cleansing": 0, "enough_percent": 0})

	assert_true(enchanter._o216f4103.disabled, "a refusal does not")
	assert_eq(enchanter._of0cf7b10[0].text, tr("ENCHANTER_STATUS_CANNOT_ROLL"), "and says why")

func _od3d87abb() -> void :
	open_panel(true)

	enchanter.show_auto()

	for index in [0, 1, 2]:
		enchanter._ob80d8660(index)

	enchanter._o0d457cef(_o0b132279(0, 1, 1, [0, 1]))
	enchanter._obe3c0b9f({"status": Modules.AutoEnchantStatus.Ready, "match_ppm": 500000, 
		"expected_shards": 14, "expected_cleansing": 1, "enough_percent": 80})
	enchanter.handle_start()

	assert_eq(enchanter.last_request.opcode, Opcodes.Enchant.AutoStart, "starts")
	assert_true(enchanter.running, "running")
	assert_true(enchanter._oa3d210dc.disabled, "the manual tab is locked")

	enchanter._oecc1abbe({"shards_used": 3, "cleansing_used": 1, "successes": 1, "enchantments": {}})
	enchanter._ob80d8660(3)

	assert_eq(enchanter.auto_item, 0, "nothing moves mid-run")

	enchanter._oa8f0c1f2({"reason": Modules.AutoEnchantStop.OutOfShards, "shards_used": 10, "cleansing_used": 2, 
		"successes": 2, "enchantments": {1: {"level": 2}}})

	assert_false(enchanter.running, "stopped")
	assert_eq(enchanter.progress_lines[0].text, tr("ENCHANTER_END_OUT_OF_SHARDS"), "says why")
	assert_string_contains(enchanter.progress_lines[2].text, "Critical II", "and what it ended with")

func _of1796074() -> void :
	open_panel(true)

	enchanter.show_auto()

	for index in [0, 1, 2]:
		enchanter._ob80d8660(index)

	enchanter._o0d457cef(_o0b132279(0, 1, 1, [0, 1]))
	enchanter._obe3c0b9f({"status": Modules.AutoEnchantStatus.Ready, "match_ppm": 500000, 
		"expected_shards": 14, "expected_cleansing": 1, "enough_percent": 80})
	enchanter.handle_start()
	enchanter._obe3c0b9f({"status": Modules.AutoEnchantStatus.Busy, "match_ppm": 0, "expected_shards": 0, 
		"expected_cleansing": 0, "enough_percent": 0})

	assert_false(enchanter.running, "the start did not take")
	assert_eq(enchanter._of0cf7b10[0].text, tr("ENCHANTER_STATUS_BUSY"), "and the status says why")

func _of7944f62() -> void :
	open_panel(true)

	enchanter.show_auto()

	for index in [0, 1, 2]:
		enchanter._ob80d8660(index)

	enchanter._o0d457cef(_o0b132279(0, 1, 1, [0, 1]))
	enchanter._obe3c0b9f({"status": Modules.AutoEnchantStatus.Ready, "match_ppm": 500000, 
		"expected_shards": 14, "expected_cleansing": 1, "enough_percent": 80})
	enchanter.handle_start()
	enchanter._obe3c0b9f({"status": Modules.AutoEnchantStatus.Unavailable, "match_ppm": 0, "expected_shards": 0, 
		"expected_cleansing": 0, "enough_percent": 0})

	assert_false(enchanter.running, "the start did not take")
	assert_eq(enchanter._of0cf7b10[0].text, tr("ENCHANTER_STATUS_UNAVAILABLE"), "the status says why")
	assert_true(enchanter._o216f4103.disabled, "START waits")

	enchanter._od07109da(enchanter.retry_generation)

	assert_eq(enchanter.last_request.opcode, Opcodes.Enchant.AutoPreview, "the same inputs are asked again")

	enchanter._obe3c0b9f({"status": Modules.AutoEnchantStatus.Ready, "match_ppm": 500000, 
		"expected_shards": 14, "expected_cleansing": 1, "enough_percent": 80})

	assert_false(enchanter._o216f4103.disabled, "and START comes back")

func _o8046843e() -> void :
	open_panel(true)

	enchanter.show_auto()

	for index in [0, 4, 2]:
		enchanter._ob80d8660(index)

	enchanter._o0d457cef(_o0b132279(0, 4, 1, [0, 1, 46]))
	enchanter._obe4669ce(enchanter.get_choice(0).get_item_index(Enums.Enchantment.Prismatic_3), 0)
	enchanter._obe3c0b9f({"status": Modules.AutoEnchantStatus.Ready, "match_ppm": 5556, 
		"expected_shards": 529, "expected_cleansing": 179, "enough_percent": 60})
	enchanter.handle_start()


	var slots: Array = SLOTS.duplicate(true)

	slots[0].enchantments = {0: {"level": 3}}
	StateHub.inventory.apply({"opcode": Opcodes.ContainerOpcode.Batch, "type": Modules.ContainerType.Inventory, 
		"slots": slots})
	enchanter._o9e6beacc()

	assert_eq(int(enchanter.targets[0].id), Enums.Enchantment.Prismatic_3, "the run still names Prismatic III")
	assert_eq(enchanter.get_choice(0).get_selected_id(), Enums.Enchantment.Prismatic_3, "and so does the menu")

	enchanter._oa8f0c1f2({"reason": Modules.AutoEnchantStop.Stopped, "shards_used": 9, "cleansing_used": 3, 
		"successes": 3, "enchantments": {0: {"level": 3}}})

	assert_eq(int(enchanter.targets[0].id), Enums.Enchantment.Prismatic_3, "kept for the next start")

func _o29665a60() -> void :
	open_panel(true)

	enchanter.show_auto()

	for index in [0, 1, 2]:
		enchanter._ob80d8660(index)

	enchanter._o0d457cef(_o0b132279(0, 1, 2, [0, 1, 19, 46]))
	enchanter._o63da814c(true, 1)
	enchanter._obe3c0b9f({"status": Modules.AutoEnchantStatus.Ready, "match_ppm": 5556, 
		"expected_shards": 20, "expected_cleansing": 5, "enough_percent": 60})
	enchanter.handle_start()


	var slots: Array = SLOTS.duplicate(true)

	slots[0].enchantments = {0: {"level": 1}}
	StateHub.inventory.apply({"opcode": Opcodes.ContainerOpcode.Batch, "type": Modules.ContainerType.Inventory, 
		"slots": slots})
	enchanter._o9e6beacc()

	assert_true(enchanter._o0b132279(enchanter.auto_item, enchanter.auto_shard).is_empty(), "the odds are on the way")

	for row in range(3):
		assert_true(enchanter._o9bce67bd[row].visible, "row %d stays in place" % row)

	assert_true(enchanter._od59ff176(1).button_pressed, "the second row is still ticked")
	assert_eq(enchanter._od59ff176(1).modulate.a, 1.0, "and not greyed out")
	assert_eq(enchanter.get_choice(1).modulate.a, 1.0, "nor its menu")
	assert_lt(enchanter._od59ff176(2).modulate.a, 1.0, "the third row stays greyed out")

	enchanter._oa8f0c1f2({"reason": Modules.AutoEnchantStop.Stopped, "shards_used": 3, "cleansing_used": 1, 
		"successes": 1, "enchantments": {0: {"level": 1}}})

	assert_true(enchanter._o9bce67bd[1].visible, "and after the run")

func _o30b2341b() -> void :
	open_panel(true)

	enchanter.show_notification("enchant:PRACTICE_OPEN")
	enchanter.show_auto()

	assert_false(enchanter._o1874ef5c(), "the manual tab stays")
	assert_true(enchanter._oa3d210dc.button_pressed, "and its tab stays pressed")
	assert_false(enchanter._o64c24af1.button_pressed, "the auto tab does not")
	assert_true(enchanter.notification_popup.visible, "the popup says why")
	assert_ne(tr("enchant:PRACTICE_NO_AUTO"), "enchant:PRACTICE_NO_AUTO", "in words")


	enchanter.clear()
	enchanter.show_auto()

	assert_true(enchanter._o1874ef5c(), "a real table opens Auto")


	enchanter.show_notification("enchant:PRACTICE_NO_AUTO")

	assert_false(enchanter._o1874ef5c(), "the refusal goes back to the manual tab")
	assert_true(enchanter.practice, "and the table is known for what it is")

func _o14af9a34() -> void :
	open_panel(true)

	var skin: Array = enchanter._o6275dcc9(_o0b132279(0, 4, 0, []))
	var single: Array = enchanter._o6275dcc9(_o0b132279(0, 4, 1, [13]))

	assert_eq(skin.size(), 2, "a skin gets no slot line")
	assert_eq(skin[1][0], tr("ENCHANTER_NOTHING_FITS"), "and says nothing fits")
	assert_eq(single[2][0], tr("ENCHANTER_ODDS_POOL_ONE"), "a one-entry pool is singular")

func _oe1a6c9f1() -> void :
	open_panel(true)

	assert_eq(enchanter._o8cb56742(Modules.AutoEnchantStop.Moved), tr("ENCHANTER_END_ITEM_CHANGED"))

func _of1999a85() -> void :
	open_panel(true)

	enchanter.show_auto()

	for index in [0, 1, 2]:
		enchanter._ob80d8660(index)

	enchanter._o0d457cef(_o0b132279(0, 1, 1, [0, 1]))
	enchanter._obe3c0b9f({"status": Modules.AutoEnchantStatus.NeedsConfirm, "match_ppm": 500000, 
		"expected_shards": 14, "expected_cleansing": 1, "enough_percent": 80})
	enchanter.handle_start()

	assert_ne(enchanter.last_request.opcode, Opcodes.Enchant.AutoStart, "NEEDS_CONFIRM asks, plain in the bag or not")
	assert_false(enchanter.running, "nothing started yet")

func _o297fa38f() -> void :
	open_panel(true)

	enchanter.show_auto()

	for index in [3, 1, 2]:
		enchanter._ob80d8660(index)

	enchanter._o0d457cef(_o0b132279(3, 1, 1, [0, 1]))
	enchanter._obe3c0b9f({"status": Modules.AutoEnchantStatus.Ready, "match_ppm": 500000, 
		"expected_shards": 14, "expected_cleansing": 1, "enough_percent": 80})
	enchanter.handle_start()

	assert_eq(enchanter.last_request.opcode, Opcodes.Enchant.AutoStart, "READY starts, enchanted in the bag or not")
	assert_false(enchanter.last_request.payload.confirmWipe_bool, "with no wipe agreed")


func _o3ae69e4a() -> void :
	enchanter.show_auto()

	for index in [0, 1, 2]:
		enchanter._ob80d8660(index)

	enchanter._o0d457cef(_o0b132279(0, 1, 1, [0, 1]))
	enchanter._obe3c0b9f({"status": Modules.AutoEnchantStatus.Ready, "match_ppm": 500000, 
		"expected_shards": 14, "expected_cleansing": 1, "enough_percent": 80})
	enchanter.handle_start()

func _occ47f494() -> void :
	open_panel(true)
	_o3ae69e4a()

	enchanter.close()

	assert_eq(enchanter.last_request.opcode, Opcodes.Enchant.AutoStart, "no STOP is sent on close")

	for request in enchanter._o922595b7:
		assert_ne(int(request.opcode), Opcodes.Enchant.AutoStop, "nor queued")

func _oba7f0391() -> void :
	open_panel(true)
	_o3ae69e4a()

	enchanter._oecc1abbe({"shards_used": 2, "cleansing_used": 0, "successes": 1, 
		"enchantments": {1: {"level": 2}}})
	enchanter._oecc1abbe({"shards_used": 2, "cleansing_used": 1, "successes": 1, "enchantments": {}})

	assert_string_contains(enchanter.progress_lines[2].text, "Critical II", "the wiped success is still the last")

func _odaaf7c26() -> void :
	open_panel(true)
	_o3ae69e4a()

	enchanter._oecc1abbe({"shards_used": 1, "cleansing_used": 0, "successes": 1, 
		"enchantments": {1: {"level": 2}}})

	assert_string_contains(enchanter.progress_lines[1].text, "1 shard,", "one shard")
	assert_string_contains(enchanter.progress_lines[1].text, "1 success", "one success")
	assert_false(enchanter.progress_lines[1].text.contains("successes"), "not one successes")

	enchanter._oecc1abbe({"shards_used": 3, "cleansing_used": 1, "successes": 2, 
		"enchantments": {1: {"level": 2}}})

	assert_string_contains(enchanter.progress_lines[1].text, "3 shards", "many shards")
	assert_string_contains(enchanter.progress_lines[1].text, "2 successes", "many successes")
	assert_string_contains(enchanter.progress_lines[1].text, "1 Cleansing Shard ", "one Cleansing Shard")
	assert_false(enchanter.progress_lines[1].text.contains("Cleansing Shards"), "not one Cleansing Shards")

	enchanter._oecc1abbe({"shards_used": 4, "cleansing_used": 2, "successes": 2, 
		"enchantments": {1: {"level": 2}}})

	assert_string_contains(enchanter.progress_lines[1].text, "2 Cleansing Shards", "many Cleansing Shards")

func _o6ad03dc9() -> void :
	open_panel(true)

	enchanter.show_auto()

	for index in [0, 1, 2]:
		enchanter._ob80d8660(index)

	enchanter._o0d457cef(_o0b132279(0, 1, 1, [0, 1]))
	enchanter._obe3c0b9f({"status": Modules.AutoEnchantStatus.Ready, "match_ppm": 500000, 
		"expected_shards": 15, "expected_cleansing": 1, "enough_percent": 30})

	assert_eq(enchanter._of0cf7b10[1].text, "Expected 15 shards, 1 Cleansing Shard", "one Cleansing Shard")

	enchanter._obe3c0b9f({"status": Modules.AutoEnchantStatus.Ready, "match_ppm": 500000, 
		"expected_shards": 1, "expected_cleansing": 2, "enough_percent": 30})

	assert_eq(enchanter._of0cf7b10[1].text, "Expected 1 shard, 2 Cleansing Shards", "one shard")

func _o985b3cf5() -> void :
	open_panel()

	enchanter.show_notification("enchant:PRACTICE_OPEN_WIPE")

	assert_eq(enchanter.result_label.text, tr("enchant:PRACTICE_OPEN_WIPE"), "the notice is the result line")
	assert_ne(enchanter.result_label.text, "enchant:PRACTICE_OPEN_WIPE", "and is translated")
	assert_false(enchanter.notification_popup.visible, "no popup over the panel")

	enchanter.show_notification("enchant:PRACTICE_ITEM_ONLY")

	assert_true(enchanter.notification_popup.visible, "a refusal is still the popup")

	enchanter.clear()
	enchanter.refresh()

	assert_eq(enchanter.result_label.text, tr("ENCHANTER_RESULT_NONE"), "a fresh table forgets it")

func _o7e725546() -> void :
	var definition: Dictionary = Utils._o18db31c8(SWORD)

	definition["disenchantable"] = false

	open_panel()

	enchanter.handle_select(0, false)
	enchanter.handle_select(2, true, true)

	definition.erase("disenchantable")

	assert_true(enchanter.go_button.disabled, "DISMANTLE cannot be pressed")
	assert_eq(enchanter.odds_lines[1].text, tr("ENCHANTER_CANNOT_DISMANTLE"), "and says why")

func _of45138cd() -> void :
	var tinted: Image = EnchantData._oae90a554(EnchantData._oc7eed99b(FIRE_BIT | _o0c581bc5))

	assert_not_null(tinted, "the art and its mask are both found")

	var badge: Image = EnchantData._o06142e06(Enums.Enchantment.Prismatic_2, FIRE_BIT | _o0c581bc5).get_image()

	assert_eq(badge.get_data(), tinted.get_data(), "the panel draws the tinted art, not the placeholder bands")

func _o98d4d667() -> void :
	open_panel()

	Network.send_queue.clear()
	enchanter._o922595b7.clear()
	enchanter._of2f1dd07 = Time.get_ticks_msec()

	enchanter.send(Opcodes.Enchant.Select, {"index_short": 0})
	enchanter.send(Opcodes.Enchant.Select, {"index_short": 1})

	assert_eq(Network.send_queue.size(), 0, "nothing goes out inside the gap")
	assert_eq(enchanter._o922595b7.size(), 2, "both clicks wait their turn")

	enchanter._of2f1dd07 -= Enchanter._o589a5fdf
	enchanter.flush_outbox()

	assert_eq(Network.send_queue.size(), 1, "the first goes once the gap has passed")
	assert_eq(int(enchanter._o922595b7[0].payload.index_short), 1, "the second keeps its place")

func _o0cbf07ad() -> void :
	StateHub._o21be16e8()
	StateHub.inventory.apply({"opcode": Opcodes.ContainerOpcode.Batch, "type": Modules.ContainerType.Inventory, 
		"slots": SLOTS.duplicate(true)})
	StateHub._ocb1277de()

	assert_eq(StateHub.inventory.slots[0].get("key", ""), SWORD, "the welcome kept the bag")

	enchanter = load("res://scenes/gui/elements/enchanter.tscn").instantiate()

	add_child_autofree(enchanter)
	enchanter.open()
	enchanter.show_auto()
	enchanter._ob80d8660(0)

	assert_eq(enchanter.auto_item, 0, "and the enchanter takes the item")

	StateHub._ocb1277de()

	assert_true(StateHub.inventory.slots.is_empty(), "a login from the menu still starts clean")




func _odaffe03e() -> void :
	assert_eq(Enums.Effects.Explosive, Enums.Effects.Holy + 1, "Explosive first")
	assert_eq([Enums.Effects.Crush, Enums.Effects.Hex, Enums.Effects.Rooted, Enums.Effects.Twincast], 
		[Enums.Effects.Holy + 2, Enums.Effects.Holy + 3, Enums.Effects.Holy + 4, Enums.Effects.Holy + 5], "then the rest")


func _of8b8aa00() -> void :
	var saved_locale: String = TranslationServer.get_locale()
	var shown: Array = [Enums.Effects.Rooted, Enums.Effects.Crush, Enums.Effects.Hex]
	var listed: Array = []

	for group in CollectionLog._o6a9eb824:
		listed.append_array(group[1])

	for effect in shown:
		var key: String = String(Enums.Effects.keys()[effect]).to_upper()

		assert_not_null(Utils._oa1d66526(effect), key + " has an icon")
		assert_false(StatusAura._o6974fb35(effect).is_empty(), key + " has an aura")
		assert_true(effect in listed, key + " is in the Collection Log")

		for locale in LOCALES:
			Modules.ensure_locale_loaded(locale)
			TranslationServer.set_locale(locale)

			for prefix in [EffectBarElement._odac82f62, EffectBarElement._ofdc8b2c9]:
				assert_ne(tr(prefix + key), prefix + key, "%s%s reads in %s" % [prefix, key, locale])

	TranslationServer.set_locale(saved_locale)


func _o7f6477af() -> void :
	var saved_locale: String = TranslationServer.get_locale()

	for locale in LOCALES:
		Modules.ensure_locale_loaded(locale)
		TranslationServer.set_locale(locale)

		assert_ne(tr("misc:LEGACY_RING_INACTIVE"), "misc:LEGACY_RING_INACTIVE", "reads in " + locale)

	TranslationServer.set_locale(saved_locale)


func _o19cfe012() -> void :
	var lantern: int = Enums.Enchantment.Lantern
	var helmet: String = _o26548bdb("helmet")

	assert_ne(helmet, "", "the data has a helmet")
	assert_eq(EnchantData._o48f2247e({lantern: {"level": 1}}, lantern, helmet), 1.0, "level 1 adds one")
	assert_eq(EnchantData._o48f2247e({str(lantern): 5}, lantern, helmet), 3.0, "level 5 adds three")
	assert_eq(EnchantData._o48f2247e({lantern: {"level": 9}}, lantern, helmet), 3.0, "never past the cap")
	assert_eq(EnchantData._o48f2247e({}, lantern, helmet), 0.0, "nothing held")
	assert_eq(EnchantData._o48f2247e({lantern: {"level": 5}}, lantern, SWORD), 0.0, "inert off a helmet")




func _o26548bdb(category: String) -> String:
	for key in Utils.item_definitions:
		if EnchantData.get_category(key) == category:
			return key

	return ""




func _o027b2776() -> Array[int]:
	var ids: Array[int] = []

	for id in range(Enums.Enchantment.MeleeWard, Enums.Enchantment.Reverence + 1):
		ids.append(id)

	return ids




func _obb139efd(template: String) -> Array[String]:
	var names: Array[String] = []

	for found in RegEx.create_from_string("\\{\\{(\\w+)\\}\\}").search_all(template):
		names.append(found.get_string(1))

	names.sort()

	return names



func _o2bf2524d() -> void :
	assert_eq(_o027b2776().size(), 19, "nineteen new ids")

	for id in _o027b2776():
		var key: String = EnchantData._o85a26e9e(id)
		var name_key: String = "ENCHANT_NAME_" + key.to_upper()
		var category: String = str(EnchantData._o53578b07(id)[0])
		var line: String = EnchantData.get_line(id, 3, category)

		assert_false(key.is_empty(), "id %d is in the data" % id)
		assert_ne(tr(name_key), name_key, key + " has a translated name")
		assert_eq(EnchantData.get_display_name(id), tr(name_key), key + " is named by the translations")
		assert_string_contains(line, EnchantData.get_label(id, 3) + ": ", key + " names its level and what it does")
		assert_false(line.contains("{{"), key + " fills every placeholder")
		assert_false(line.contains(tr("ENCHANT_INERT")), key + " works on " + category)
		assert_string_contains(EnchantData._o2ef65e3a(id), "/", key + " lists every level in the codex")
		assert_not_null(EnchantData._o06142e06(id, 3), key + " has a badge")
		assert_not_null(EnchantData.get_icon(id, 3), key + " has a codex icon")


func _oea56e365() -> void :
	var thorns: Dictionary = EnchantData._o466d381d(Enums.Enchantment.Thorns, 5)
	var renewal: Dictionary = EnchantData._o466d381d(Enums.Enchantment.Renewal, 1)
	var thorns_line: String = EnchantData.get_line(Enums.Enchantment.Thorns, 5, "shield")
	var renewal_line: String = EnchantData.get_line(Enums.Enchantment.Renewal, 1, "ring")
	var figures: Array = [thorns.chance, thorns.amount, thorns.chanceCap, thorns.cap, thorns.playerCap]

	assert_eq(EnchantData.get_display_name(Enums.Enchantment.Warding), "Magic Ward", "Warding is called Magic Ward")
	assert_eq(figures, ["10", "20", "40", "75", "25"], "Thorns at level 5, with its chance, returned and player caps")

	for figure in figures:
		assert_string_contains(thorns_line, figure + "%", "the Thorns line names " + figure + "%")

	assert_eq(renewal.staminaCeiling, "50", "Renewal works under half stamina")
	assert_string_contains(renewal_line, "50%", "and says so")
	assert_string_contains(renewal_line, "5%", "with its level 1 amount")
	assert_string_contains(EnchantData._o2ef65e3a(Enums.Enchantment.Longshot), "1/1/1/2/2", 
		"Longshot gives a tile from level 1")
	assert_eq(EnchantData._od05d54c2(Enums.Enchantment.Longshot, 1), "+1 range", "with no unit to plural")
	assert_false(EnchantData._od05d54c2(Enums.Enchantment.Unseen, 1).contains("tile"), "nor has Unseen")
	assert_eq(EnchantData._od05d54c2(Enums.Enchantment.FishingRange, 2), "+1 casting range", "nor Long Cast")
	assert_eq(EnchantData._o466d381d(Enums.Enchantment.ManaBloom, 1).experience, "50", 
		"Mana Bloom names its Alchemy experience")

	var armour: Array = [Enums.Enchantment.Evasion, Enums.Enchantment.Fortitude, Enums.Enchantment.Steadfast, 
		Enums.Enchantment.Thorns, Enums.Enchantment.Warding, Enums.Enchantment.MeleeWard, Enums.Enchantment.RangedWard]

	for id in armour:
		for category in ["helmet", "chestplate", "legplates", "boots"]:
			assert_true(EnchantData._o53578b07(id).has(category), EnchantData._o85a26e9e(id) + " fits " + category)


func _od5a70199() -> void :
	var listed: Dictionary = {}

	for category in EnchantData._o1fa4d813():
		var ids: Array[int] = EnchantData._od2ad77c3(category)

		assert_eq(ids.size(), int(_ob7581ef1[category]), "%s rolls %d" % [category, _ob7581ef1[category]])

		for id in ids:
			listed[id] = true

	assert_eq(EnchantData.get_ids().size(), Enums.Enchantment.size(), "the data holds every pinned id")

	for id in EnchantData.get_ids():

		assert_eq(listed.has(id), not EnchantData.is_retired(id), EnchantData._o85a26e9e(id) + " is listed when it rolls")


func _o1a2e3049() -> void :
	var cape: String = _o26548bdb("cape")

	assert_ne(cape, "", "the data has a cape")
	assert_false(EnchantData._o9b6165be(cape), "a cape takes nothing")
	assert_true(EnchantData._o9b6165be(SWORD), "a sword does")
	assert_false(EnchantData._o9b6165be("shardt3"), "nor does anything not worn")
	assert_string_contains(EnchantData.get_line(Enums.Enchantment.Warding, 3, "cape"), tr("ENCHANT_INERT"), 
		"a copy held on a cape does nothing")




func _o5aac7f7d() -> void :
	var slots: Array = SLOTS.duplicate(true)

	slots.append({"index": 5, "key": "royalcape", "count": 1, "locked": false, "enchantments": {}})

	open_panel(true)
	StateHub.inventory.apply({"opcode": Opcodes.ContainerOpcode.Batch, "type": Modules.ContainerType.Inventory, 
		"slots": slots})

	assert_eq(EnchantData.get_category("royalcape"), "cape", "the Royal Cape is a cape")

	enchanter._ob80d8660(5)

	assert_eq(int(enchanter.last_request.opcode), Opcodes.Enchant.Select, "the manual tab asks the server for it")

	enchanter.handle_select(5, false)
	enchanter.handle_select(1, true)

	assert_eq(int(enchanter.last_request.opcode), Opcodes.Enchant.Odds, "an enchanting shard asks for the odds")
	assert_eq(enchanter.odds_lines[0].text, tr("ENCHANTER_NOTHING_FITS"), "and the line says nothing fits")
	assert_true(enchanter.go_button.disabled, "ENCHANT cannot be pressed")

	enchanter.handle_select(2, true, true)

	assert_eq(enchanter.go_button.text, tr("ENCHANTER_BUTTON_DISMANTLE"), "a Cleansing Shard dismantles a plain cape")
	assert_false(enchanter.go_button.disabled, "which can be pressed")

	StateHub.inventory.slots[5].enchantments = {Enums.Enchantment.Warding: {"level": 2}}
	enchanter.refresh()

	assert_eq(enchanter.go_button.text, tr("ENCHANTER_BUTTON_CLEANSE"), "and wipes one holding an old enchantment")
	assert_false(enchanter.go_button.disabled, "which can be pressed too")

	enchanter.show_auto()
	enchanter._ob80d8660(5)

	assert_eq(enchanter.auto_item, -1, "the auto tab takes no cape")

	enchanter._ob80d8660(0)

	assert_eq(enchanter.auto_item, 0, "but takes the sword")



func _o3f7d438f() -> void :
	var saved_locale: String = TranslationServer.get_locale()
	var english: Dictionary = {}

	for locale in LOCALES:
		Modules.ensure_locale_loaded(locale)
		TranslationServer.set_locale(locale)

		assert_ne(tr("ENCHANT_LEGACY_RING"), "ENCHANT_LEGACY_RING", "the legacy ring note reads in " + locale)

		for id in EnchantData.get_ids():
			var key: String = EnchantData._o85a26e9e(id).to_upper()
			var prismatic: bool = EnchantData._od7313965(id)
			var name_key: String = "ENCHANT_NAME_PRISMATIC" if prismatic else "ENCHANT_NAME_" + key

			assert_ne(tr(name_key), name_key, "%s reads in %s" % [name_key, locale])


			if EnchantData.is_retired(id):
				continue

			var template_key: String = EnchantData._o1e890301 if prismatic else "ENCHANT_DESC_" + key
			var template: String = tr(template_key)
			var values: Dictionary = {"elements": "-"} if prismatic else EnchantData._o466d381d(id, 0)


			if not english.has(template_key):
				english[template_key] = _obb139efd(template)

			assert_ne(template, template_key, "%s reads in %s" % [template_key, locale])
			assert_false(template.format(values, EnchantData._o628068d3).contains("{{"), 
				"%s fills every placeholder in %s" % [template_key, locale])
			assert_eq(_obb139efd(template), english[template_key], 
				"%s keeps every figure in %s" % [template_key, locale])

	TranslationServer.set_locale(saved_locale)



func _oe8ad2dca() -> void :
	var gui: GUI = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

	_o57cdab87(gui)

	var page: ProfileEquipment = gui.profile.equipment_page
	var categories: Dictionary = EnchantData._o1ac8700f.merged(EnchantData._o55ca0e12)
	var slots: Array[Dictionary] = []

	categories[Enums.Equipment.Weapon] = "melee"

	for type in categories:
		var category: String = categories[type]
		var pool: Array[int] = EnchantData.get_ids().filter( func(id: int) -> bool:
			return not EnchantData.is_retired(id) and EnchantData._o53578b07(id).has(category))


		if pool.is_empty():
			continue

		var element: Button = page._o43037bd4(type)

		assert_not_null(element.get_node_or_null("Enchantments"), category + " has a badge row")

		slots.append({
			"type": type, "key": "", "count": 1, "durability": -1, "enchantments": {str(pool[0]): {"level": 3}}, 
			"path_type": Utils._o143660f5(type), "transparent": false, "show_hair": false, "override_base": false, 
			"foreground": false, "background": false, "attack_stats": Utils._o59605080(), 
			"defense_stats": Utils._o59605080(), "bonuses": Utils._o1851f924()
		})

	page.update(slots, {})

	for slot in slots:
		var badges: Node = page._o43037bd4(slot.type).get_node("Enchantments")

		assert_eq(badges.get_child_count(), 1, EnchantData._o1ac8700f.get(slot.type, "tool or weapon") + 
			" shows its badge")

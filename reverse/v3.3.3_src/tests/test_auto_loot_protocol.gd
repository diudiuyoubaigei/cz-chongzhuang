extends GutTest











const _o7f8ea88e: int = 149


const PIN_BASELINE: int = 70000


const MOB_KEY: String = "goblin"


const NAMED_TAG: String = "#equipment_helmets"


const ICON_TAG: String = "#herbs"


const ICON_ITEM: String = "mugwortsprig"


const _ob6a4eee9: String = "#unnamed_test_tag"


const _o42e61344: int = 557



const MAX_VALUES: int = 16
const MIN_ODDS: int = 2
const MAX_ODDS: int = 1000000


const _of9ff9635: int = 150


const _oada82e78: float = 0.4







func before_all() -> void :
	Resources.get_item_icon(NAMED_TAG)
	Resources.get_item_icon(ICON_ITEM)


func _o8d502f94() -> void :
	StateHub.auto_loot.clear()




func _o0fc53e17(outgoing: OutgoingPacket) -> IncomingPacket:
	return IncomingPacket.new(outgoing.buffer)




func decode(outgoing: OutgoingPacket) -> Dictionary:
	return SettingsHandler.read(_o0fc53e17(outgoing))






func _o84f74f93(outgoing: OutgoingPacket) -> void :
	outgoing.write_unsigned_byte(1)
	outgoing.write_boolean(false)
	outgoing.write_unsigned_byte(3)
	outgoing.write_unsigned_byte(8)
	outgoing.write_boolean(true)
	outgoing.write_unsigned_byte(3)

	outgoing.write_unsigned_byte(0)
	outgoing.write_unsigned_byte(0)
	outgoing.write_unsigned_byte(4)

	outgoing.write_unsigned_byte(0)
	outgoing.write_unsigned_byte(2)
	outgoing.write_string("crownmademperor")
	outgoing.write_string("etherealcrossbow")

	outgoing.write_unsigned_byte(1)
	outgoing.write_unsigned_byte(2)
	outgoing.write_string("#boss_drops")
	outgoing.write_string(NAMED_TAG)

	outgoing.write_unsigned_byte(2)
	outgoing.write_unsigned_byte(3)
	outgoing.write_unsigned_byte(4)
	outgoing.write_unsigned_byte(10)
	outgoing.write_unsigned_byte(12)

	outgoing.write_unsigned_byte(3)
	outgoing.write_unsigned_byte(1)
	outgoing.write_unsigned_byte(2)

	outgoing.write_unsigned_byte(1)
	outgoing.write_unsigned_byte(1)
	outgoing.write_unsigned_byte(4)

	outgoing.write_unsigned_byte(4)
	outgoing.write_long(5000)
	outgoing.write_long(-1)

	outgoing.write_unsigned_byte(5)
	outgoing.write_int(500)

	outgoing.write_unsigned_byte(6)
	outgoing.write_unsigned_byte(2)
	outgoing.write_unsigned_byte(0)
	outgoing.write_unsigned_byte(3)

	outgoing.write_unsigned_byte(7)
	outgoing.write_unsigned_byte(1)
	outgoing.write_string("skeletonking")

	outgoing.write_unsigned_byte(0)
	outgoing.write_unsigned_byte(2)
	outgoing.write_unsigned_byte(5)

	outgoing.write_unsigned_byte(8)
	outgoing.write_unsigned_byte(1)
	outgoing.write_unsigned_byte(1)

	outgoing.write_unsigned_byte(9)
	outgoing.write_unsigned_byte(2)
	outgoing.write_unsigned_byte(0)
	outgoing.write_unsigned_byte(4)

	outgoing.write_unsigned_byte(1)
	outgoing.write_unsigned_byte(1)
	outgoing.write_string("#pets")

	outgoing.write_unsigned_byte(4)
	outgoing.write_long(-1)
	outgoing.write_long(99)

	outgoing.write_unsigned_byte(0)
	outgoing.write_unsigned_byte(0)


func _o51507e08() -> Array:
	return [
		{
			"action": Enums.AutoLootAction.Loot, 
			"status": Enums.AutoLootRuleStatus.Active, 
			"conditions": [
				{"kind": Enums.AutoLootConditionKind.Item, "choices": ["crownmademperor", "etherealcrossbow"]}, 
				{"kind": Enums.AutoLootConditionKind.Tag, "choices": ["#boss_drops", NAMED_TAG]}, 
				{
					"kind": Enums.AutoLootConditionKind.Rarity, 
					"choices": [Enums.ItemRarity.Rare, Enums.ItemRarity.Mythical, Enums.ItemRarity.Divine]
				}, 
				{"kind": Enums.AutoLootConditionKind.Skill, "choices": [Enums.Skills.Archery]}
			]
		}, 
		{
			"action": Enums.AutoLootAction.Skip, 
			"status": Enums.AutoLootRuleStatus.NeedsTier, 
			"conditions": [
				{"kind": Enums.AutoLootConditionKind.Value, "min": 5000, "max": AutoLootState._o4e01cb61}, 
				{"kind": Enums.AutoLootConditionKind.Odds, "one_in": 500}, 
				{"kind": Enums.AutoLootConditionKind.Killed, "choices": [Enums.AutoLootKill.Boss, Enums.AutoLootKill.Regular]}, 
				{"kind": Enums.AutoLootConditionKind.Mob, "choices": ["skeletonking"]}
			]
		}, 
		{
			"action": Enums.AutoLootAction.Loot, 
			"status": Enums.AutoLootRuleStatus.Broken, 
			"conditions": [
				{"kind": Enums.AutoLootConditionKind.Roll, "choices": [Enums.AutoLootRoll.Table]}, 
				{"kind": Enums.AutoLootConditionKind.Flag, "choices": [Enums.AutoLootFlag.New, Enums.AutoLootFlag.Announced]}, 
				{"kind": Enums.AutoLootConditionKind.Tag, "choices": ["#pets"]}, 
				{"kind": Enums.AutoLootConditionKind.Value, "min": AutoLootState._o4e01cb61, "max": 99}, 
				{"kind": Enums.AutoLootConditionKind.Item, "choices": []}
			]
		}
	]



func _o73df503a() -> OutgoingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Settings, Opcodes.Settings.Batch)

	outgoing.write_unsigned_byte(_o7f8ea88e)
	outgoing.write_unsigned_byte(1)

	outgoing.write_unsigned_byte(0)
	outgoing.write_boolean(true)
	outgoing.write_unsigned_byte(8)
	outgoing.write_unsigned_byte(8)
	outgoing.write_boolean(false)
	outgoing.write_unsigned_byte(0)

	outgoing.write_unsigned_byte(1)
	outgoing.write_unsigned_byte(2)
	outgoing.write_int(PIN_BASELINE)

	return outgoing



func _o8bb96d46() -> OutgoingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Settings, Opcodes.Settings.Batch)

	outgoing.write_unsigned_byte(128)
	outgoing.write_unsigned_byte(2)

	_o84f74f93(outgoing)

	outgoing.write_unsigned_byte(2)
	outgoing.write_unsigned_byte(1)
	outgoing.write_int(100)
	outgoing.write_unsigned_byte(6)
	outgoing.write_int(PIN_BASELINE)

	return outgoing


func _o004465e6() -> OutgoingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Settings, Opcodes.Settings.AutoLootRules)

	_o84f74f93(outgoing)

	return outgoing


func _o8de2523a() -> OutgoingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Settings, Opcodes.Settings.AutoLootResult)

	outgoing.write_string(MOB_KEY)
	outgoing.write_unsigned_byte(4)

	outgoing.write_string("bones")
	outgoing.write_int(1)
	outgoing.write_unsigned_byte(0)
	outgoing.write_byte(-1)

	outgoing.write_string("questscroll")
	outgoing.write_int(1)
	outgoing.write_unsigned_byte(1)
	outgoing.write_byte(-1)

	outgoing.write_string("coppersword")
	outgoing.write_int(1)
	outgoing.write_unsigned_byte(2)
	outgoing.write_byte(1)

	outgoing.write_string("gold")
	outgoing.write_int(250000)
	outgoing.write_unsigned_byte(4)
	outgoing.write_byte(0)

	return outgoing


func _o90f6b9c5() -> OutgoingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Settings, Opcodes.Settings.AutoLootPreview)

	outgoing.write_int(237)
	outgoing.write_unsigned_byte(3)
	outgoing.write_string("crownmademperor")
	outgoing.write_string("etherealcrossbow")
	outgoing.write_string("roninhat")

	return outgoing




func _ofeb13a7c() -> OutgoingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Settings, Opcodes.Settings.AutoLootCatalogue)

	outgoing.write_short(3)

	outgoing.write_string("#boss_drops")
	outgoing.write_short(309)
	outgoing.write_short(-1)

	outgoing.write_string(NAMED_TAG)
	outgoing.write_short(58)
	outgoing.write_short(-1)

	outgoing.write_string(ICON_TAG)
	outgoing.write_short(15)
	outgoing.write_string(ICON_ITEM)

	outgoing.write_int(_o42e61344)
	outgoing.write_byte(MAX_VALUES)
	outgoing.write_int(MIN_ODDS)
	outgoing.write_int(MAX_ODDS)

	return outgoing


func _ob7e5d64e() -> Array:
	return [
		{"key": "#boss_drops", "count": 309, "icon": ""}, 
		{"key": NAMED_TAG, "count": 58, "icon": ""}, 
		{"key": ICON_TAG, "count": 15, "icon": ICON_ITEM}
	]






func _o7316b59e(default_action: int, quest_protection: bool, rules: Array) -> Dictionary:
	return {"default_action": default_action, "quest_protection": quest_protection, "rules": rules}





func _o25d6b9e8(mob: String, drops: Array) -> Dictionary:
	return {"opcode": Opcodes.Settings.AutoLootResult, "mob": mob, "drops": drops}







func _o6c840320(key: String, count: int, outcome: int, rule_index: int = AutoLootState._o2792ef48) -> Dictionary:
	return {"key": key, "count": count, "outcome": outcome, "rule_index": rule_index}




func _o096da3b5() -> void :
	var packet: IncomingPacket = _o0fc53e17(_o73df503a())
	var info: Dictionary = SettingsHandler.read(packet)

	assert_eq(info.get("opcode"), Opcodes.Settings.Batch, "the opcode leads the packet")
	assert_true(info.get("task_notifications"), "bit 0 of the first byte")
	assert_false(info.get("guild_invites"), "bit 1 of the first byte")
	assert_true(info.get("party_invites"), "bit 2 of the first byte")
	assert_false(info.get("server_messages"), "bit 3 of the first byte")
	assert_true(info.get("auto_retaliate"), "bit 4 of the first byte")
	assert_false(info.get("beginner_achievements"), "bit 6 of the first byte")
	assert_true(info.get("auto_loot"), "bit 7 of the first byte, read through a signed byte")
	assert_true(info.get("objective_tracker"), "bit 0 of the second byte")
	assert_false(info.get("friend_requests"), "bit 1 of the second byte")

	assert_eq(info.get("auto_loot_rules"), {
		"default_action": Enums.AutoLootAction.Loot, 
		"quest_protection": true, 
		"cap": 8, 
		"limit": 8, 
		"carried_over": false, 
		"rules": []
	}, "a new member has no rules, a loot default and quest protection on")

	var pins: Array = [{"type": Enums.Skills.Archery, "experience": PIN_BASELINE}]

	assert_eq(info.get("skill_tracker_pins"), pins, "the pin closes the batch")
	assert_eq(packet.remaining(), 0, "the batch should be read to its last byte")


func _o2c24c023() -> void :
	var packet: IncomingPacket = _o0fc53e17(_o8bb96d46())
	var info: Dictionary = SettingsHandler.read(packet)
	var block: Dictionary = info.get("auto_loot_rules", {})

	assert_true(info.get("auto_loot"), "auto-loot is the one toggle on")
	assert_true(info.get("friend_requests"), "friend requests ride the second byte")

	assert_eq(block.get("default_action"), Enums.AutoLootAction.Skip, "the default action leads the block")
	assert_false(block.get("quest_protection"), "quest protection follows the default")
	assert_eq(block.get("cap"), 3, "the cap follows quest protection")
	assert_eq(block.get("limit"), 8, "the limit follows the cap")
	assert_true(block.get("carried_over"), "the carried-over mark follows the limit")
	assert_eq(block.get("rules"), _o51507e08(), "every rule should decode, open bounds and the emptied list included")

	assert_eq(info.get("skill_tracker_pins"), [
		{"type": Enums.Skills.Accuracy, "experience": 100}, 
		{"type": Enums.Skills.Strength, "experience": PIN_BASELINE}
	], "the pins should follow the rules block")
	assert_eq(packet.remaining(), 0, "the batch should be read to its last byte")


func _o3d4059ef() -> void :
	var packet: IncomingPacket = _o0fc53e17(_o004465e6())
	var info: Dictionary = SettingsHandler.read(packet)
	var batch: Dictionary = decode(_o8bb96d46())

	assert_eq(info.get("opcode"), Opcodes.Settings.AutoLootRules, "the echo keeps its opcode")
	assert_eq(info.get("auto_loot_rules"), batch.get("auto_loot_rules"), "the echo and the batch share one block")
	assert_eq(packet.remaining(), 0, "the echo should be read to its last byte")


func _o5f60055d() -> void :
	var packet: IncomingPacket = _o0fc53e17(_o8de2523a())
	var info: Dictionary = SettingsHandler.read(packet)

	assert_eq(info.get("mob"), MOB_KEY, "the mob leads the report")
	assert_eq(info.get("drops"), [
		_o6c840320("bones", 1, Enums.AutoLootOutcome.Looted), 
		_o6c840320("questscroll", 1, Enums.AutoLootOutcome.QuestProtected), 
		_o6c840320("coppersword", 1, Enums.AutoLootOutcome.SkippedByRule, 1), 
		_o6c840320("gold", 250000, Enums.AutoLootOutcome.NoSpace, 0)
	], "every drop should decode with its count, outcome and rule")
	assert_eq(packet.remaining(), 0, "the report should be read to its last byte")


func _ob91be807() -> void :
	var packet: IncomingPacket = _o0fc53e17(_o90f6b9c5())
	var info: Dictionary = SettingsHandler.read(packet)

	assert_eq(info.get("total"), 237, "the total leads the answer")
	assert_eq(info.get("item_keys"), ["crownmademperor", "etherealcrossbow", "roninhat"], "the keys follow the total")
	assert_eq(packet.remaining(), 0, "the answer should be read to its last byte")



func _o5af94a5a() -> void :
	var packet: IncomingPacket = _o0fc53e17(_ofeb13a7c())
	var info: Dictionary = SettingsHandler.read(packet)

	assert_eq(info.get("tags"), _ob7e5d64e(), "every tag should decode with its count and icon, in key order")
	assert_eq(info.get("droppable_total"), _o42e61344, "the droppable total follows the tags")
	assert_eq(info.get("max_values"), MAX_VALUES, "the value limit follows the total")
	assert_eq(info.get("min_odds"), MIN_ODDS, "the odds floor follows the value limit")
	assert_eq(info.get("max_odds"), MAX_ODDS, "the odds ceiling closes the catalogue")
	assert_eq(packet.remaining(), 0, "the catalogue should be read to its last byte")


func _o013f4fa5() -> void :
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Settings, Opcodes.Settings.AutoLoot)

	outgoing.write_boolean(true)

	var packet: IncomingPacket = _o0fc53e17(outgoing)

	assert_eq(SettingsHandler.read(packet), {"opcode": Opcodes.Settings.AutoLoot, "state": true}, "a toggle is its state alone")
	assert_eq(packet.remaining(), 0, "the toggle should be read to its last byte")


func _o195cab6e() -> void :
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Settings)

	outgoing.write_long(-1)
	outgoing.write_long(-5000)
	outgoing.write_long(9223372036854775807)

	var packet: IncomingPacket = _o0fc53e17(outgoing)

	assert_eq(packet.read_long(), -1, "every bit set is -1")
	assert_eq(packet.read_long(), -5000, "a negative amount keeps its value")
	assert_eq(packet.read_long(), 9223372036854775807, "the largest long stays positive")


func _oe4abcbfb() -> void :
	assert_eq(Opcodes.Settings.AutoLootPickup, 15, "AutoLootPickup keeps its retired ordinal")
	assert_eq(Opcodes.Settings.AutoLootRules, 16, "AutoLootRules must remain 16")
	assert_eq(Opcodes.Settings.AutoLootResult, 17, "AutoLootResult must remain 17")
	assert_eq(Opcodes.Settings.AutoLootPreview, 18, "AutoLootPreview must remain 18")
	assert_eq(Opcodes.Settings.AutoLootCatalogue, 19, "AutoLootCatalogue must remain 19")

	assert_eq(Enums.AutoLootConditionKind.keys(), [
		"Item", "Tag", "Rarity", "Skill", "Value", "Odds", "Killed", "Mob", "Roll", "Flag"
	], "the kinds must stay in the order of Modules.AutoLootConditionKind")
	assert_eq(Enums.AutoLootAction.Skip, 1, "AutoLootAction.Skip must remain 1")
	assert_eq(Enums.AutoLootKill.Regular, 3, "AutoLootKill.Regular must remain 3")
	assert_eq(Enums.AutoLootRoll.Event, 2, "AutoLootRoll.Event must remain 2")
	assert_eq(Enums.AutoLootFlag.Announced, 4, "AutoLootFlag.Announced must remain 4")
	assert_eq(Enums.AutoLootRuleStatus.Broken, 2, "AutoLootRuleStatus.Broken must remain 2")
	assert_eq(Enums.AutoLootOutcome.Elsewhere, 9, "AutoLootOutcome.Elsewhere must remain 9")





func _o97180b98() -> void :
	var rules: Array = [
		{
			"action": Enums.AutoLootAction.Loot, 
			"status": Enums.AutoLootRuleStatus.NeedsTier, 
			"conditions": [
				{"kind": Enums.AutoLootConditionKind.Item, "choices": ["ab"]}, 
				{"kind": Enums.AutoLootConditionKind.Tag, "choices": ["#p"]}, 
				{"kind": Enums.AutoLootConditionKind.Rarity, "choices": [Enums.ItemRarity.Rare, Enums.ItemRarity.Divine]}, 
				{"kind": Enums.AutoLootConditionKind.Skill, "choices": [Enums.Skills.Archery]}, 
				{"kind": Enums.AutoLootConditionKind.Value, "min": 5000, "max": AutoLootState._o4e01cb61}, 
				{"kind": Enums.AutoLootConditionKind.Odds, "one_in": 500}
			]
		}, 
		{
			"action": Enums.AutoLootAction.Skip, 
			"status": Enums.AutoLootRuleStatus.Broken, 
			"conditions": [
				{"kind": Enums.AutoLootConditionKind.Killed, "choices": [Enums.AutoLootKill.Boss, Enums.AutoLootKill.Regular]}, 
				{"kind": Enums.AutoLootConditionKind.Mob, "choices": ["x"]}, 
				{"kind": Enums.AutoLootConditionKind.Roll, "choices": [Enums.AutoLootRoll.Table]}, 
				{"kind": Enums.AutoLootConditionKind.Flag, "choices": [Enums.AutoLootFlag.New, Enums.AutoLootFlag.Announced]}
			]
		}
	]

	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Settings, Opcodes.Settings.AutoLootRules)

	outgoing.write_data(AutoLootState._o5883bccf(_o7316b59e(Enums.AutoLootAction.Skip, true, rules)))


	assert_eq(Array(outgoing.buffer.slice(2)), [
		1, 1, 0, 0, 0, 2, 
		0, 0, 6, 
		0, 1, 0, 2, 97, 98, 
		1, 1, 0, 2, 35, 112, 
		2, 2, 4, 12, 
		3, 1, 2, 
		4, 0, 0, 0, 0, 0, 0, 19, 136, 255, 255, 255, 255, 255, 255, 255, 255, 
		5, 0, 0, 1, 244, 
		1, 0, 4, 
		6, 2, 0, 3, 
		7, 1, 0, 1, 120, 
		8, 1, 1, 
		9, 2, 0, 4
	], "the payload should be byte for byte what AutoLootRules.read takes")


func _o8dd580f6() -> void :
	var rule: Dictionary = {
		"action": Enums.AutoLootAction.Loot, 
		"status": Enums.AutoLootRuleStatus.Broken, 
		"conditions": [
			{"kind": Enums.AutoLootConditionKind.Value, "max": 99}, 
			{"kind": Enums.AutoLootConditionKind.Tag, "choices": ["#pets", "#toys"]}
		]
	}

	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Settings, Opcodes.Settings.AutoLootPreview)

	outgoing.write_data(AutoLootState._o690b7f0c(rule))


	assert_eq(Array(outgoing.buffer.slice(2)), [
		0, 0, 2, 
		4, 255, 255, 255, 255, 255, 255, 255, 255, 0, 0, 0, 0, 0, 0, 0, 99, 
		1, 2, 
		0, 5, 35, 112, 101, 116, 115, 
		0, 5, 35, 116, 111, 121, 115
	], "the payload should be byte for byte what AutoLootRules.readRule takes")


func _o52859a64() -> void :
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Settings, Opcodes.Settings.AutoLootRules)

	outgoing.write_data(AutoLootState._o5883bccf(_o7316b59e(Enums.AutoLootAction.Loot, false, _o51507e08())))

	var packet: IncomingPacket = _o0fc53e17(outgoing)
	var block: Dictionary = SettingsHandler.read(packet).get("auto_loot_rules", {})
	var expected: Array = _o51507e08()

	for rule in expected:
		rule["status"] = Enums.AutoLootRuleStatus.Active

	assert_eq(block.get("default_action"), Enums.AutoLootAction.Loot, "the default should read back")
	assert_false(block.get("quest_protection"), "quest protection should read back")
	assert_eq(block.get("cap"), 0, "the cap goes out zeroed")
	assert_eq(block.get("limit"), 0, "the limit goes out zeroed")
	assert_false(block.get("carried_over"), "the carried-over mark goes out cleared")
	assert_eq(block.get("rules"), expected, "every rule should read back, each status zeroed")
	assert_eq(packet.remaining(), 0, "the set should be read to its last byte")


func _ob393626b() -> void :
	var rule: Dictionary = {
		"action": Enums.AutoLootAction.Skip, 
		"status": Enums.AutoLootRuleStatus.Active, 
		"conditions": [{"kind": Enums.AutoLootConditionKind.Tag, "choices": ["#boss_drops", NAMED_TAG, ICON_TAG]}]
	}

	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Settings, Opcodes.Settings.AutoLootRules)

	outgoing.write_data(AutoLootState._o5883bccf(_o7316b59e(Enums.AutoLootAction.Loot, true, [rule])))

	var packet: IncomingPacket = _o0fc53e17(outgoing)
	var block: Dictionary = SettingsHandler.read(packet).get("auto_loot_rules", {})

	assert_eq(block.get("rules"), [rule], "the tag keys should read back in the order they went out")
	assert_eq(packet.remaining(), 0, "the set should be read to its last byte")



func _o0eba614b() -> void :
	var block: Dictionary = decode(_o004465e6()).get("auto_loot_rules", {})
	var payload: Dictionary = AutoLootState._o5883bccf(_o7316b59e(Enums.AutoLootAction.Loot, true, []))

	assert_eq(block.get("limit"), 8, "the limit decodes between the cap and the carried-over mark")
	assert_eq(payload.keys(), [
		"default_action_byte", 
		"quest_protection_boolean", 
		"cap_byte", 
		"limit_byte", 
		"carried_over_boolean", 
		"count_byte"
	], "the payload keeps the field order the server reads")
	assert_eq(payload.get("limit_byte"), 0, "the limit goes out zeroed")




func _obe0e82a4() -> void :
	var state: AutoLootState = AutoLootState.new()

	watch_signals(state)

	state.apply(decode(_o8bb96d46()))

	assert_true(state.enabled, "the flag should land")
	assert_eq(state.default_action, Enums.AutoLootAction.Skip, "the default should land")
	assert_false(state.quest_protection, "quest protection should land")
	assert_eq(state.cap, 3, "the cap should land")
	assert_eq(state.limit, 8, "the limit should land")
	assert_true(state.carried_over, "the carried-over mark should land")
	assert_eq(state.rules, _o51507e08(), "the rules should land as decoded")
	assert_signal_emit_count(state, "rules_changed", 1, "the rule binders wake once")
	assert_signal_emit_count(state, "changed", 1, "the batch is one change")


func _o64325e9a() -> void :
	var state: AutoLootState = AutoLootState.new()

	watch_signals(state)

	state.apply({"opcode": Opcodes.Settings.AutoLoot, "state": true})

	assert_true(state.enabled, "the flag should follow the toggle")
	assert_signal_emit_count(state, "changed", 1, "the toggle is one change")
	assert_signal_not_emitted(state, "rules_changed", "no rule moved")


func _o1f274a5c() -> void :
	var state: AutoLootState = AutoLootState.new()

	state.apply(decode(_o73df503a()))
	state.apply(decode(_o004465e6()))

	assert_eq(state.rules, _o51507e08(), "the echo should replace the empty set")
	assert_eq(state.cap, 3, "the echo carries the cap")

	watch_signals(state)

	state.apply({"opcode": Opcodes.Settings.GuildInvites, "state": true})

	assert_signal_not_emitted(state, "changed", "a toggle of another setting is none of this state")



func _o18af4e03() -> void :
	var state: AutoLootState = AutoLootState.new()

	watch_signals(state)

	state.apply(decode(_o8de2523a()))
	state.apply(_o25d6b9e8("skeleton", [
		_o6c840320("gold", 1000, Enums.AutoLootOutcome.NoSpace, 1), 
		_o6c840320("bones", 2, Enums.AutoLootOutcome.Looted), 
		_o6c840320("bones", 3, Enums.AutoLootOutcome.SkippedByDefault)
	]))

	assert_eq(state.history, [
		{"key": "bones", "count": 3, "outcome": Enums.AutoLootOutcome.SkippedByDefault, "rule_index": -1, "mob": "skeleton"}, 
		{"key": "bones", "count": 2, "outcome": Enums.AutoLootOutcome.Looted, "rule_index": -1, "mob": "skeleton"}, 
		{"key": "gold", "count": 251000, "outcome": Enums.AutoLootOutcome.NoSpace, "rule_index": 1, "mob": "skeleton"}, 
		{"key": "coppersword", "count": 1, "outcome": Enums.AutoLootOutcome.SkippedByRule, "rule_index": 1, "mob": MOB_KEY}, 
		{"key": "questscroll", "count": 1, "outcome": Enums.AutoLootOutcome.QuestProtected, "rule_index": -1, "mob": MOB_KEY}, 
		{"key": "bones", "count": 1, "outcome": Enums.AutoLootOutcome.Looted, "rule_index": -1, "mob": MOB_KEY}
	], "every outcome is kept, left behind or not, and only a back-to-back repeat merges")
	assert_signal_emit_count(state, "history_changed", 2, "one wake per kill")


func _o8fd4b5d4() -> void :
	var state: AutoLootState = AutoLootState.new()
	var drops: Array = []

	for index in AutoLootState._oabd5979e + 5:
		drops.append(_o6c840320("item%d" % index, 1, Enums.AutoLootOutcome.Looted))

	state.apply(_o25d6b9e8(MOB_KEY, drops))

	assert_eq(state.history.size(), AutoLootState._oabd5979e, "the log stops at its limit")
	assert_eq(state.history[0].get("key"), "item%d" % (AutoLootState._oabd5979e + 4), "the last roll sits on top")
	assert_eq(state.history[-1].get("key"), "item5", "the five oldest fell off the end")


func _oea5685a8() -> void :
	var state: AutoLootState = AutoLootState.new()

	watch_signals(state)

	state.apply(decode(_ofeb13a7c()))
	state.apply(decode(_o90f6b9c5()))

	assert_eq(state.catalogue, _ob7e5d64e(), "the offered tags should land in the server order")
	assert_eq(state.droppable_total, _o42e61344, "the droppable total should land")
	assert_eq(state.max_values, MAX_VALUES, "the value limit should land")
	assert_eq(state.min_odds, MIN_ODDS, "the odds floor should land")
	assert_eq(state.max_odds, MAX_ODDS, "the odds ceiling should land")
	assert_eq(state.preview_total, 237, "the preview total should land")
	assert_eq(state._o575cc30f, ["crownmademperor", "etherealcrossbow", "roninhat"], "the preview keys should land")
	assert_signal_emit_count(state, "catalogue_changed", 1, "the catalogue wakes its binders once")
	assert_signal_emit_count(state, "preview_changed", 1, "the preview wakes its binders once")
	assert_signal_emit_count(state, "changed", 2, "one change each")


func _o30cbb25a() -> void :
	assert_true(AutoLootState._o968f7d76(Enums.AutoLootOutcome.Looted), "a looted drop was taken")
	assert_true(AutoLootState._o968f7d76(Enums.AutoLootOutcome.QuestProtected), "a protected quest drop was taken")

	for outcome in range(Enums.AutoLootOutcome.SkippedByRule, Enums.AutoLootOutcome.size()):
		assert_false(AutoLootState._o968f7d76(outcome), "outcome %d leaves the drop on the ground" % outcome)


func _o9fdc30e8() -> void :
	var state: AutoLootState = AutoLootState.new()
	var opcode: int = Opcodes.Settings.AutoLootRules

	assert_eq(state._o47c7ba4f(opcode, 1000), 0, "nothing sent yet holds nothing back")

	state._of80ff9fa[opcode] = 1000

	assert_eq(state._o47c7ba4f(opcode, 1000), AutoLootState._o49ca8405, "a send just now waits the whole interval")
	assert_eq(state._o47c7ba4f(opcode, 1150), AutoLootState._o49ca8405 - 150, "the wait counts down")
	assert_eq(state._o47c7ba4f(opcode, 1000 + AutoLootState._o49ca8405), 0, "the interval over, it may go")
	assert_eq(state._o47c7ba4f(Opcodes.Settings.AutoLootPreview, 1000), 0, "each opcode is paced on its own")
	assert_gt(AutoLootState._o49ca8405, _of9ff9635, "the pacing clears the server limit")



func _o4e5121e4() -> void :
	var state: RecordingState = RecordingState.new()
	var rule: Dictionary = _o51507e08()[0]
	var first: Dictionary = AutoLootState._o5883bccf(_o7316b59e(Enums.AutoLootAction.Skip, true, []))
	var newest: Dictionary = AutoLootState._o5883bccf(_o7316b59e(Enums.AutoLootAction.Loot, true, [rule]))

	state._o4cddbce4(_o7316b59e(Enums.AutoLootAction.Skip, true, []))
	state._o4cddbce4(_o7316b59e(Enums.AutoLootAction.Loot, false, []))
	state._o4cddbce4(_o7316b59e(Enums.AutoLootAction.Loot, true, [rule]))
	state._o6f24ea93(rule)

	assert_eq(state.sent.size(), 2, "the first edit and the preview go out at once")
	assert_eq(state.sent[0].get("payload"), first, "the first edit leads")
	assert_eq(state.sent[1].get("opcode"), Opcodes.Settings.AutoLootPreview, "the preview is not held behind the rules")
	assert_eq(state.sent[1].get("payload"), AutoLootState._o690b7f0c(rule), "the preview carries its rule")

	await wait_seconds(_oada82e78)

	assert_eq(state.sent.size(), 3, "the held edits go out as one")
	assert_eq(state.sent[2].get("opcode"), Opcodes.Settings.AutoLootRules, "the held send is a rules edit")
	assert_eq(state.sent[2].get("payload"), newest, "the newest edit is the one sent")
	assert_gte(state.sent[2].get("at") - state.sent[0].get("at"), AutoLootState._o49ca8405, "never inside the interval")


func _od9ebf4b2() -> void :
	var state: RecordingState = RecordingState.new()

	state.apply(decode(_o8bb96d46()))
	state.apply(decode(_o8de2523a()))
	state.apply(decode(_ofeb13a7c()))
	state.apply(decode(_o90f6b9c5()))

	state._o4cddbce4(_o7316b59e(Enums.AutoLootAction.Skip, true, []))
	state._o4cddbce4(_o7316b59e(Enums.AutoLootAction.Loot, true, []))

	watch_signals(state)

	state.clear()

	assert_false(state.enabled, "the flag clears")
	assert_eq(state.default_action, Enums.AutoLootAction.Loot, "the default goes back to loot")
	assert_true(state.quest_protection, "quest protection goes back on")
	assert_eq(state.cap, 0, "the cap clears")
	assert_eq(state.limit, 0, "the limit clears")
	assert_false(state.carried_over, "the carried-over mark clears")
	assert_eq(state.rules, [], "the rules clear")
	assert_eq(state.catalogue, [], "the catalogue clears")
	assert_eq(state.droppable_total, 0, "the droppable total clears")
	assert_eq(state.max_values, 0, "the value limit clears")
	assert_eq(state.min_odds, 0, "the odds floor clears")
	assert_eq(state.max_odds, 0, "the odds ceiling clears")
	assert_eq(state.history, [], "the history clears")
	assert_eq(state.preview_total, 0, "the preview total clears")
	assert_eq(state._o575cc30f, [], "the preview keys clear")
	assert_eq(state._oeee25c41, {}, "the waiting edit is dropped")

	for signal_name in ["rules_changed", "history_changed", "catalogue_changed", "preview_changed", "changed"]:
		assert_signal_emit_count(state, signal_name, 1, "%s wakes its binders once" % signal_name)

	await wait_seconds(_oada82e78)

	assert_eq(state.sent.size(), 1, "the edit dropped by the clear never goes out")


func _oaaa05247() -> void :
	StateHub._ob0743c9a(decode(_o004465e6()))
	StateHub._ob0743c9a(decode(_o8de2523a()))
	StateHub._ob0743c9a(decode(_ofeb13a7c()))
	StateHub._ob0743c9a(decode(_o90f6b9c5()))
	StateHub._ob0743c9a({"opcode": Opcodes.Settings.AutoLoot, "state": true})

	assert_eq(StateHub.auto_loot.rules, _o51507e08(), "the echo reaches the state")
	assert_eq(StateHub.auto_loot.history.size(), 4, "the kill reaches the history")
	assert_eq(StateHub.auto_loot.catalogue, _ob7e5d64e(), "the catalogue reaches the state")
	assert_eq(StateHub.auto_loot.droppable_total, _o42e61344, "the droppable total reaches the state")
	assert_eq(StateHub.auto_loot.preview_total, 237, "the preview reaches the state")
	assert_true(StateHub.auto_loot.enabled, "the toggle reaches the state")





func _oa8f9e55d() -> void :
	var name_key: String = Utils._o24c60725(NAMED_TAG)

	assert_eq(name_key, "TAG_EQUIPMENT_HELMETS", "the key drops its # and is upper-cased behind TAG_")
	assert_ne(tr(name_key), name_key, "the row should resolve to real copy")
	assert_eq(Utils._o18db31c8(NAMED_TAG).get("name"), tr(name_key), "a named tag reads as its row")
	assert_eq(Utils._o18db31c8(_ob6a4eee9).get("name"), "Any Unnamed Test Tag", "a tag with no row reads as Any X")



func _o9c48f3e9() -> void :
	var placeholder: Texture = Resources.Items.get("undefined", null)
	var own: Texture = Resources._of15086a3(NAMED_TAG, ICON_ITEM)
	var stand_in: Texture = Resources._of15086a3(ICON_TAG, ICON_ITEM)

	assert_eq(own, Resources.get_item_icon(NAMED_TAG), "a tag with a sprite shows it")
	assert_ne(own, placeholder, "the tag sprite is real art")
	assert_eq(stand_in, Resources.get_item_icon(ICON_ITEM), "a tag without a sprite shows its icon item")
	assert_ne(stand_in, placeholder, "the icon item is real art")
	assert_eq(Resources._of15086a3(_ob6a4eee9), placeholder, "a tag with neither shows the placeholder")






class RecordingState extends AutoLootState:

	var sent: Array[Dictionary] = []





	func _oac6d5992(opcode: int, payload: Dictionary) -> void :
		sent.append({"opcode": opcode, "payload": payload, "at": Time.get_ticks_msec()})

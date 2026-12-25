extends GutTest










var saved_locale: String = ""


var panel: Settings = null
var section: AutoLootSection = null
var recording: RecordingState = null






const _o7ed76618: String = "en"


const MOB_KEY: String = "goblin"


const OPEN: int = AutoLootState._o4e01cb61


const _o62604406: Array = [
	Enums.ItemRarity.Rare, 
	Enums.ItemRarity.Epic, 
	Enums.ItemRarity.Legendary, 
	Enums.ItemRarity.Mythical, 
	Enums.ItemRarity.Divine
]






func before_all() -> void :
	saved_locale = TranslationServer.get_locale()

	TranslationServer.set_locale(_o7ed76618)


func after_all() -> void :
	TranslationServer.set_locale(saved_locale)





func choices(kind: int, values: Array) -> Dictionary:
	return {"kind": kind, "choices": values}





func _od12876bd(lowest: int, highest: int) -> Dictionary:
	return {"kind": Enums.AutoLootConditionKind.Value, "min": lowest, "max": highest}






func _o1b91d36f(action: int, conditions: Array, status: int = Enums.AutoLootRuleStatus.Active) -> Dictionary:
	return {"action": action, "status": status, "conditions": conditions}







func _o7316b59e(default_action: int, cap: int, rules: Array, carried: bool = false) -> Dictionary:
	return {
		"default_action": default_action, 
		"quest_protection": true, 
		"cap": cap, 
		"limit": 8, 
		"carried_over": carried, 
		"rules": rules
	}


func _o5c44a711() -> Array:
	return [
		_o1b91d36f(Enums.AutoLootAction.Skip, [choices(Enums.AutoLootConditionKind.Tag, ["#logs"])]), 
		_o1b91d36f(Enums.AutoLootAction.Loot, [choices(Enums.AutoLootConditionKind.Rarity, _o62604406)]), 
		_o1b91d36f(Enums.AutoLootAction.Loot, [_od12876bd(5000, OPEN)], Enums.AutoLootRuleStatus.NeedsTier)
	]




func _o6f333eea(block: Dictionary) -> RecordingState:
	var state: RecordingState = RecordingState.new()

	state.apply_rules(block)

	return state


func _o78861f7f() -> String:
	return Utils._o70ed786d(MOB_KEY).name





func open_page(block: Dictionary) -> void :
	panel = (load("res://scenes/gui/elements/settings.tscn") as PackedScene).instantiate() as Settings

	add_child_autofree(panel)

	section = panel.auto_loot_section
	recording = _o6f333eea(block)

	section.bind_state(recording)


func _oa1acceeb() -> Array:
	var rules: Array = _o5c44a711()

	rules[2].status = Enums.AutoLootRuleStatus.Active
	rules.append(_o1b91d36f(Enums.AutoLootAction.Loot, [{"kind": Enums.AutoLootConditionKind.Odds, "one_in": 500}], Enums.AutoLootRuleStatus.NeedsTier))

	return rules




func _ob5aaedd0() -> void :
	var kind: Dictionary = Enums.AutoLootConditionKind

	assert_eq(AutoLootText._ob9b08715(choices(kind.Item, ["frozencrown"])), Utils._o18db31c8("frozencrown").name, "an item reads as its name")
	assert_eq(AutoLootText._ob9b08715(choices(kind.Mob, [MOB_KEY])), _o78861f7f(), "a mob reads as its name")
	assert_eq(AutoLootText._ob9b08715(choices(kind.Tag, ["#logs"])), "Logs", "a tag reads as its TAG_ row")
	assert_eq(AutoLootText._ob9b08715(choices(kind.Rarity, [Enums.ItemRarity.Quest])), "Quest", "an off-ladder family reads as its name")
	assert_eq(AutoLootText._ob9b08715(choices(kind.Skill, [Enums.Skills.Archery])), "Archery", "a skill reads as its name")
	assert_eq(AutoLootText._ob9b08715(choices(kind.Killed, [Enums.AutoLootKill.Boss])), "Bosses", "a kill kind reads as its name")
	assert_eq(AutoLootText._ob9b08715(choices(kind.Roll, [Enums.AutoLootRoll.Table])), "Tables", "a roll reads in its short form")
	assert_eq(AutoLootText._ob9b08715(choices(kind.Flag, [Enums.AutoLootFlag.New])), "New", "a flag reads in its short form")


func _occd43d44() -> void :
	var kind: Dictionary = Enums.AutoLootConditionKind

	assert_eq(AutoLootText._ob9b08715(choices(kind.Item, ["gold", "coal", "soul"])), "3 items")
	assert_eq(AutoLootText._ob9b08715(choices(kind.Mob, ["goblin", "rat", "frog", "hellhound"])), "4 mobs")
	assert_eq(AutoLootText._ob9b08715(choices(kind.Tag, ["#logs", "#pets"])), "2 tags")
	assert_eq(AutoLootText._ob9b08715(choices(kind.Skill, [Enums.Skills.Archery, Enums.Skills.Magic])), "2 skills")
	assert_eq(AutoLootText._ob9b08715(choices(kind.Rarity, [Enums.ItemRarity.Rare, Enums.ItemRarity.Quest])), "2 rarities")
	assert_eq(AutoLootText._ob9b08715(choices(kind.Killed, [Enums.AutoLootKill.Elite, Enums.AutoLootKill.Boss])), "2 kinds")
	assert_eq(AutoLootText._ob9b08715(choices(kind.Roll, [Enums.AutoLootRoll.Table, Enums.AutoLootRoll.Event])), "2 sources")
	assert_eq(AutoLootText._ob9b08715(choices(kind.Flag, [Enums.AutoLootFlag.New, Enums.AutoLootFlag.Quest, Enums.AutoLootFlag.Noted])), "3 flags")



func _odf710f9b() -> void :
	var rarity: int = Enums.AutoLootConditionKind.Rarity
	var ladder: Array = AutoLootText.LADDER

	assert_eq(AutoLootText._ob9b08715(choices(rarity, _o62604406)), "Rare+", "Rare to Divine")
	assert_eq(AutoLootText._ob9b08715(choices(rarity, ladder.slice(1))), "Uncommon+", "Uncommon to Divine")
	assert_eq(AutoLootText._ob9b08715(choices(rarity, ladder)), "Common+", "the whole ladder")
	assert_eq(AutoLootText._ob9b08715(choices(rarity, [Enums.ItemRarity.Mythical, Enums.ItemRarity.Divine])), "Mythical+", "the top two")
	assert_eq(AutoLootText._ob9b08715(choices(rarity, [Enums.ItemRarity.Divine, Enums.ItemRarity.Epic, Enums.ItemRarity.Mythical, Enums.ItemRarity.Legendary])), "Epic+", "the order stored does not matter")
	assert_eq(AutoLootText._ob9b08715(choices(rarity, [Enums.ItemRarity.Divine])), "Divine", "Divine alone is its name")
	assert_eq(AutoLootText._ob9b08715(choices(rarity, [Enums.ItemRarity.Rare, Enums.ItemRarity.Epic])), "2 rarities", "a run short of Divine is counted")
	assert_eq(AutoLootText._ob9b08715(choices(rarity, _o62604406 + [Enums.ItemRarity.Quest])), "6 rarities", "an off-ladder family breaks the shortcut")


func _ofe6df693() -> void :
	assert_eq(AutoLootText._ob9b08715(_od12876bd(5000, OPEN)), "5k+", "a floor alone")
	assert_eq(AutoLootText._ob9b08715(_od12876bd(OPEN, 99)), "under 100", "a ceiling alone reads as under the next amount")
	assert_eq(AutoLootText._ob9b08715(_od12876bd(100, 4999)), "100 to 5k", "both bounds")
	assert_eq(AutoLootText._ob9b08715(_od12876bd(1000, 49999)), "1k to 50k", "both bounds in thousands")
	assert_eq(AutoLootText._ob9b08715(_od12876bd(2500000, OPEN)), "2.5m+", "millions keep their tenth")
	assert_eq(AutoLootText._ob9b08715(_od12876bd(OPEN, OPEN)), "None left", "no bound left is an empty condition")


func _oad80a0eb() -> void :
	var odds: int = Enums.AutoLootConditionKind.Odds

	assert_eq(AutoLootText._ob9b08715({"kind": odds, "one_in": 500}), "1 in 500+")
	assert_eq(AutoLootText._ob9b08715({"kind": odds, "one_in": 100000}), "1 in 100,000+")


func _o838b5ea0() -> void :
	var emptied: Dictionary = choices(Enums.AutoLootConditionKind.Item, [])

	assert_eq(AutoLootText._ob9b08715(emptied), "None left")
	assert_true(AutoLootText._o1033dbae(emptied), "no values is empty")
	assert_true(AutoLootText._o1033dbae(_od12876bd(OPEN, OPEN)), "no bounds is empty")
	assert_false(AutoLootText._o1033dbae(_od12876bd(OPEN, 99)), "one bound is enough")
	assert_false(AutoLootText._o1033dbae({"kind": Enums.AutoLootConditionKind.Odds, "one_in": 2}), "odds are never empty")


func _o510d0537() -> void :
	var rule: Dictionary = _o1b91d36f(Enums.AutoLootAction.Loot, [
		choices(Enums.AutoLootConditionKind.Tag, ["#logs", "#potions"]), 
		_od12876bd(5000, OPEN)
	], Enums.AutoLootRuleStatus.NeedsTier)

	assert_eq(AutoLootText._o262850c9(rule, 5), "\n".join([
		"Loots a drop when all of these match:", 
		"Tags: Logs, Potions", 
		"Value: 5k+", 
		"Your membership runs the first 5 rules. This one waits for an upgrade."
	]), "the header, each condition by name, then the cap the server sent")

	rule.action = Enums.AutoLootAction.Skip
	rule.status = Enums.AutoLootRuleStatus.Broken
	rule.conditions = [choices(Enums.AutoLootConditionKind.Item, [])]

	assert_eq(AutoLootText._o262850c9(rule, 5), "\n".join([
		"Leaves a drop when all of these match:", 
		"Items: None left", 
		"A condition lost all its values. Edit the rule or remove it."
	]), "a broken rule says what to do about it")



func _oe1752847() -> void :
	var kind: Dictionary = Enums.AutoLootConditionKind

	assert_eq(AutoLootText._o4b77f613(choices(kind.Tag, ["#logs", "#potions"])), "Logs, Potions", "a list names every value")
	assert_eq(AutoLootText._o4b77f613(_od12876bd(5000, OPEN)), "5k+", "a range reads as its bounds")
	assert_eq(AutoLootText._o7cc462c1(choices(kind.Tag, ["#logs", "#potions"])), "Matches a drop in any of these tags: Logs, Potions.")
	assert_eq(AutoLootText._o7cc462c1(choices(kind.Flag, [Enums.AutoLootFlag.New])), "Matches a drop when any of these is true: New to your collection log.", "flags by their long names")
	assert_eq(AutoLootText._o7cc462c1(_od12876bd(OPEN, 99)), "Matches a stack worth under 100.")
	assert_eq(AutoLootText._o7cc462c1({"kind": kind.Odds, "one_in": 500}), "Matches a roll rarer than 1 in 500.")
	assert_eq(AutoLootText._o7cc462c1(choices(kind.Item, [])), "None left", "an emptied list says so")

	for each in kind.values():
		assert_false(AutoLootText._o988b3fa5("AUTO_LOOT_MATCH_" + AutoLootText._of09df9ba(kind.keys(), each)).begins_with("AUTO_LOOT_"), "kind %d has a sentence" % each)


func _o23808092() -> void :
	assert_eq(AutoLootText.get_status_text(Enums.AutoLootRuleStatus.NeedsTier), "Needs upgrade")
	assert_eq(AutoLootText.get_status_text(Enums.AutoLootRuleStatus.Broken), "Broken")
	assert_eq(AutoLootText.get_status_text(Enums.AutoLootRuleStatus.Active), "", "a running rule has no status")


func _o2041c318() -> void :
	var families: Array = AutoLootText.LADDER + [
		Enums.ItemRarity.Halloween, Enums.ItemRarity.Christmas, Enums.ItemRarity.Valentines, 
		Enums.ItemRarity.Quest, Enums.ItemRarity.Special, Enums.ItemRarity.Patreon, 
		Enums.ItemRarity.Antique, Enums.ItemRarity.Cosmetic
	]

	for kind in Enums.AutoLootConditionKind.values():
		assert_false(AutoLootText._od6b68415(kind).begins_with("AUTO_LOOT_"), "kind %d has a name" % kind)
		assert_false(AutoLootText._o988b3fa5(AutoLootText._o460ce842(kind)).begins_with("AUTO_LOOT_"), "kind %d has a hint" % kind)

	for family in families:
		assert_false(AutoLootText._oea6eb1aa(family).begins_with("RARITY_"), "family %d has a name" % family)

	for kill in Enums.AutoLootKill.values():
		assert_false(AutoLootText._o424679fb(kill).begins_with("AUTO_LOOT_"), "kill %d has a name" % kill)

	for roll in Enums.AutoLootRoll.values():
		assert_false(AutoLootText._o29f2ce66(roll).begins_with("AUTO_LOOT_"), "roll %d has a name" % roll)
		assert_false(AutoLootText._o32f16f8f(roll).begins_with("AUTO_LOOT_"), "roll %d has a chip" % roll)

	for flag in Enums.AutoLootFlag.values():
		assert_false(AutoLootText._ofafcf819(flag).begins_with("AUTO_LOOT_"), "flag %d has a name" % flag)
		assert_false(AutoLootText._o7ff01848(flag).begins_with("AUTO_LOOT_"), "flag %d has a chip" % flag)

	for action in Enums.AutoLootAction.values():
		assert_false(AutoLootText.get_action_name(action).begins_with("AUTO_LOOT_"), "action %d has a name" % action)
		assert_false(AutoLootText._o02240cac(action).begins_with("AUTO_LOOT_"), "action %d has a badge" % action)

	for outcome in Enums.AutoLootOutcome.values():
		assert_false(AutoLootText._o4a6af8fc(outcome, 0).begins_with("AUTO_LOOT_"), "outcome %d has a label" % outcome)
		assert_false(AutoLootText._of5d95192(outcome, 0, MOB_KEY).begins_with("AUTO_LOOT_"), "outcome %d has a reason" % outcome)




func _o7d381725() -> void :
	var more_width: Callable = func(_folded: int) -> float: return 20.0

	assert_eq(AutoLootRuleElement._o7ab0447c([40.0, 30.0, 50.0], 124.0, 2.0, more_width), 3, "widths and gaps come to exactly the room")
	assert_eq(AutoLootRuleElement._o7ab0447c([], 0.0, 2.0, more_width), 0, "no chips, nothing to show")


func _ob514d916() -> void :
	var more_width: Callable = func(_folded: int) -> float: return 20.0

	assert_eq(AutoLootRuleElement._o7ab0447c([40.0, 30.0, 50.0], 123.0, 2.0, more_width), 2, "a pixel short folds the last chip")
	assert_eq(AutoLootRuleElement._o7ab0447c([40.0, 30.0, 50.0], 93.0, 2.0, more_width), 1, "two chips and the fold need 94")
	assert_eq(AutoLootRuleElement._o7ab0447c([40.0, 30.0, 50.0], 10.0, 2.0, more_width), 0, "no room for any chip folds them all")


func _o77a38d6e() -> void :
	var widths: Array[float] = []

	for index in 11:
		widths.append(10.0)

	var constant_width: Callable = func(_folded: int) -> float: return 20.0
	var growing_width: Callable = func(folded: int) -> float: return 30.0 if folded >= 10 else 20.0


	assert_eq(AutoLootRuleElement._o7ab0447c(widths, 44.0, 2.0, growing_width), 2, "two chips and \"+9\" fit in 44")


	assert_eq(AutoLootRuleElement._o7ab0447c(widths, 32.0, 2.0, constant_width), 1, "a narrow fold leaves one chip")
	assert_eq(AutoLootRuleElement._o7ab0447c(widths, 32.0, 2.0, growing_width), 0, "the wider \"+10\" costs that chip")




func _o57fb7d10() -> void :
	var rules: Array = _o5c44a711()

	assert_eq(AutoLootSection._obcd9a144(_o6f333eea(_o7316b59e(Enums.AutoLootAction.Loot, 0, []))), "AUTO_LOOT_RULES_MEMBERS_ONLY", "no membership")
	assert_eq(AutoLootSection._obcd9a144(_o6f333eea(_o7316b59e(Enums.AutoLootAction.Loot, 0, rules))), "AUTO_LOOT_RULES_MEMBERS_ONLY", "stored rules do not run without membership")
	assert_eq(AutoLootSection._obcd9a144(_o6f333eea(_o7316b59e(Enums.AutoLootAction.Loot, 5, []))), "AUTO_LOOT_RULES_EMPTY_LOOT", "no rules, loot the rest")
	assert_eq(AutoLootSection._obcd9a144(_o6f333eea(_o7316b59e(Enums.AutoLootAction.Skip, 5, []))), "AUTO_LOOT_RULES_EMPTY_SKIP", "no rules, leave the rest")
	assert_eq(AutoLootSection._obcd9a144(_o6f333eea(_o7316b59e(Enums.AutoLootAction.Skip, 5, rules))), "", "rules to list")


func _o3cf39a77() -> void :
	var state: RecordingState = _o6f333eea(_o7316b59e(Enums.AutoLootAction.Loot, 5, []))

	assert_eq(AutoLootSection._o755d5f47(state), "AUTO_LOOT_HISTORY_OFF", "off and empty")

	state.set_enabled(true)

	assert_eq(AutoLootSection._o755d5f47(state), "AUTO_LOOT_HISTORY_EMPTY", "on and empty")

	state.apply_result({"mob": MOB_KEY, "drops": [{"key": "gold", "count": 5, "outcome": Enums.AutoLootOutcome.Looted, "rule_index": AutoLootState._o2792ef48}]})

	assert_eq(AutoLootSection._o755d5f47(state), "", "a drop to list")

	state.set_enabled(false)

	assert_eq(AutoLootSection._o755d5f47(state), "", "the session log stays once auto-loot goes off")


func _ofc248eb6() -> void :
	var rules: Array = _o5c44a711()

	assert_eq(AutoLootSection._oa2a93327(_o6f333eea(_o7316b59e(Enums.AutoLootAction.Loot, 3, rules, true))), "These came over from your old filters. All of them run until you change one.")
	assert_eq(AutoLootSection._oa2a93327(_o6f333eea(_o7316b59e(Enums.AutoLootAction.Loot, 2, rules))), "Your membership runs the first 2. The others wait for an upgrade.")
	assert_eq(AutoLootSection._oa2a93327(_o6f333eea(_o7316b59e(Enums.AutoLootAction.Loot, 3, rules))), "", "every rule runs")
	assert_eq(AutoLootSection._oa2a93327(_o6f333eea(_o7316b59e(Enums.AutoLootAction.Loot, 0, rules, true))), "", "the members-only line covers a player without membership")





func _o40bd1bc0() -> void :
	var rules: Array = _o5c44a711()
	var state: RecordingState = _o6f333eea(_o7316b59e(Enums.AutoLootAction.Skip, 2, rules, true))
	var block: Dictionary = AutoLootSection._of1a10390(state, 2, -1)

	watch_signals(state)

	state.edit(block)

	assert_eq(state.rules, [rules[0], rules[2], rules[1]], "the move shows before the server answers")
	assert_eq(state.rules[1].status, Enums.AutoLootRuleStatus.NeedsTier, "a moved rule keeps its status until the echo")
	assert_false(state.carried_over, "an edit clears the carried-over mark, as the server will")
	assert_signal_emit_count(state, "rules_changed", 1, "the page redraws once")
	assert_eq(state.sent.size(), 1, "the edit goes out")
	assert_eq(state.sent[0].get("payload"), AutoLootState._o5883bccf(block), "carrying the new order")

	block.rules[0].action = Enums.AutoLootAction.Loot

	assert_eq(state.rules[0].action, Enums.AutoLootAction.Skip, "the state keeps copies, not the caller block")


	var echo: Array = _o5c44a711()

	echo[0].status = Enums.AutoLootRuleStatus.NeedsTier
	state.apply_rules(_o7316b59e(Enums.AutoLootAction.Skip, 2, echo, true))

	assert_eq(state.rules, echo, "the echo replaces what the client assumed")
	assert_eq(state.rules[0].status, Enums.AutoLootRuleStatus.NeedsTier, "statuses are the echo's")
	assert_true(state.carried_over, "and so is the mark")

	state.clear()


func _o1195160c() -> void :
	var rules: Array = _o5c44a711()
	var state: RecordingState = _o6f333eea(_o7316b59e(Enums.AutoLootAction.Loot, 5, rules))

	state.edit(AutoLootSection._of1a10390(state, 2, -1))
	state.edit(AutoLootSection._of1a10390(state, 1, -1))

	assert_eq(state.rules, [rules[2], rules[0], rules[1]], "the last rule climbed two places")
	assert_eq(state._oeee25c41.get(Opcodes.Settings.AutoLootRules), AutoLootState._o5883bccf(AutoLootSection._oc86e16ac(state, state.rules)), "the held send carries the newest order")

	state.clear()



func _o45fcd551() -> void :
	var rules: Array = _o5c44a711()
	var state: RecordingState = _o6f333eea(_o7316b59e(Enums.AutoLootAction.Skip, 5, rules))

	var up: Dictionary = AutoLootSection._of1a10390(state, 1, -1)
	var down: Dictionary = AutoLootSection._of1a10390(state, 1, 1)
	var removed: Dictionary = AutoLootSection._o5e7e861f(state, 1)

	assert_eq(up.rules, [rules[1], rules[0], rules[2]], "up swaps with the rule above")
	assert_eq(down.rules, [rules[0], rules[2], rules[1]], "down swaps with the rule below")
	assert_eq(removed.rules, [rules[0], rules[2]], "remove takes the rule out and closes the gap")

	for block in [up, down, removed]:
		assert_eq(block.default_action, Enums.AutoLootAction.Skip, "the default rides along")
		assert_true(block.quest_protection, "and so does protection")

	assert_eq(state.rules, rules, "building a block changes nothing on the state")




func _o688a543a() -> void :
	var outcome: Dictionary = Enums.AutoLootOutcome
	var no_rule: int = AutoLootState._o2792ef48
	var mob: String = _o78861f7f()
	var cases: Array = [
		[outcome.Looted, 1, "Kept, rule 2", "Rule 2 took this from the %s." % mob], 
		[outcome.Looted, no_rule, "Kept, no rule", "No rule matched and you take the rest, so it's yours. The %s dropped it." % mob], 
		[outcome.QuestProtected, no_rule, "Kept, quest", "A quest item, so it was taken before any rule ran. The %s dropped it." % mob], 
		[outcome.SkippedByRule, 0, "Left, rule 1", "Rule 1 left this on the ground by the %s." % mob], 
		[outcome.SkippedByDefault, no_rule, "Left, no rule", "No rule matched and you leave the rest, so it stayed on the ground by the %s." % mob], 
		[outcome.NoSpace, 0, "Left, no space", "Your rules wanted this, but your inventory was full. It went to the ground by the %s." % mob], 
		[outcome.NoAccess, 0, "Left, no access", "Your rules wanted this, but you couldn't have picked it up off the ground either."], 
		[outcome.NotYours, no_rule, "Left, not yours", "Your party gave the bag from the %s to someone else." % mob], 
		[outcome.OutOfRange, no_rule, "Left, too far", "You were too far from the %s when it died." % mob], 
		[outcome.Dead, no_rule, "Left, you were dead", "You were dead when the %s died." % mob], 
		[outcome.Elsewhere, no_rule, "Left, other instance", "You were in another instance when the %s died." % mob]
	]

	var covered: Dictionary = {}

	for entry in cases:
		covered[entry[0]] = true

		assert_eq(AutoLootText._o4a6af8fc(entry[0], entry[1]), entry[2], "label for outcome %d" % entry[0])
		assert_eq(AutoLootText._of5d95192(entry[0], entry[1], MOB_KEY), entry[3], "reason for outcome %d" % entry[0])

	assert_eq(covered.size(), Enums.AutoLootOutcome.size(), "every outcome is covered")


func _oba49c76f() -> void :
	assert_eq(AutoLootText._o4a6af8fc(Enums.AutoLootOutcome.SkippedByRule, AutoLootState._o2792ef48), "Left, no rule")





func _occ4cdd52() -> void :
	var row: AutoLootRuleElement = (load("res://resources/auto_loot/auto_loot_rule_element.tscn") as PackedScene).instantiate()
	var kind: Dictionary = Enums.AutoLootConditionKind
	var rule: Dictionary = _o1b91d36f(Enums.AutoLootAction.Loot, [
		choices(kind.Tag, ["#equipment_helmets", "#equipment_chestplates"]), 
		choices(kind.Rarity, _o62604406), 
		choices(kind.Skill, [Enums.Skills.Defense]), 
		_od12876bd(1000, 49999), 
		choices(kind.Killed, [Enums.AutoLootKill.Elite, Enums.AutoLootKill.Boss])
	], Enums.AutoLootRuleStatus.NeedsTier)

	add_child_autofree(row)

	row.size = Vector2(240, 24)
	row.update(rule, 5, 6, 5)

	await wait_process_frames(2)

	var shown: int = row._o0df8eeac().filter( func(chip: AutoLootChip) -> bool: return chip.visible).size()

	assert_eq(row._o95c25fec.label.text, "LOOT", "the badge names the action")
	assert_eq(row.status_label.text, "Needs upgrade", "the status says the rule waits for an upgrade")
	assert_true(row.status_label.visible, "a waiting rule shows its status")
	assert_false(row._o00de148a.disabled, "a rule below the top can move up")
	assert_true(row._o6fbece69.disabled, "the last rule cannot move down")
	assert_true(row.more_chip.visible, "five chips do not fit in 240 pixels")
	assert_lt(shown, 5, "some chips folded")
	assert_eq(row.more_chip.label.text, "+%d" % (5 - shown), "the fold counts what it holds")
	assert_lte(row.container.get_combined_minimum_size().x, row.size.x - AutoLootRuleElement._o9516296c, "the row never grows past its width")




func _o11f9ca56() -> void :
	open_page(_o7316b59e(Enums.AutoLootAction.Skip, 3, _oa1acceeb()))

	var last: AutoLootRuleElement = section._o2b755fbe.get_child(3) as AutoLootRuleElement

	assert_eq(section._o2b755fbe.get_child_count(), 4, "one row a rule")
	assert_eq(section._o694fccd3.text, "4/3", "the counter reads the rules over the cap")
	assert_true(section._o37c6a3a5.visible, "a rule past the cap raises the notice")
	assert_eq(section._oa63aff03.text, "Your membership runs the first 3. The others wait for an upgrade.")
	assert_eq(last.status_label.text, "Needs upgrade", "the fourth rule waits for an upgrade")
	assert_true(section.rules_scroll.visible, "the list shows")
	assert_false(section._o4004b967.visible, "and no empty line with it")
	assert_false(section._o1d440d21.disabled, "below the stored limit a rule can be added")


func _o8e393b61() -> void :
	var rules: Array = _oa1acceeb()

	open_page(_o7316b59e(Enums.AutoLootAction.Skip, 3, rules))

	var moved: AutoLootRuleElement = section._o2b755fbe.get_child(2) as AutoLootRuleElement

	section._oe2933e0e(2, -1)

	assert_eq(section._o2b755fbe.get_child(1), moved, "the row moved up with its rule")
	assert_eq(moved.index, 1, "and names its new place from now on")
	assert_eq(recording.rules, [rules[0], rules[2], rules[1], rules[3]], "the state took the new order at once")
	assert_eq(recording.sent.size(), 1, "and sent it")

	section._oe2933e0e(0, -1)

	assert_eq(recording.sent.size(), 1, "the top rule has nowhere to go up")


func _o0b7d5dee() -> void :
	open_page(_o7316b59e(Enums.AutoLootAction.Skip, 3, _oa1acceeb()))

	var question: MenuNotification = panel.notification_popup

	section._ob7887daf(1)

	assert_true(question.visible, "the question is up")
	assert_eq(question.message_label.get_parsed_text(), "Remove rule 2?", "naming the rule by its number")

	question.handle_declined()

	assert_eq(recording.rules.size(), 4, "declining keeps the rule")

	section._ob7887daf(1)
	question.handle_accepted()

	assert_eq(recording.rules.size(), 3, "confirming removes it")
	assert_eq(section._o2b755fbe.get_child_count(), 3, "and its row")


	await wait_process_frames(1)



func _o3d9000fc() -> void :
	open_page(_o7316b59e(Enums.AutoLootAction.Loot, 0, []))

	assert_true(section._o4004b967.visible, "the members-only line stands in for the list")
	assert_eq(section._o3ced02d6.text, "AUTO_LOOT_RULES_MEMBERS_ONLY")
	assert_false(section.rules_scroll.visible, "no list")
	assert_false(section._o37c6a3a5.visible, "no notice either")
	assert_true(section._o1d440d21.disabled, "no rule can be added")
	assert_true(section._o4a84a0a7.disabled, "no preset can be used")
	assert_true(section._o6eb596a9.disabled, "the default cannot change")
	assert_true(section._o6183aa50.disabled, "nor can quest protection")
	assert_false(section.enabled_checkbox.disabled, "the switch still asks the server")
	assert_eq(section._o22a69785.text, "AUTO_LOOT_HISTORY_OFF", "with auto-loot off, the history says so")
	assert_true(section._o06bf0ddf.visible, "the members-only line offers the way to the store")



func _o8509c55c() -> void :
	open_page(_o7316b59e(Enums.AutoLootAction.Loot, 0, []))

	var popup: MenuPopup = panel.membership_required
	var rail_button: Button = panel._o3eafc7b7.get_node("Auto Loot") as Button

	panel.handle_audio_pressed()
	rail_button.set_pressed_no_signal(true)
	panel.handle_auto_loot_section_pressed()

	assert_true(popup.visible, "the popup asks on pressing Auto Loot")
	assert_false(section.visible, "and the page does not turn")
	assert_true(panel._oec88e9a9.visible, "the page the player was on stays")
	assert_false(rail_button.button_pressed, "nor does the rail mark Auto Loot")

	popup.handle_declined()
	panel.handle_auto_loot_section_pressed()

	assert_true(popup.visible, "and asks again on every press")

	popup.handle_declined()
	recording.apply_rules(_o7316b59e(Enums.AutoLootAction.Loot, 3, []))
	panel.handle_auto_loot_section_pressed()

	assert_false(popup.visible, "a member is not asked")
	assert_true(section.visible, "and gets the page")
	assert_false(section._o06bf0ddf.visible, "and the store button goes with the members-only line")


func _od383d987() -> void :
	open_page(_o7316b59e(Enums.AutoLootAction.Loot, 3, []))

	panel.handle_auto_loot_section_pressed()
	recording.apply_rules(_o7316b59e(Enums.AutoLootAction.Loot, 0, []))
	panel.open()

	assert_false(section.visible, "the page gives way")
	assert_true(panel._oec88e9a9.visible, "to Audio")


func _o4b2ee660() -> void :
	var rules: Array = _o5c44a711()

	open_page(_o7316b59e(Enums.AutoLootAction.Loot, 5, rules))

	section._oab4da5fa(section._o6eb596a9.get_item_index(Enums.AutoLootAction.Skip))

	assert_eq(recording.default_action, Enums.AutoLootAction.Skip, "the default changed at once")
	assert_eq(section._o6eb596a9.get_selected_id(), Enums.AutoLootAction.Skip, "and the dropdown agrees")

	section._ofa142be6(false)

	assert_false(recording.quest_protection, "protection went off at once")
	assert_eq(recording.rules, rules, "the rules stayed where they were")


	section.unbind_state()
	recording.clear()






class RecordingState extends AutoLootState:

	var sent: Array[Dictionary] = []





	func _oac6d5992(opcode: int, payload: Dictionary) -> void :
		sent.append({"opcode": opcode, "payload": payload})

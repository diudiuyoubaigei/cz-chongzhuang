extends GutTest










var saved_locale: String = ""


var panel: Settings = null
var recording: RecordingState = null






const _o7ed76618: String = "en"


const OPEN: int = AutoLootState._o4e01cb61


const MAX_VALUES: int = 16
const MIN_ODDS: int = 2
const MAX_ODDS: int = 1000000


const DROPPABLE: int = 557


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



func _o8d502f94() -> void :

	if panel != null:
		panel.auto_loot_section.unbind_state()


	if recording != null:
		recording.clear()

	recording = null
	panel = null

	await wait_process_frames(1)





func choices(kind: int, values: Array) -> Dictionary:
	return {"kind": kind, "choices": values}





func _o1b91d36f(action: int, conditions: Array) -> Dictionary:
	return {"action": action, "status": Enums.AutoLootRuleStatus.Active, "conditions": conditions}





func _o7316b59e(default_action: int, rules: Array) -> Dictionary:
	return {
		"default_action": default_action, 
		"quest_protection": true, 
		"cap": 5, 
		"limit": 8, 
		"carried_over": false, 
		"rules": rules
	}


func _ofd227547() -> Array:
	return [
		_o1b91d36f(Enums.AutoLootAction.Skip, [choices(Enums.AutoLootConditionKind.Tag, ["#logs"])]), 
		_o1b91d36f(Enums.AutoLootAction.Loot, [
			choices(Enums.AutoLootConditionKind.Rarity, _o62604406.duplicate()), 
			choices(Enums.AutoLootConditionKind.Killed, [Enums.AutoLootKill.Boss])
		])
	]


func _o2e86fd08() -> Dictionary:
	return {
		"tags": [
			{"key": "#logs", "count": 5, "icon": ""}, 
			{"key": "#ores", "count": 10, "icon": ""}, 
			{"key": "#pets", "count": 13, "icon": ""}
		], 
		"droppable_total": DROPPABLE, 
		"max_values": MAX_VALUES, 
		"min_odds": MIN_ODDS, 
		"max_odds": MAX_ODDS
	}





func open_page(block: Dictionary) -> void :
	panel = (load("res://scenes/gui/elements/settings.tscn") as PackedScene).instantiate() as Settings

	add_child_autofree(panel)

	recording = RecordingState.new()

	recording.apply_rules(block)
	recording.apply_catalogue(_o2e86fd08())

	panel.auto_loot_section.bind_state(recording)




func _ocec025a4(popup: AutoLootConditionPopup) -> Array:
	var keys: Array = []

	for child in popup.tag_grid.get_children():
		var tile: AutoLootTagTile = child as AutoLootTagTile


		if tile.visible:
			keys.append(tile.key)

	return keys




func _oa86d0e02(list: VBoxContainer) -> Array:
	return list.get_children().map( func(row: Node) -> Variant: return (row as ListStaticCheckboxElement).key)





func _oa958773a() -> void :
	open_page(_o7316b59e(Enums.AutoLootAction.Skip, _ofd227547()))

	var popup: AutoLootRulePopup = panel.auto_loot_rule_popup
	var stored: Dictionary = recording.rules[1].duplicate(true)

	panel._o205be977(1)

	assert_true(popup.visible, "the editor opens on the rule")
	assert_eq(popup.title_label.text, "Rule 2", "titled with the rule's number")
	assert_false(is_same(popup.rule, recording.rules[1]), "the copy is not the stored rule")
	assert_false(is_same(popup.rule.conditions, recording.rules[1].conditions), "nor its conditions")

	popup.rule.action = Enums.AutoLootAction.Skip
	popup.rule.conditions[1].choices.append(Enums.AutoLootKill.Elite)

	assert_eq(recording.rules[1], stored, "editing the copy leaves the state alone")

	popup._o2b81956a()

	assert_false(popup.visible, "Save closes the editor")
	assert_eq(recording.rules[1].action, Enums.AutoLootAction.Skip, "Save put the edit in place")
	assert_eq(recording.rules[1].conditions[1].choices, [Enums.AutoLootKill.Boss, Enums.AutoLootKill.Elite])
	assert_eq(recording.rules.size(), 2, "in place of the rule it was opened on")

	popup.rule.conditions[1].choices.clear()

	assert_eq(recording.rules[1].conditions[1].choices.size(), 2, "the saved rule is a copy as well")


func _o3e2bbc34() -> void :
	open_page(_o7316b59e(Enums.AutoLootAction.Skip, _ofd227547()))

	var popup: AutoLootRulePopup = panel.auto_loot_rule_popup

	panel._occ275068()

	assert_eq(popup.title_label.text, "New rule", "a new rule has no number yet")

	popup._o71ceaa54(choices(Enums.AutoLootConditionKind.Flag, [Enums.AutoLootFlag.New]))
	popup.buttons.decline_button.pressed.emit()

	assert_false(popup.visible, "Cancel closes the editor")
	assert_eq(recording.rules.size(), 2, "and drops the copy")

	panel._occ275068()

	assert_true(popup.rule.conditions.is_empty(), "the next new rule starts empty")

	popup._o71ceaa54(choices(Enums.AutoLootConditionKind.Flag, [Enums.AutoLootFlag.New]))
	popup.buttons.accept_button.pressed.emit()

	assert_eq(recording.rules.size(), 3, "Save appends a new rule")
	assert_eq(recording.rules[2].conditions, [choices(Enums.AutoLootConditionKind.Flag, [Enums.AutoLootFlag.New])])


func _o2a115bc7() -> void :
	var kind: Dictionary = Enums.AutoLootConditionKind
	var used: Array = [choices(kind.Tag, ["#logs"]), {"kind": kind.Value, "min": 100, "max": OPEN}]

	assert_eq(AutoLootRulePopup._o7106fb29(used), [kind.Item, kind.Rarity, kind.Skill, kind.Odds, kind.Killed, kind.Mob, kind.Roll, kind.Flag])
	assert_eq(AutoLootRulePopup._o7106fb29([]), Enums.AutoLootConditionKind.values(), "a new rule is offered every kind")

	open_page(_o7316b59e(Enums.AutoLootAction.Skip, _ofd227547()))
	panel._o205be977(1)

	var dropdown: OptionButton = panel.auto_loot_rule_popup.add_dropdown
	var offered: Array = []

	for index in range(1, dropdown.item_count):
		offered.append(dropdown.get_item_id(index))

	assert_eq(dropdown.get_item_text(0), "AUTO_LOOT_ADD_CONDITION_PICK", "the prompt comes first")
	assert_true(dropdown.is_item_disabled(0), "and cannot be picked")
	assert_eq(dropdown.selected, 0, "the prompt shows")
	assert_false(offered.has(kind.Rarity) or offered.has(kind.Killed), "the kinds the rule tests are not offered")
	assert_eq(offered.size(), Enums.AutoLootConditionKind.size() - 2, "every other kind is")


func _o67283a01() -> void :
	open_page(_o7316b59e(Enums.AutoLootAction.Loot, []))
	panel._occ275068()

	var popup: AutoLootRulePopup = panel.auto_loot_rule_popup

	assert_false(popup.buttons.accept_button.visible, "no condition, no Save")
	assert_true(popup.buttons.decline_button.visible, "Cancel stays")
	assert_true(popup._o355ccbb6.visible, "the empty line explains why")

	popup._o71ceaa54(choices(Enums.AutoLootConditionKind.Tag, ["#pets"]))

	assert_true(popup.buttons.accept_button.visible, "a condition offers Save")
	assert_false(popup._o355ccbb6.visible, "and replaces the empty line with its row")

	popup._o29160700(0)

	assert_false(popup.buttons.accept_button.visible, "taking it off withholds Save again")

	popup._o2b81956a()

	assert_true(recording.rules.is_empty(), "a stale press saves nothing")
	assert_false(AutoLootRulePopup._of7e590cc(_o1b91d36f(Enums.AutoLootAction.Loot, [choices(Enums.AutoLootConditionKind.Item, [])])), "an emptied condition cannot be saved")



func _o9a4c7306() -> void :
	open_page(_o7316b59e(Enums.AutoLootAction.Skip, _ofd227547()))
	panel._o205be977(0)

	var rule_popup: AutoLootRulePopup = panel.auto_loot_rule_popup
	var condition_popup: AutoLootConditionPopup = panel.auto_loot_condition_popup

	rule_popup._o266c8ac0(0)

	assert_true(condition_popup.visible, "the condition editor opens")
	assert_false(rule_popup.visible, "the rule editor steps aside")
	assert_eq(condition_popup.title_label.text, "AUTO_LOOT_KIND_TAG", "titled with the kind")
	assert_eq(_ocec025a4(condition_popup), ["#logs", "#ores", "#pets"], "the chosen tag pinned first")

	condition_popup._of025b81c("#pets", true)
	condition_popup.buttons.decline_button.pressed.emit()

	assert_true(rule_popup.visible, "Cancel hands back to the rule editor")
	assert_false(condition_popup.visible)
	assert_eq(rule_popup.rule.conditions[0].choices, ["#logs"], "with the rule as it was")

	rule_popup._o266c8ac0(0)
	condition_popup._of025b81c("#pets", true)
	condition_popup.buttons.accept_button.pressed.emit()

	assert_true(rule_popup.visible, "OK hands back as well")
	assert_eq(rule_popup.rule.conditions[0].choices, ["#logs", "#pets"], "with the edit taken in")
	assert_eq(rule_popup.rule.conditions.size(), 1, "in place, not beside it")

	rule_popup._o8fe909c5(rule_popup.add_dropdown.get_item_index(Enums.AutoLootConditionKind.Odds))

	assert_true(condition_popup.visible, "Add opens the condition editor on a new condition")
	assert_true(condition_popup._oc4f068f6.visible, "showing the page for its kind")
	assert_eq(rule_popup.add_dropdown.selected, 0, "and the prompt shows again behind it")





func _oca2497c9() -> void :
	open_page(_o7316b59e(Enums.AutoLootAction.Loot, []))
	panel._occ275068()

	var popup: AutoLootRulePopup = panel.auto_loot_rule_popup

	assert_false(popup.preview_plate.visible, "nothing to preview without a condition")

	popup._o71ceaa54(choices(Enums.AutoLootConditionKind.Tag, ["#logs"]))

	assert_true(popup.preview_plate.visible, "a condition asks for a preview")
	assert_eq(popup._o5e86cf87.text, "Checking")
	assert_eq(recording.sent.size(), 1, "the first ask goes out at once")

	popup._o71ceaa54(choices(Enums.AutoLootConditionKind.Killed, [Enums.AutoLootKill.Boss]))
	popup._o71ceaa54(choices(Enums.AutoLootConditionKind.Killed, [Enums.AutoLootKill.Elite]))

	assert_eq(popup.previews_sent, 2, "the third ask replaced the second while it waited its turn")

	recording.apply_preview({"total": 5, "item_keys": ["logs"]})

	assert_eq(popup._o5e86cf87.text, "Checking", "the answer to the first copy is ignored")

	recording.apply_preview({"total": 2, "item_keys": ["logs", "logsoak"]})

	assert_eq(popup._o5e86cf87.text, "Catches 2 of %d drops" % DROPPABLE, "the answer to the newest copy shows")
	assert_eq(popup._o4df9a887.get_children().filter( func(icon: Node) -> bool: return icon.visible).size(), 2, "one icon a key")

	recording.apply_preview({"total": 0, "item_keys": []})

	assert_eq(popup._o5e86cf87.text, "Catches 0 drops", "a rule nothing drops says so")

	popup._o29160700(1)
	popup._o29160700(0)

	assert_false(popup.preview_plate.visible, "the preview goes with the last condition")



func _o265f0949() -> void :
	open_page(_o7316b59e(Enums.AutoLootAction.Loot, []))
	panel._occ275068()

	var popup: AutoLootRulePopup = panel.auto_loot_rule_popup

	popup._o71ceaa54(choices(Enums.AutoLootConditionKind.Tag, ["#logs"]))
	popup._o33d58313()

	assert_true(popup.preview_plate.visible, "the first silence asks once more")
	assert_eq(popup.previews_answered, popup.previews_sent - 1, "owing only the new ask")

	popup._o33d58313()

	assert_false(popup.preview_plate.visible, "the second silence puts the preview away")
	assert_eq(popup.previews_answered, popup.previews_sent, "with nothing owed")

	popup._o71ceaa54(choices(Enums.AutoLootConditionKind.Flag, [Enums.AutoLootFlag.New]))
	recording.apply_preview({"total": 3, "item_keys": []})

	assert_eq(popup._o5e86cf87.text, "Catches 3 of %d drops" % DROPPABLE, "the next change previews as usual")





func _o07cbdd27() -> void :
	var ladder: Array = AutoLootText.LADDER
	var rungs: Array[int] = AutoLootText._o6fdc7992()

	assert_eq(rungs, [Enums.ItemRarity.Uncommon, Enums.ItemRarity.Rare, Enums.ItemRarity.Epic, Enums.ItemRarity.Legendary, Enums.ItemRarity.Mythical], "Uncommon and better to Mythical and better")

	for rung in rungs:
		var picked: Array = AutoLootConditionPopup._o3d763c7e([Enums.ItemRarity.Common, Enums.ItemRarity.Quest], rung)

		assert_eq(picked, ladder.slice(ladder.find(rung)) + [Enums.ItemRarity.Quest], "the pick from %d" % rung)
		assert_eq(AutoLootConditionPopup._oa7e04c52(picked), rung, "reads back as its rung")

	assert_eq(AutoLootConditionPopup._oa7e04c52(ladder), AutoLootConditionPopup._o16cbc29b, "the whole ladder is custom")
	assert_eq(AutoLootConditionPopup._oa7e04c52([Enums.ItemRarity.Divine]), AutoLootConditionPopup._o16cbc29b, "Divine alone is custom")
	assert_eq(AutoLootConditionPopup._oa7e04c52([Enums.ItemRarity.Rare, Enums.ItemRarity.Epic]), AutoLootConditionPopup._o16cbc29b, "a run short of Divine is custom")

	open_page(_o7316b59e(Enums.AutoLootAction.Loot, []))

	var popup: AutoLootConditionPopup = panel.auto_loot_condition_popup

	popup._o13f9850c(recording, choices(Enums.AutoLootConditionKind.Rarity, [Enums.ItemRarity.Common, Enums.ItemRarity.Halloween]))

	assert_eq(_oa86d0e02(popup._o5ea8678b), ladder, "the ladder rows, Common to Divine")
	assert_eq(_oa86d0e02(popup._o1f0e1dbd), AutoLootText._o8b4002b8, "then the families off it, never in a pick")
	assert_eq((popup._o5ea8678b.get_child(0) as ListStaticCheckboxElement).label.text, "Common (includes unrated)")
	assert_eq(popup.quick_pick_dropdown.get_selected_id(), AutoLootConditionPopup._o16cbc29b, "a lone Common is custom")

	popup._o75449b60(popup.quick_pick_dropdown.get_item_index(Enums.ItemRarity.Epic))

	assert_eq(popup.get_condition().choices, ladder.slice(ladder.find(Enums.ItemRarity.Epic)) + [Enums.ItemRarity.Halloween])
	assert_false((popup._o5ea8678b.get_child(0) as ListStaticCheckboxElement)._o976519b6(), "Common unticked")
	assert_true((popup._o5ea8678b.get_child(3) as ListStaticCheckboxElement)._o976519b6(), "Epic ticked")
	assert_true((popup._o1f0e1dbd.get_child(0) as ListStaticCheckboxElement)._o976519b6(), "Halloween kept")


func _o08817f31() -> void :
	var value: int = Enums.AutoLootConditionKind.Value

	assert_eq(AutoLootConditionPopup._ofc573686("", "100"), {"kind": value, "min": OPEN, "max": 99})
	assert_eq(AutoLootConditionPopup._ofc573686("5k", ""), {"kind": value, "min": 5000, "max": OPEN}, "5k reads as 5000")
	assert_eq(AutoLootConditionPopup._ofc573686("1000", "2m"), {"kind": value, "min": 1000, "max": 1999999})

	open_page(_o7316b59e(Enums.AutoLootAction.Loot, []))

	var popup: AutoLootConditionPopup = panel.auto_loot_condition_popup

	popup._o13f9850c(recording, {"kind": value, "min": 1000, "max": 49999})

	assert_eq(popup._o4fb30804.text, "1000", "the floor as stored")
	assert_eq(popup._ob3d61f6f.text, "50000", "the ceiling shown as the \"under\" one past it")
	assert_eq(popup.get_condition(), {"kind": value, "min": 1000, "max": 49999}, "and read back unchanged")

	popup._o13f9850c(recording, {"kind": value, "min": OPEN, "max": 99})

	assert_eq(popup._o4fb30804.text, "", "an open floor is a blank field")
	assert_eq(popup._ob3d61f6f.text, "100")



func _oa6227374() -> void :
	assert_false(AutoLootConditionPopup._of1586aa8("", ""), "two open ends")
	assert_true(AutoLootConditionPopup._of1586aa8("100", ""), "a floor alone")
	assert_true(AutoLootConditionPopup._of1586aa8("", "100"), "a ceiling alone")
	assert_true(AutoLootConditionPopup._of1586aa8("99", "100"), "a floor just under the ceiling")
	assert_false(AutoLootConditionPopup._of1586aa8("100", "100"), "a floor at the ceiling")
	assert_false(AutoLootConditionPopup._of1586aa8("5k", "100"), "a floor over it")
	assert_false(AutoLootConditionPopup._of1586aa8("", "0"), "nothing is under 0")

	assert_false(AutoLootConditionPopup._oa90d6d71(MIN_ODDS - 1, MIN_ODDS, MAX_ODDS), "under the floor")
	assert_true(AutoLootConditionPopup._oa90d6d71(MIN_ODDS, MIN_ODDS, MAX_ODDS), "at the floor")
	assert_true(AutoLootConditionPopup._oa90d6d71(MAX_ODDS, MIN_ODDS, MAX_ODDS), "at the ceiling")
	assert_false(AutoLootConditionPopup._oa90d6d71(MAX_ODDS + 1, MIN_ODDS, MAX_ODDS), "over the ceiling")
	assert_false(AutoLootConditionPopup._oa90d6d71(OPEN, MIN_ODDS, MAX_ODDS), "blank")

	assert_eq(AutoLootConditionPopup._o6b506cab(OPEN, 1), 10, "up from blank starts at the first step")
	assert_eq(AutoLootConditionPopup._o6b506cab(OPEN, -1), OPEN, "down from blank goes nowhere")
	assert_eq(AutoLootConditionPopup._o6b506cab(500, 1), 1000)
	assert_eq(AutoLootConditionPopup._o6b506cab(500, -1), 100)
	assert_eq(AutoLootConditionPopup._o6b506cab(750, -1), 500, "between steps, down to the one below")
	assert_eq(AutoLootConditionPopup._o6b506cab(100000, 1), 100000, "the last step stays")
	assert_eq(AutoLootConditionPopup._o6b506cab(5, -1), 5, "under the first step stays")

	open_page(_o7316b59e(Enums.AutoLootAction.Loot, []))

	var popup: AutoLootConditionPopup = panel.auto_loot_condition_popup

	popup._o13f9850c(recording, {"kind": Enums.AutoLootConditionKind.Value})

	assert_false(popup.buttons.accept_button.visible, "a new range withholds OK")
	assert_false(popup.value_error.visible, "without a refusal before anything is typed")

	popup.set_field(popup._o4fb30804, "5000")
	popup.set_field(popup._ob3d61f6f, "100")
	popup._o79405b97()

	assert_true(popup.value_error.visible, "a floor over the ceiling is refused out loud")
	assert_false(popup.buttons.accept_button.visible)

	popup.set_field(popup._ob3d61f6f, "")
	popup._o79405b97()

	assert_false(popup.value_error.visible)
	assert_true(popup.buttons.accept_button.visible, "a floor alone is a range")

	popup._o13f9850c(recording, {"kind": Enums.AutoLootConditionKind.Odds})
	popup.set_field(popup._o470655e7, "1")
	popup._o94d4ee68()

	assert_true(popup._o01157ad1.visible, "odds under the floor are refused")
	assert_eq(popup._ode946630.text, "Pick a number from 2 to 1,000,000.", "naming the range the server sent")
	assert_false(popup.buttons.accept_button.visible)

	popup._o72dd91e7(1)

	assert_eq(popup._o470655e7.text, "10", "the arrow walks to the next step")
	assert_false(popup._o01157ad1.visible)
	assert_true(popup.buttons.accept_button.visible)
	assert_eq(popup.get_condition(), {"kind": Enums.AutoLootConditionKind.Odds, "one_in": 10})



func _o279bf23c() -> void :
	var definitions: Dictionary = {"coal": {"name": "Coal"}, "coal_noted": {"name": "Coal"}, "charcoal": {"name": "Charcoal"}}
	var names: Dictionary = AutoLootConditionPopup._o34f581c7(definitions)

	assert_eq(names.keys(), ["coal", "charcoal"], "the noted key is left out")
	assert_eq(AutoLootConditionPopup._o980d1ce3(names, "COAL", []), ["coal", "charcoal"], "a name starting with the search first, whatever the case")
	assert_eq(AutoLootConditionPopup._o980d1ce3(names, "coal", ["coal"]), ["charcoal"], "a chosen key is not a result")

	for key in AutoLootConditionPopup._o34f581c7(Utils.item_definitions):

		if key.ends_with("_noted"):
			fail_test("a noted key is offered: %s" % key)

	open_page(_o7316b59e(Enums.AutoLootAction.Loot, []))

	var popup: AutoLootConditionPopup = panel.auto_loot_condition_popup

	popup._o13f9850c(recording, choices(Enums.AutoLootConditionKind.Item, ["coal"]))

	assert_eq(_oa86d0e02(popup._o15095d21), ["coal"], "the chosen item pinned with nothing typed")
	assert_true((popup._o15095d21.get_child(0) as ListStaticCheckboxElement)._o976519b6(), "and ticked")
	assert_eq(popup._od6046ea1.text, "1/%d" % MAX_VALUES, "counted against the limit the server sent")
	assert_eq(popup._o1f7a17df.text, "Type a name to search.", "the first empty kind")

	popup.search_field.text = "dragon"
	popup.refresh_search()

	var results: Array = _oa86d0e02(popup._obded69fd)

	assert_eq(_oa86d0e02(popup._o15095d21), ["coal"], "still pinned under a search that does not name it")
	assert_false(results.is_empty(), "the search finds dragons")
	assert_true(results.all( func(key: String) -> bool: return Utils._o18db31c8(key).name.to_lower().contains("dragon")), "and nothing else")

	popup.search_field.text = "zzzzzz"
	popup.refresh_search()

	assert_eq(popup._o1f7a17df.text, "Nothing matches that name.", "the second empty kind")

	popup.search_field.text = "a"
	popup.refresh_search()

	assert_eq(popup._obded69fd.get_child_count(), AutoLootConditionPopup._o810c6066, "no more than the limit listed")
	assert_string_starts_with(popup._o1f7a17df.text, "%d more." % (AutoLootConditionPopup._o980d1ce3(popup.search_names, "a", ["coal"]).size() - AutoLootConditionPopup._o810c6066))

	popup.choices = []

	for index in MAX_VALUES:
		popup.choices.append(results[index % results.size()] + str(index))

	popup.refresh_search()

	assert_eq(popup._obded69fd.get_child_count(), 0, "at the limit nothing more is offered")
	assert_eq(popup._o1f7a17df.text, "That's as many as one condition holds. Untick one to pick another.", "the third empty kind")



func _oa889953e() -> void :
	open_page(_o7316b59e(Enums.AutoLootAction.Loot, []))

	var popup: AutoLootConditionPopup = panel.auto_loot_condition_popup

	popup._o13f9850c(recording, choices(Enums.AutoLootConditionKind.Tag, ["#pets"]))

	assert_eq(popup.tag_grid.get_child_count(), 3, "one tile a catalogue entry")
	assert_eq(_ocec025a4(popup), ["#pets", "#logs", "#ores"], "the chosen tag first, then the server's order")
	assert_true((popup.tag_grid.get_child(0) as AutoLootTagTile).button_pressed, "the chosen tile is ticked")
	assert_eq((popup.tag_grid.get_child(1) as AutoLootTagTile).name_label.text, "Logs", "named by its TAG_ row")
	assert_false(popup.tag_message.visible, "nothing to explain")

	popup.tag_search.text = "ORE"
	popup.refresh_tags()

	assert_eq(_ocec025a4(popup), ["#pets", "#ores"], "the search filters by name, the chosen tile stays")

	popup.tag_search.text = "zzzz"
	popup.refresh_tags()

	assert_eq(_ocec025a4(popup), ["#pets"], "nothing else matches")
	assert_true(popup.tag_message.visible, "and the grid says so")
	assert_eq(popup.tag_message_label.text, "No tag matches that.")

	assert_eq(AutoLootConditionPopup._o9567f70e(recording.catalogue, [], "#lo"), ["#logs"], "the key matches as well as the name")

	recording.apply_catalogue({"tags": [], "droppable_total": 0, "max_values": 0, "min_odds": 0, "max_odds": 0})
	popup._o13f9850c(recording, {"kind": Enums.AutoLootConditionKind.Tag})

	assert_eq(popup.tag_grid.get_child_count(), 0, "no catalogue, no tiles")
	assert_eq(popup.tag_message_label.text, "The tags haven't arrived from the server yet.", "and the grid says why")


func _o66a7b103() -> void :
	open_page(_o7316b59e(Enums.AutoLootAction.Loot, []))

	var popup: AutoLootConditionPopup = panel.auto_loot_condition_popup

	recording.max_values = 2
	popup._o13f9850c(recording, {"kind": Enums.AutoLootConditionKind.Tag})

	var logs: AutoLootTagTile = popup.tag_grid.get_child(0) as AutoLootTagTile
	var ores: AutoLootTagTile = popup.tag_grid.get_child(1) as AutoLootTagTile
	var pets: AutoLootTagTile = popup.tag_grid.get_child(2) as AutoLootTagTile

	assert_false(popup.buttons.accept_button.visible, "no tag, no OK")

	logs.button_pressed = true
	ores.button_pressed = true

	assert_true(popup.buttons.accept_button.visible, "a tag offers OK")
	assert_eq(logs.name_label.get_theme_color(&"font_color"), AutoLootTagTile._o98efa75d, "a chosen tile reads yellow")
	assert_true(pets.disabled, "the rest lock at the limit")
	assert_false(logs.disabled, "while the chosen ones can still be unticked")
	assert_eq(popup.get_condition(), choices(Enums.AutoLootConditionKind.Tag, ["#logs", "#ores"]))

	logs.button_pressed = false

	assert_false(pets.disabled, "and free again under it")
	assert_eq(logs.name_label.get_theme_color(&"font_color"), AutoLootTagTile._o140bb262, "an unticked tile reads white")


func _oad93d431() -> void :
	var kind: Dictionary = Enums.AutoLootConditionKind
	var skills: Array[int] = AutoLootConditionPopup._o155ebb07(Utils.item_definitions)

	assert_eq(AutoLootConditionPopup._oa9a1c487(kind.Killed, []), Enums.AutoLootKill.values())
	assert_eq(AutoLootConditionPopup._oa9a1c487(kind.Roll, []), Enums.AutoLootRoll.values())
	assert_eq(AutoLootConditionPopup._oa9a1c487(kind.Flag, []), Enums.AutoLootFlag.values())
	assert_true(skills.has(Enums.Skills.Archery), "archery gear exists")
	assert_false(skills.has(Enums.Skills.Health), "no item asks for health")
	assert_true(AutoLootConditionPopup._oa9a1c487(kind.Skill, [Enums.Skills.Health]).has(Enums.Skills.Health), "a held value stays listed")

	open_page(_o7316b59e(Enums.AutoLootAction.Loot, []))

	var popup: AutoLootConditionPopup = panel.auto_loot_condition_popup

	popup._o13f9850c(recording, choices(kind.Flag, [Enums.AutoLootFlag.Quest]))

	assert_eq(popup.choice_hint.label.text, "AUTO_LOOT_HINT_FLAG", "the kind explains itself")
	assert_eq(_oa86d0e02(popup._o8e1d5e6a), Enums.AutoLootFlag.values(), "a row a flag")
	assert_eq((popup._o8e1d5e6a.get_child(0) as ListStaticCheckboxElement).label.text, "New to your collection log", "by its full name")
	assert_true((popup._o8e1d5e6a.get_child(Enums.AutoLootFlag.Quest) as ListStaticCheckboxElement)._o976519b6(), "the held flag ticked")

	popup._o6766cfcb(Enums.AutoLootFlag.Quest, false)

	assert_false(popup.buttons.accept_button.visible, "no flag left, no OK")




func _obe07e957() -> void :
	var kind: Dictionary = Enums.AutoLootConditionKind
	var loot: int = Enums.AutoLootAction.Loot
	var skip: int = Enums.AutoLootAction.Skip
	var preset: Dictionary = AutoLootPresetsPopup.Preset

	assert_eq(AutoLootPresetsPopup._o6bec0514(preset.EVERYTHING), {"default_action": loot, "rules": []}, "Everything: no rules, loot the rest")

	assert_eq(AutoLootPresetsPopup._o6bec0514(preset.VALUABLES), {"default_action": skip, "rules": [
		_o1b91d36f(loot, [choices(kind.Rarity, _o62604406)]), 
		_o1b91d36f(loot, [{"kind": kind.Value, "min": 5000, "max": OPEN}]), 
		_o1b91d36f(loot, [{"kind": kind.Odds, "one_in": 500}])
	]}, "Valuables: rare and better, 5,000 or more, rarer than 1 in 500, leave the rest")

	assert_eq(AutoLootPresetsPopup._o6bec0514(preset.CLUTTER), {"default_action": loot, "rules": [
		_o1b91d36f(skip, [choices(kind.Rarity, [Enums.ItemRarity.Common]), {"kind": kind.Value, "min": OPEN, "max": 99}])
	]}, "Skip clutter: leave common drops under 100, loot the rest")

	assert_eq(AutoLootPresetsPopup._o6bec0514(preset.COLLECTOR), {"default_action": skip, "rules": [
		_o1b91d36f(loot, [choices(kind.Flag, [Enums.AutoLootFlag.New])]), 
		_o1b91d36f(loot, [choices(kind.Tag, ["#pets"])])
	]}, "Collector: new drops and every pet, leave the rest")


func _o093774ff() -> void :
	open_page(_o7316b59e(Enums.AutoLootAction.Loot, []))

	var popup: AutoLootPresetsPopup = panel.auto_loot_presets_popup
	var question: MenuNotification = panel.notification_popup

	panel._o393e3428()
	popup._ocb37a81a.pressed.emit()

	assert_false(question.visible, "nothing to replace, so no question")
	assert_false(popup.visible, "the preset went in and the popup closed")
	assert_eq(recording.rules.size(), 3, "three Valuables rules")
	assert_eq(recording.default_action, Enums.AutoLootAction.Skip, "and its default")
	assert_true(recording.quest_protection, "quest protection as the player had it")

	panel._o393e3428()

	assert_eq(popup._o41fda264.text, "Takes rare gear, anything worth 5k and rare rolls.", "the value named from the preset")

	popup._o8f3df34e.pressed.emit()

	assert_true(question.visible, "rules to replace, so it asks first")
	assert_eq(question.message_label.get_parsed_text(), "Replace your rules with Collector?")

	question.handle_declined()

	assert_eq(recording.rules.size(), 3, "declining keeps the rules")

	popup._o8f3df34e.pressed.emit()
	question.handle_accepted()

	assert_eq(recording.rules.size(), 2, "confirming puts the Collector rules in")
	assert_false(popup.visible)






class RecordingState extends AutoLootState:

	var sent: Array[Dictionary] = []





	func _oac6d5992(opcode: int, payload: Dictionary) -> void :
		sent.append({"opcode": opcode, "payload": payload})

extends SceneTree

















var frames: int = 0


var panel: Control = null


var _of786edd7: String = ""


var options: PackedStringArray = []


var _ode010e77: bool = false






const _oa96aa19c: String = "res://scenes/gui/elements/settings.tscn"


const _o0fd70c40: int = 45


const _o84597665: int = 20



const _o7ed76618: String = "en"


const _of2f5b314: String = "locale="


const _o6c531398: int = 2


const _o62604406: Array = [
	Enums.ItemRarity.Rare, 
	Enums.ItemRarity.Epic, 
	Enums.ItemRarity.Legendary, 
	Enums.ItemRarity.Mythical, 
	Enums.ItemRarity.Divine
]


const _o73bbab4d: Array = [
	Enums.ItemRarity.Epic, 
	Enums.ItemRarity.Legendary, 
	Enums.ItemRarity.Mythical, 
	Enums.ItemRarity.Divine
]


const OPEN: int = -1


const _o2792ef48: int = -1






func _init() -> void :
	process_frame.connect(build, CONNECT_ONE_SHOT)


func build() -> void :
	var _0: PackedStringArray = OS.get_cmdline_user_args()


	var _1: String = _0[0] if _0.size() > 0 else "rules"


	_of786edd7 = _0[1] if _0.size() > 1 else "user://auto_loot_%s.png" % _1
	options = _0.slice(2)
	_ode010e77 = options.has("bottom")

	var _2: String = get_locale()


	root.get_node("Modules").call("ensure_locale_loaded", _2)
	TranslationServer.set_locale(_2)


	var _3: Object = root.get_node("StateHub").get("auto_loot")

	_3.call("clear")
	_o8a768655(_3, _1)

	panel = (load(_oa96aa19c) as PackedScene).instantiate() as Control

	root.add_child(panel)

	panel.show()
	panel.call("handle_auto_loot_section_pressed")


	if options.has("large"):
		var _4: Node = root.get_node("Utils")

		_4.call("apply_font_size", _o6c531398)


func get_locale() -> String:
	for _5 in options:

		if _5.begins_with(_of2f5b314):
			return _5.trim_prefix(_of2f5b314)

	return _o7ed76618





func _o8a768655(_6: Object, _7: String) -> void :
	match _7:

		"rules":
			_6.call("set_enabled", true)
			_6.call("apply_rules", _o7316b59e(Enums.AutoLootAction.Skip, 5, false, _o9cabcaef()))
			_o308b4996(_6, _oe576bc20())


		"empty":
			_6.call("set_enabled", true)
			_6.call("apply_rules", _o7316b59e(Enums.AutoLootAction.Loot, 5, false, []))


		"carried":
			_6.call("set_enabled", true)
			_6.call("apply_rules", _o7316b59e(Enums.AutoLootAction.Skip, 3, true, _oe5c53c23()))
			_o308b4996(_6, _odda5a86c())


		"member_less":
			_6.call("apply_rules", _o7316b59e(Enums.AutoLootAction.Loot, 0, false, []))


		_:
			push_error("Unknown sample \"%s\", pick rules, empty, carried or member_less." % _7)







func _o7316b59e(_8: int, _9: int, _10: bool, _11: Array) -> Dictionary:
	return {
		"default_action": _8, 
		"quest_protection": true, 
		"cap": _9, 
		"limit": 8, 
		"carried_over": _10, 
		"rules": _11
	}






func _o1b91d36f(_12: int, _13: int, _14: Array) -> Dictionary:
	return {"action": _12, "status": _13, "conditions": _14}





func _oc6ce560b(_15: int, _16: Array) -> Dictionary:
	return {"kind": _15, "choices": _16}


func _o9cabcaef() -> Array:
	var _17: Dictionary = Enums.AutoLootConditionKind
	var _18: int = Enums.AutoLootRuleStatus.Active

	return [
		_o1b91d36f(Enums.AutoLootAction.Skip, _18, [
			_oc6ce560b(_17.Tag, ["#potions"]), 
			_oc6ce560b(_17.Killed, [Enums.AutoLootKill.Regular])
		]), 
		_o1b91d36f(Enums.AutoLootAction.Loot, _18, [
			_oc6ce560b(_17.Rarity, _o62604406), 
			_oc6ce560b(_17.Killed, [Enums.AutoLootKill.Boss])
		]), 
		_o1b91d36f(Enums.AutoLootAction.Loot, _18, [{"kind": _17.Value, "min": 5000, "max": OPEN}]), 
		_o1b91d36f(Enums.AutoLootAction.Loot, _18, [{"kind": _17.Odds, "one_in": 500}]), 
		_o1b91d36f(Enums.AutoLootAction.Loot, _18, [
			_oc6ce560b(_17.Tag, ["#equipment_helmets", "#equipment_chestplates"]), 
			_oc6ce560b(_17.Rarity, _o73bbab4d), 
			_oc6ce560b(_17.Skill, [Enums.Skills.Defense]), 
			{"kind": _17.Value, "min": 1000, "max": 49999}, 
			_oc6ce560b(_17.Killed, [Enums.AutoLootKill.Elite, Enums.AutoLootKill.Boss])
		]), 
		_o1b91d36f(Enums.AutoLootAction.Loot, Enums.AutoLootRuleStatus.NeedsTier, [
			_oc6ce560b(_17.Item, ["puresoul", "soul", "spirit"])
		])
	]


func _oe5c53c23() -> Array:
	var _19: Dictionary = Enums.AutoLootConditionKind
	var _20: int = Enums.AutoLootRuleStatus.Active

	return [
		_o1b91d36f(Enums.AutoLootAction.Skip, _20, [_oc6ce560b(_19.Tag, ["#logs"])]), 
		_o1b91d36f(Enums.AutoLootAction.Skip, _20, [_oc6ce560b(_19.Item, ["coal"])]), 
		_o1b91d36f(Enums.AutoLootAction.Loot, _20, [_oc6ce560b(_19.Tag, ["#equipment"])]), 
		_o1b91d36f(Enums.AutoLootAction.Loot, _20, [_oc6ce560b(_19.Tag, ["#pets"])]), 
		_o1b91d36f(Enums.AutoLootAction.Loot, Enums.AutoLootRuleStatus.Broken, [_oc6ce560b(_19.Item, [])])
	]


func _oe576bc20() -> Array:
	var _21: Dictionary = Enums.AutoLootOutcome

	return [
		["frozencrown", 1, _21.Looted, 1, "frostqueen"], 
		["frozencore", 1, _21.QuestProtected, _o2792ef48, "frostqueen"], 
		["gold", 132, _21.SkippedByDefault, _o2792ef48, "frostqueen"], 
		["soul", 87, _21.SkippedByDefault, _o2792ef48, "frostqueen"], 
		["potion_healing", 2, _21.SkippedByRule, 0, "goblin"], 
		["teacuppet", 1, _21.Looted, 3, "frog"], 
		["goblineye", 1, _21.Looted, 2, "goblinking"], 
		["roninhat", 1, _21.Looted, 1, "supreme_rabbit"], 
		["samuraisandals", 1, _21.NoSpace, 1, "supreme_rabbit"], 
		["hellkeeperhelm", 1, _21.Dead, _o2792ef48, "hellhound"], 
		["royalcrown", 1, _21.NotYours, _o2792ef48, "skeleton_king"], 
		["magmahelm", 1, _21.NoAccess, 1, "ogre_lord"], 
		["shardt3", 4, _21.OutOfRange, _o2792ef48, "darkwolf"], 
		["bluemoonstaff", 1, _21.Elsewhere, _o2792ef48, "icewizard"], 
		["souldragoncore", 1, _21.Looted, 1, "souldragon"], 
		["logssoul", 5, _21.Looted, 2, "souldragon"], 
		["puresoul", 24, _21.Looted, 1, "souldragon"], 
		["cheese", 3, _21.SkippedByDefault, _o2792ef48, "rat"]
	]


func _odda5a86c() -> Array:
	var _22: Dictionary = Enums.AutoLootOutcome

	return [
		["logssoul", 5, _22.SkippedByRule, 0, "souldragon"], 
		["etherealblade", 1, _22.Looted, 2, "souldragon"], 
		["coal", 50, _22.SkippedByRule, 1, "goblinking"], 
		["goblinkingcrown", 1, _22.Looted, 2, "goblinking"], 
		["teacuppet", 1, _22.Looted, 3, "frog"]
	]





func _o308b4996(_23: Object, _24: Array) -> void :
	for _25 in range(_24.size() - 1, -1, -1):
		var _26: Array = _24[_25]
		var _27: Dictionary = {"key": _26[0], "count": _26[1], "outcome": _26[2], "rule_index": _26[3]}

		_23.call("apply_result", {"mob": _26[4], "drops": [_27]})


func scroll_lists_to_end() -> void :
	var _28: Object = panel.get("auto_loot_section")

	for _29 in ["rules_scroll", "history_scroll"]:
		var _30: ScrollContainer = _28.get(_29)

		_30.scroll_vertical = int(_30.get_v_scroll_bar().max_value)


func _process(_31: float) -> bool:

	if panel == null:
		return false

	frames += 1


	if _ode010e77 and frames == _o84597665:
		scroll_lists_to_end()


	if frames < _o0fd70c40:
		return false

	var _32: String = ProjectSettings.globalize_path(_of786edd7)

	root.get_texture().get_image().save_png(_32)
	print("capture saved: ", _32)

	quit()

	return true

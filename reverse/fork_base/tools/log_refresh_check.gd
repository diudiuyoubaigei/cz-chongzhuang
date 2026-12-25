extends SceneTree

















var failures: int = 0
var utils: Node






const SECTIONS: Array[String] = [
	"overview", "statistics", "gathering", "crafting", "items", "enchantments", "sets", "fishing"
]


const _o0fd70c40: int = 12


const STAMP: int = 1756000000000





func run_check() -> void :
	var _0: Node = load("res://scenes/gui/gui.tscn").instantiate()

	root.add_child(_0)

	await settle()

	utils = root.get_node("Utils")

	var _1: Node = _0.collection_log

	for _2 in SECTIONS:
		_1.statistics = build_statistics(false)
		_1.select_rail_section(_2)

		await settle()

		var _3: String = _o95eff686(_1, _2)


		_1._o3dce6ff2(build_statistics(true))

		await settle()

		check(_3 != _o95eff686(_1, _2), "%s redraws when the statistics push lands" % _2)

	print("")
	print("%d failed" % failures)

	quit(1 if failures > 0 else 0)


func settle() -> void :
	for _4 in range(_o0fd70c40):
		await process_frame






func _o95eff686(_5: Node, _6: String) -> String:
	var _7: Dictionary = {
		"overview": _5._oc8274e11, "statistics": _5._o60a213e5, 
		"gathering": _5._of2fc9b53, "crafting": _5._o2a2ed834, 
		"items": _5._oa6d1c762, "enchantments": _5._ocdb7d34c, 
		"sets": _5._o9f2d700f, "fishing": _5._ob5c366dc
	}

	var _8: Array[String] = []

	collect(_7[_6], _8)

	return "|".join(_8)





func collect(_9: Node, _10: Array[String]) -> void :

	if _9.is_queued_for_deletion():
		return

	if _9 is Label or _9 is Button:
		_10.append(str(_9.text))


	if _9 is CanvasItem:
		_10.append(str((_9 as CanvasItem).modulate))

	for _11 in _9.get_children():
		collect(_11, _10)





func build_statistics(_12: bool) -> Dictionary:
	var _13: Dictionary = {
		"time_played": 0, "steps_taken": 0, "deaths": 0, "pvp_kills": 0, "pvp_deaths": 0, "created_at": 0, 
		"skills": {}, "resources": {}, "examines": [], "crafts": {}, "discoveries": {}, 
		"enchantments": {}, "sets": {}, "fish": {}
	}


	if not _12:
		return _13

	var _14: String = utils._o7344b4e1.keys()[0]
	var _15: String = _ob88a9f6b()

	_13.time_played = 3600
	_13.steps_taken = 1234
	_13.skills = {"mining": 7}
	_13.resources = {_o564d9be2(): 7}
	_13.examines = ["rat"]
	_13.crafts = {utils._o7344b4e1[_14].keys()[0]: 3}
	_13.discoveries = {_ofe9f25d5(): STAMP}
	_13.enchantments = {Enums.Enchantment.LifeSteal: 3}
	_13.sets = {utils.set_definitions.keys()[0]: STAMP}
	_13.fish = {_15: {"key": _15, "catches": 1, "heaviest": 500, "first": STAMP, "stage": 1, "target": 3}}

	return _13


func _o564d9be2() -> String:
	for _16 in utils.resource_definitions:
		var _17: Dictionary = utils.resource_definitions[_16]

		if _17.get("type", "") in ["tree", "rock", "fishspot", "bush"] and "item" in _17:
			return _16

	return ""


func _ofe9f25d5() -> String:
	for _18 in utils.item_definitions:
		if int(utils.item_definitions[_18].get("rarity", 0)) == Modules.ItemRarity.Common:
			return _18

	return ""


func _ob88a9f6b() -> String:
	for _19 in utils.item_definitions:
		var _20: Dictionary = utils.item_definitions[_19]

		if utils._o91e35d40(_20) and not _20.fish.get("secret", false):
			return _19

	return ""





func check(_21: bool, _22: String) -> void :
	if _21:
		print("  ok    %s" % _22)

		return

	failures += 1

	print("  FAIL  %s" % _22)

func _initialize() -> void :
	run_check.call_deferred()

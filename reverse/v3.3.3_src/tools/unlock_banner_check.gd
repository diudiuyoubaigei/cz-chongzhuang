extends SceneTree

















var failures: int = 0
var utils: Node





const _o8edaf9d6: String = "res://translations/translations.csv"



const _o7e49116c: Array = [
	[1.0, "#ffd76a"], [0.8, "#c9a0ff"], [0.6, "#7fd1ff"], [0.3, "#8bd9a0"], [0.1, "#d8d8d8"]
]





func run_check() -> void :
	var _0: Node = load("res://scenes/gui/gui.tscn").instantiate()

	root.add_child(_0)

	await process_frame
	await process_frame

	var _1: Dictionary = _o40c69efb()
	var _2: Node = _0.collection_log

	utils = root.get_node("Utils")

	_oac270ace(_1)

	for _3 in ["UNLOCK_ITEM", "UNLOCK_SET", "UNLOCK_PROGRESS", "UNLOCK_CATCHUP"]:
		check(_1.has(_3), "%s is in the translation table" % _3)

	_o048824a6(_2)

	await _o08c8a5bd(_0, _2)

	_od1756d9b(_0, _2)
	_of7e62a68(_2)

	print("")
	print("%d failed" % failures)

	quit(1 if failures > 0 else 0)


func _o048824a6(_4: Node) -> void :
	_4.statistics = {"sets": {}, "discoveries": {}}

	var _5: String = utils.set_definitions.keys()[0]
	var _6: String = utils.item_definitions.keys()[0]

	_4._offaca9fd({"kind": Modules.CollectionUnlock.Set, "key": _5, "at": 1756000000000})
	_4._offaca9fd({"kind": Modules.CollectionUnlock.Item, "key": _6, "at": 1756000000000})

	check(_5 in _4.statistics.sets, "a set unlock is recorded")
	check(_6 in _4.statistics.discoveries, "an item unlock is recorded")


	var _7: int = _4.statistics.sets.size()

	_4._offaca9fd({"kind": Modules.CollectionUnlock.Set, "key": _5, "at": 1756000000000})

	check(_4.statistics.sets.size() == _7, "a repeat unlock changes nothing")



func _o08c8a5bd(_8: Node, _9: Node) -> void :
	_9.statistics = {"sets": {}, "discoveries": {}}

	var _10: String = "scarab"
	var _11: String = utils._o7ac35a1f(_10).get("name", _10)

	_9.statistics.sets[_10] = 1756000000000

	var _12: Dictionary = _9._o0ce7a392(Modules.CollectionUnlock.Set, _10)

	check(String(_12.headline).contains(_11), "the headline names the set (%s)" % _12.headline)
	check(_12.progress == Vector2i(1, utils.set_definitions.size()), 
		"the progress counts the category (%s)" % _12.progress)
	check(_ocfe2d922(_12.headline), "nothing is left to fill in (%s)" % _12.headline)


	var _13: String = utils.item_definitions.keys()[0]

	_9.statistics.discoveries[_13] = 1756000000000

	var _14: Dictionary = _9._o0ce7a392(Modules.CollectionUnlock.Item, _13)

	check(_ocfe2d922(_14.headline), "an item unlock reads as text (%s)" % _14.headline)
	check(_14.category != _12.category, "and counts its own category (%s)" % _14.category)




	_8.handle_volatile_banner(
		_9._o15c7083d(_12.headline, _12.category, _12.progress), 
		_9._o58689dbc(_12.progress), 1)

	await process_frame

	var _15: RichTextLabel = _8.volatile_banner

	check(_15 != null, "the interface raised it")

	if _15 == null:
		return

	var _16: String = _15.get_parsed_text()
	var _17: PackedStringArray = _16.split("\n")

	check(_17.size() == 2, "the banner is a headline over a tally (%d lines)" % _17.size())
	check(_17[0].contains(_11), "the drawn headline names the set (%s)" % _17[0])
	check(_17[1].contains("1 / %d" % utils.set_definitions.size()), 
		"the line under it counts the progress (%s)" % _17[1])
	check(_ocfe2d922(_16), "the drawn banner has nothing left to fill in")
	check( not _16.contains(_9._o58689dbc(_12.progress)), 
		"the colour is markup rather than text the player has to read")






func _od1756d9b(_18: Node, _19: Node) -> void :
	_19.statistics = {"sets": {}, "discoveries": {}}

	for _20 in utils.item_definitions.keys().slice(0, 40):
		_19.statistics.discoveries[_20] = 1756000000000

	var _21: Vector2i = _19._odd83eb8a()
	var _22: String = _19._o15c7083d(tr("UNLOCK_CATCHUP"), tr("ITEMS_SECTION"), _21)
	var _23: PackedStringArray = _22.split("\n")

	check(_23.size() == 2, "the sweep reads as a headline over a tally (%d lines)" % _23.size())
	check(_ocfe2d922(_22), "nothing is left to fill in (%s)" % _22.replace("\n", " / "))
	check(_23[1].contains("%d / %d" % [_21.x, _21.y]), 
		"the tally counts every item the sweep found (%s)" % _23[1])


	var _24: Control = _18.volatile_banner

	_19._o7a0f3999({"found": 0})

	check(_18.volatile_banner == _24, "a sweep that found nothing raises no banner")


func _of7e62a68(_25: Node) -> void :
	for _26 in _o7e49116c:

		var _27: Vector2i = Vector2i(int(_26[0] * 100.0), 100)
		var _28: String = _25._o58689dbc(_27)

		check(_28 == _26[1], "%d%% reads %s (%s)" % [_27.x, _26[1], _28])

	check(_25._o58689dbc(Vector2i(0, 0)) == _25._o72eec757, 
		"an empty category does not divide by zero")


func _ocfe2d922(_29: String) -> bool:
	return not _29.contains("%s") and not _29.contains("%d")


func _oac270ace(_30: Dictionary) -> void :
	var _31: Translation = Translation.new()

	_31.locale = "en"

	for _32 in _30:
		if not String(_32).is_empty():
			_31.add_message(_32, _30[_32])

	TranslationServer.add_translation(_31)
	TranslationServer.set_locale("en")


func _o40c69efb() -> Dictionary:
	var _33: Dictionary = {}
	var _34: FileAccess = FileAccess.open(_o8edaf9d6, FileAccess.READ)

	while not _34.eof_reached():
		var _35: PackedStringArray = _34.get_csv_line()

		if _35.size() > 1:
			_33[_35[0]] = _35[1]

	_34.close()

	return _33

func check(_36: bool, _37: String) -> void :
	if _36:
		print("  ok    %s" % _37)

		return

	failures += 1

	print("  FAIL  %s" % _37)

func _initialize() -> void :
	run_check.call_deferred()

extends SceneTree






















var failures: int = 0



var utils: Node





const _o8edaf9d6: String = "res://translations/translations.csv"


const _of240faac: float = 52.0



const _o90248180: Array[String] = ["%s", "%d"]






const _of7d4f692: Dictionary = {
	"scarab": [["20%", ""]], 
	"corruptedruby": [["2.5%", ""]], 
	"ethereal": [["+2 tiles", ""], ["-40%", ""]], 
	"colossal": [["Immune", ""], ["+10%", ""], ["-10%", ""]], 
	"arjunablessed": [["20%", "Spells below level 70 only"]], 
	"foxgargoyle": [["10%", "Pool: Burning, Freezing, Stunned, Terror, Poison"]], 
	"ruby": [["", ""]]
}





func run_check() -> void :
	var _0: Control = Control.new()

	root.add_child(_0)
	_0.set_anchors_preset(Control.PRESET_FULL_RECT, true)

	var _1: Node = load("res://scenes/gui/elements/collection_log.tscn").instantiate()

	_0.add_child(_1)

	await process_frame
	await process_frame

	var _2: Dictionary = _o40c69efb()

	utils = root.get_node("Utils")

	_oac270ace(_2)



	var _3: Dictionary = {}

	for _4 in _of7d4f692:
		_3[_4] = 1756000000000

	_1.statistics = {"sets": _3, "discoveries": {}}

	_1.select_rail_section("sets")

	await process_frame

	_o2f7b1fb3(_1, _2)
	_o42634a76(_1, _2)

	await _o38d328dd(_1, _2)

	for _5 in ["SET_EFFECTS", "SET_SECTION_NOTE", "SET_LOCKED", "SET_PIECE_COUNT", 
			"SET_EFFECT_IMMUNE", "SET_EFFECT_TILES", "SET_EFFECT_BELOW_LEVEL", "SET_EFFECT_POOL"]:
		check(_2.has(_5), "%s is in the translation table" % _5)

	print("")
	print("%d failed" % failures)

	quit(1 if failures > 0 else 0)


func _o2f7b1fb3(_6: Node, _7: Dictionary) -> void :
	var _8: Dictionary = {}

	for _9 in _6._obd8ec2fb:
		check(_7.has(_9[0]), "%s is in the translation table" % _9[0])

		for _10 in _9[1]:
			check( not _8.has(_10), "%s is named by one group only" % _10)
			check(utils.set_definitions.has(_10), "%s is a set the data ships" % _10)

			_8[_10] = true

	for _11 in utils.set_definitions:
		check(_8.has(_11), "%s is named by a group" % _11)


func _o42634a76(_12: Node, _13: Dictionary) -> void :
	var _14: Array = _12._oae0b7e2e.find_children("*", "SetRow", true, false)

	check(_14.size() == utils.set_definitions.size(), 
		"a row per set (%d of %d)" % [_14.size(), utils.set_definitions.size()])

	for _15 in _14:
		var _16: Array = _15.effects.get_children()

		check(_15.icon.texture != null, "%s has an icon" % _15.key)

		if not _of7d4f692.has(_15.key):

			check(_15.name_label.text == "???", "%s keeps its name back" % _15.key)
			check(_16.is_empty(), "%s keeps its effects back" % _15.key)

			continue

		var _17: Array = _of7d4f692[_15.key]

		check(_15.name_label.text == utils._o7ac35a1f(_15.key).get("name", ""), 
			"%s reads as itself (%s)" % [_15.key, _15.name_label.text])
		check(_15._o65ab7e50.text == "4 pieces", 
			"%s counts its pieces (%s)" % [_15.key, _15._o65ab7e50.text])
		check(_16.size() == _17.size(), 
			"%s lists %d effects (%d)" % [_15.key, _17.size(), _16.size()])

		for _18 in mini(_16.size(), _17.size()):
			check_line(_15.key, _16[_18], _17[_18], _13)

	_odb2afe3b(_13)







func check_line(_19: String, _20: Node, _21: Array, _22: Dictionary) -> void :
	var _23: String = String(_20.type).to_upper()

	for _24 in ["SET_EFFECT_NAME_", "SET_EFFECT_DESC_"]:
		check(_22.has(_24 + _23), "%s is in the translation table" % (_24 + _23))

	check(_20.value_label.text == _21[0], 
		"%s %s reads %s (%s)" % [_19, _20.type, _21[0], _20.value_label.text])
	check(_20._oa873069f.text == _21[1], 
		"%s %s footnote reads %s (%s)" % [_19, _20.type, _21[1], _20._oa873069f.text])


	check(_20.value_label.visible == ( not _21[0].is_empty()), 
		"%s %s shows its figure only when it has one" % [_19, _20.type])
	check(_20._oa873069f.visible == ( not _21[1].is_empty()), 
		"%s %s shows its footnote only when it has one" % [_19, _20.type])


	check(_ocfe2d922(_20.name_label.text), "%s names itself (%s)" % [_20.type, _20.name_label.text])
	check(_ocfe2d922(_20.description_label.text), "%s describes itself" % _20.type)



func _odb2afe3b(_25: Dictionary) -> void :
	var _26: Dictionary = {}

	for _27 in utils.set_definitions:
		for _28 in utils.set_definitions[_27].get("effects", []):
			_26[String(_28.get("type", "")).to_upper()] = true

	for _29 in _26:
		for _30 in ["SET_EFFECT_NAME_", "SET_EFFECT_DESC_"]:
			check(_25.has(_30 + _29), "%s is in the translation table" % (_30 + _29))



func _o38d328dd(_31: Node, _32: Dictionary) -> void :
	check(_32.has("ITEMS_DETAIL"), "ITEMS_DETAIL is in the translation table")


	var _33: String = utils.item_definitions.keys()[0]

	_31.statistics = {
		"sets": {}, 
		"discoveries": {_33: (Time.get_unix_time_from_system() - 47000000) * 1000}
	}

	_31.select_rail_section("items")

	await process_frame
	await process_frame

	var _34: Array = _31._oe88a610b.find_children("*", "DropSlot", true, false)

	check( not _34.is_empty(), "the grid built slots")

	for _35 in _34:
		if not _35._od61b0b7d.visible:
			continue



		var _36: Label = _35._od61b0b7d
		var _37: Font = _36.get_theme_font("font")
		var _38: float = _37.get_string_size(_36.text, HORIZONTAL_ALIGNMENT_LEFT, -1.0, 
			_36.get_theme_font_size("font_size")).x

		check(_38 <= _of240faac, 
			"the caption fits the column (%s is %.0f px)" % [_36.text, _38])


	_31._o715b2dc6(_33)

	check(_31.items_detail.text.contains(_31._o62585026(_31.statistics.discoveries[_33])), 
		"the detail line carries the date (%s)" % _31.items_detail.text)
	check(_ocfe2d922(_31.items_detail.text), "the detail line has nothing left to fill in")

	_31._o715b2dc6("nothing_here")

	check(_31.items_detail.text == tr("ITEMS_UNKNOWN"), "an undiscovered slot gives nothing away")





func _oac270ace(_39: Dictionary) -> void :
	var _40: Translation = Translation.new()

	_40.locale = "en"

	for _41 in _39:

		if not String(_41).is_empty():
			_40.add_message(_41, _39[_41])

	TranslationServer.add_translation(_40)
	TranslationServer.set_locale("en")



func _o40c69efb() -> Dictionary:
	var _42: Dictionary = {}
	var _43: FileAccess = FileAccess.open(_o8edaf9d6, FileAccess.READ)

	while not _43.eof_reached():
		var _44: PackedStringArray = _43.get_csv_line()

		if _44.size() > 1:
			_42[_44[0]] = _44[1]

	_43.close()

	return _42


func _ocfe2d922(_45: String) -> bool:
	for _46 in _o90248180:
		if _45.contains(_46):
			return false

	return true

func check(_47: bool, _48: String) -> void :
	if _47:
		print("  ok    %s" % _48)

		return

	failures += 1

	print("  FAIL  %s" % _48)

func _initialize() -> void :
	run_check.call_deferred()

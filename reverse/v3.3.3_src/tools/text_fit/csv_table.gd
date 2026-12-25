extends RefCounted









var locales: Array[String] = []


var values: Dictionary = {}


var domains: Dictionary = {}


var reverse: Dictionary = {}






const _o1af9587b: Array[String] = [
	"achievements", "crafting", "descriptions", "housing_names", "misc", "npcs", "quests", "translations"
]






func _oaea2d05e() -> void :
	for _0 in _o1af9587b:
		load_domain(_0)




func load_domain(_1: String) -> void :
	var _2: FileAccess = FileAccess.open("res://translations/%s.csv" % _1, FileAccess.READ)


	if _2 == null:
		push_warning("text_fit: no CSV for %s" % _1)
		return

	var _3: PackedStringArray = _2.get_csv_line()


	if locales.is_empty():
		for _4 in range(1, _3.size()):
			locales.append(_3[_4])

	while not _2.eof_reached():
		var _5: PackedStringArray = _2.get_csv_line()


		if _5.size() < 2 or _5[0].is_empty():
			continue

		var _6: Dictionary = {}

		for _7 in range(1, mini(_5.size(), _3.size())):
			_6[_3[_7]] = _5[_7]

		values[_5[0]] = _6
		domains[_5[0]] = _1





func has_key(_8: String) -> bool:
	return values.has(_8)






func _o021a56b9(_9: String, _10: String) -> String:
	if not values.has(_9):
		return ""

	return values[_9].get(_10, "")






func _oc425a1e7(_11: String, _12: String) -> String:
	if not reverse.has(_12):
		build_reverse(_12)

	return reverse[_12].get(_11, "")




func build_reverse(_13: String) -> void :
	var _14: Dictionary = {}

	for _15 in values:
		var _16: String = values[_15].get(_13, "")


		if _16.length() > 2 and not _14.has(_16):
			_14[_16] = _15

	reverse[_13] = _14

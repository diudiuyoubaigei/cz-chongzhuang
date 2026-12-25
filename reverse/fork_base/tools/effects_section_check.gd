extends SceneTree














const _o8edaf9d6: String = "res://translations/translations.csv"





func run_check() -> void :
	var _0: Control = Control.new()

	root.add_child(_0)
	_0.set_anchors_preset(Control.PRESET_FULL_RECT, true)

	var _1: Node = load("res://scenes/gui/elements/collection_log.tscn").instantiate()

	_0.add_child(_1)

	await process_frame
	await process_frame

	_1.select_rail_section("effects")

	await process_frame

	var _2: Dictionary = _o40c69efb()



	var _3: Array = root.get_node("Modules").Effects.keys()
	var _4: Array = _1._o7f717dc3.find_children("*", "EffectRow", true, false)
	var _5: int = 0

	print("%d rows built from %d groups" % [_4.size(), _1._o6a9eb824.size()])

	for _6 in _4:
		var _7: String = String(_3[_6.ordinal]).to_upper()

		if _6.icon.texture == null:
			_5 += 1

			print("  FAIL  %s has no icon" % _7)

		for _8 in ["EFFECT_NAME_", "EFFECT_DESC_"]:
			if not _2.has(_8 + _7):
				_5 += 1

				print("  FAIL  %s missing from translations.csv" % (_8 + _7))

	for _9 in _1._o6a9eb824:
		if not _2.has(_9[0]):
			_5 += 1

			print("  FAIL  %s missing from translations.csv" % _9[0])

	for _10 in ["STATUS_EFFECTS", "EFFECT_SECTION_NOTE"]:
		if not _2.has(_10):
			_5 += 1

			print("  FAIL  %s missing from translations.csv" % _10)

	print("")
	print("%d rows, %d problems" % [_4.size(), _5])

	quit(1 if _5 > 0 else 0)



func _o40c69efb() -> Dictionary:
	var _11: Dictionary = {}
	var _12: FileAccess = FileAccess.open(_o8edaf9d6, FileAccess.READ)

	while not _12.eof_reached():
		var _13: PackedStringArray = _12.get_csv_line()

		if _13.size() > 1:
			_11[_13[0]] = _13.size()

	_12.close()

	return _11

func _initialize() -> void :
	run_check.call_deferred()

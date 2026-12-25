extends SceneTree









func _init() -> void :
	process_frame.connect(run, CONNECT_ONE_SHOT)

func run() -> void :
	for _0 in OS.get_cmdline_user_args():
		report(_0)

	quit(0)


func report(_1: String) -> void :
	var _2: PackedScene = load(_1) as PackedScene

	if not _2:
		print("NOT A SCENE  " + _1)
		return

	var _3: Node = _2.instantiate()

	root.add_child(_3)



	if not _3.has_method("discover_overlays"):
		print("%-46s not a Menu" % _1.get_file())
		_3.queue_free()
		return

	_3.discover_overlays()
	_3.discover_tab_rail()

	var _4: PackedStringArray = []

	for _5 in _3.back_overlays:
		_4.append(_5.name)

	var _6: String = _3.tab_rail.name if is_instance_valid(_3.tab_rail) else "-"



	_3.show()



	var _7: Node = root.get_node_or_null("/root/UIManager")

	_7.prepare_focus(_3)

	var _8: Control = _3.focus_entry

	if not is_instance_valid(_8):
		_8 = _7._o1b24f247(_3)

	var _9: String = "declared" if is_instance_valid(_3.focus_entry) else "fallback"
	var _10: String = str(_8.name) if is_instance_valid(_8) else "NOTHING"

	print("%-30s %-9s seed=%-26s rail=%-12s overlays=%d" % [
		_1.get_file(), _9, _10, _6, _3.back_overlays.size()
	])

	_3.queue_free()

extends SceneTree









func _init() -> void :
	process_frame.connect(run, CONNECT_ONE_SHOT)

func run() -> void :
	var _0: PackedStringArray = OS.get_cmdline_user_args()

	if _0.is_empty():
		_0 = PackedStringArray(["settings"])

	var _1: Node = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate()

	root.add_child(_1)

	var _2: Node = root.get_node_or_null("/root/UIManager")

	for _3 in _0:
		var _4: Node = _2.screens.get(_3, null)

		if not is_instance_valid(_4):
			print("%s: not registered" % _3)
			continue

		_4.show()
		_2.begin_focus_session(_3)

		await process_frame
		await process_frame

		var _5: PackedStringArray = []
		var _6: PackedStringArray = []
		var _7: Dictionary = {}
		var _8: Control = get_root().gui_get_focus_owner()

		if not is_instance_valid(_8):
			_8 = _2._o1b24f247(_4)

			if is_instance_valid(_8):
				_8.grab_focus()


		for _9 in 400:
			if not is_instance_valid(_8) or _7.has(_8.get_instance_id()):
				break

			_7[_8.get_instance_id()] = true

			if _4.is_ancestor_of(_8) or _8 == _4:
				_5.append(_8.name)
			elif not _oe248b18f(_2, _3, _8):
				_6.append(String(_8.get_path()).replace("/root/GUI/Control/", ""))

			_8 = _8.find_next_valid_focus()

		print("%-20s reachable=%d  leaked=%d" % [_3, _5.size(), _6.size()])

		for _10 in _6:
			print("        LEAK  " + _10)

		_2.end_focus_session()

	quit(0)


func _oe248b18f(_11: Node, _12: String, _13: Control) -> bool:
	for _14 in _11._ofe954065(_12):
		if _14 == _13 or _14.is_ancestor_of(_13):
			return true


	for _15 in _11.focus_extras:
		if _15 == _13 or _15.is_ancestor_of(_13):
			return true

	return false

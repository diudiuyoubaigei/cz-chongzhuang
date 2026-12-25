extends SceneTree



















const _o599f1482: Array[Side] = [SIDE_LEFT, SIDE_TOP, SIDE_RIGHT, SIDE_BOTTOM]





func _init() -> void :
	process_frame.connect(run, CONNECT_ONE_SHOT)

func run() -> void :
	var _0: Node = root.get_node_or_null("/root/UIManager")
	var _1: PackedStringArray = OS.get_cmdline_user_args()

	if not _1.is_empty() and _1[0] == "gui":
		await _oce76ec52(_0, _1.slice(1))
		quit(0)

		return

	for _2 in _1:
		var _3: PackedScene = load(_2) as PackedScene

		if not _3:
			continue

		var _4: Node = _3.instantiate()

		if not _4.has_method("discover_tab_rail"):
			_4.free()
			continue

		var _5: Control = Control.new()

		_5.size = Vector2(1280, 720)
		root.add_child(_5)
		_5.add_child(_4)
		_4.show()

		await process_frame
		await process_frame

		_0.prepare_focus(_4)
		_4.discover_overlays()
		_4.discover_tab_rail()

		report(_0, _4, _2.get_file())

		_5.queue_free()

		await process_frame

	quit(0)


func _oce76ec52(_6: Node, _7: PackedStringArray) -> void :
	var _8: Node = root.get_node_or_null("/root/InputDeviceManager")
	var _9: Node = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate()

	root.add_child(_9)

	_8.device = _8.Device.PAD

	await process_frame
	await process_frame

	for _10 in _7:
		var _11: Control = _6._ocbc7a7da(_10)

		if not is_instance_valid(_11):
			print("%s: not registered" % _10)

			continue

		_11.show()


		for _12 in 3:
			await process_frame

		report(_6, _11, _10, get_root().gui_get_focus_owner())

		_11.hide()

		await process_frame




func report(_13: Node, _14: Control, _15: String, _16: Control = null) -> void :
	var _17: Control = _14.tab_rail
	var _18: Array[Control] = []
	var _19: Dictionary = {}

	for _20 in _14.find_children("*", "Control", true, false):
		var _21: Control = _20 as Control

		if not _21.is_visible_in_tree() or _21.get_focus_mode_with_override() != Control.FOCUS_ALL:
			continue

		_18.append(_21)
		_19[_21] = _o4ea3eae8(_13, _17, _21)

	var _22: Control = _16 if is_instance_valid(_16) else _13._o1b24f247(_14)
	var _23: Dictionary = walk(_22)
	var _24: Dictionary = {"header": 0, "rail": 0, "content": 0}
	var _25: Dictionary = {"header": 0, "rail": 0, "content": 0}
	var _26: PackedStringArray = []

	for _27 in _18:
		var _28: String = _19[_27]

		_24[_28] += 1

		if _23.has(_27):
			_25[_28] += 1
		elif _26.size() < 6:
			_26.append("%s(%s)" % [_27.name, _28])

	print("%-28s seed=%-22s %-8s header=%d/%d rail=%d/%d content=%d/%d %s" % [
		_15, str(_22.name) if _22 else "NOTHING", _19.get(_22, "-"), 
		_25.header, _24.header, _25.rail, _24.rail, _25.content, _24.content, 
		crossings(_19, _18)
	])

	for _29 in _26:
		print("        UNREACHED  " + _29)


func _o4ea3eae8(_30: Node, _31: Control, _32: Control) -> String:
	if _30._od7f97152(_32):
		return "header"

	if is_instance_valid(_31) and (_31 == _32 or _31.is_ancestor_of(_32)):
		return "rail"

	return "content"


func walk(_33: Control) -> Dictionary:
	var _34: Dictionary = {}
	var _35: Array[Control] = []

	if not is_instance_valid(_33):
		return _34

	_35.append(_33)
	_34[_33] = true

	while not _35.is_empty():
		var _36: Control = _35.pop_front()

		for _37 in _o599f1482:
			var _38: Control = _36.find_valid_focus_neighbor(_37)

			if is_instance_valid(_38) and not _34.has(_38):
				_34[_38] = true
				_35.append(_38)

	return _34


func crossings(_39: Dictionary, _40: Array[Control]) -> String:
	var _41: PackedStringArray = []

	for _42 in ["header", "rail", "content"]:
		for _43 in ["header", "rail", "content"]:
			if _42 == _43:
				continue

			var _44: bool = false
			var _45: bool = false

			for _46 in _40:
				if _39[_46] != _42:
					continue

				_45 = true

				for _47 in walk(_46).keys():
					if _39.get(_47, "") == _43:
						_44 = true
						break

				if _44:
					break

			if _45 and _39.values().has(_43):
				_41.append("%s>%s=%s" % [_42[0], _43[0], "y" if _44 else "NO"])

	return " ".join(_41)

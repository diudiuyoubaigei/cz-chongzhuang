extends SceneTree









func _init() -> void :
	process_frame.connect(run, CONNECT_ONE_SHOT)

func run() -> void :
	var _0: Node = root.get_node_or_null("/root/UIManager")

	for _1 in OS.get_cmdline_user_args():
		var _2: PackedScene = load(_1) as PackedScene

		if not _2:
			continue

		var _3: Node = _2.instantiate()

		root.add_child(_3)

		if not _3.has_method("discover_tab_rail"):
			_3.queue_free()
			continue

		_3.show()


		_3.size = Vector2(960, 540)

		await process_frame
		await process_frame

		_0.prepare_focus(_3)
		_3.discover_tab_rail()

		var _4: String = "yes" if _3.find_child("Header", true, false) else "-"
		var _5: Control = _3.tab_rail
		var _6: String = str(_5.name) if is_instance_valid(_5) else "-"
		var _7: String = "-"
		var _8: String = "-"

		if is_instance_valid(_5):
			_7 = "column" if _3._oe20c2d32() else "row"



			var _9: int = SIDE_RIGHT if _7 == "column" else SIDE_BOTTOM
			var _10: int = SIDE_LEFT if _7 == "column" else SIDE_TOP
			var _11: int = 0

			for _12 in _5.get_children():
				if not _12 is BaseButton:
					continue

				if not _12.get_focus_neighbor(_9).is_empty() or not _12.get_focus_neighbor(_10).is_empty():
					_11 += 1

			_8 = "yes(%d)" % _11 if _11 > 0 else "NO"

		print("%-30s header=%-4s rail=%-16s %-7s cross-routed=%s" % [
			_1.get_file(), _4, _6, _7, _8
		])

		_3.queue_free()

	quit(0)

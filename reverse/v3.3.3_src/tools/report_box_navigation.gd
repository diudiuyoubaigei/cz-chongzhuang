extends SceneTree








func _init() -> void :
	process_frame.connect(run, CONNECT_ONE_SHOT)

func run() -> void :
	var _0: Node = root.get_node_or_null("/root/UIManager")
	var _1: int = 0
	var _2: int = 0

	for _3 in OS.get_cmdline_user_args():
		var _4: PackedScene = load(_3) as PackedScene

		if not _4:
			continue

		var _5: Node = _4.instantiate()

		root.add_child(_5)

		if not _5.has_method("discover_overlays"):
			_5.queue_free()
			continue

		_5.show()
		_0.prepare_focus(_5)

		var _6: int = 0
		var _7: int = 0
		var _8: int = 0

		for _9 in _5.find_children("*", "BoxContainer", true, false):
			var _10: Array = []

			for _11 in _9.get_children():
				if _11 is Control and _0._o24f3a89a(_11):
					_10.append(_11)

			if _10.size() < 2:
				continue

			_6 += 1

			var _12: int = SIDE_TOP if _9.vertical else SIDE_LEFT
			var _13: int = SIDE_BOTTOM if _9.vertical else SIDE_RIGHT

			if not _10[0].get_focus_neighbor(_13).is_empty():
				_7 += 1


			if not _10[0].get_focus_neighbor(_12).is_empty():
				_8 += 1

			if not _10[_10.size() - 1].get_focus_neighbor(_13).is_empty():
				_8 += 1

		_1 += _6
		_2 += _7

		print("%-32s boxes=%-4d chained=%-4d closed-loops=%d" % [_3.get_file(), _6, _7, _8])

		_5.queue_free()

	print("\ntotal multi-item boxes: %d, chained: %d" % [_1, _2])

	quit(0)

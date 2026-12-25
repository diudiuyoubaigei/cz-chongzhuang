extends SceneTree








func _init() -> void :


	process_frame.connect(run, CONNECT_ONE_SHOT)


func run() -> void :
	var _0: PackedStringArray = []

	for _1 in OS.get_cmdline_user_args():
		_0.append(_1)

	if _0.is_empty():
		print("usage: -s tools/validate_scene.gd -- <scene> [scene ...]")
		quit(2)
		return

	var _2: int = 0

	for _3 in _0:
		if not ResourceLoader.exists(_3):
			print("MISSING  " + _3)
			_2 += 1
			continue

		var _4: PackedScene = load(_3) as PackedScene

		if not _4:
			print("NOT A SCENE  " + _3)
			_2 += 1
			continue

		var _5: Node = _4.instantiate()

		if not _5:
			print("INSTANTIATE FAILED  " + _3)
			_2 += 1
			continue

		root.add_child(_5)

		print("OK  %s  (%d nodes)" % [_3, _odc7a6d1b(_5)])

		_5.queue_free()

	quit(1 if _2 > 0 else 0)


func _odc7a6d1b(_6: Node) -> int:
	var _7: int = 1

	for _8 in _6.get_children():
		_7 += _odc7a6d1b(_8)

	return _7

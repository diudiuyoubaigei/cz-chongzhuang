extends SceneTree














const _o7b595b6c: Array[String] = [
	"res://images/sprites/player/_ctest_astc/", 
	"res://images/sprites/player/_ctest_etc2/", 
]






func _init() -> void :
	await process_frame

	for _0 in _o7b595b6c:
		print("BENCH === %s ===" % _0)

		var _1: DirAccess = DirAccess.open(_0)

		if _1 == null:
			print("BENCH   directory missing -- was it imported?")
			continue

		_1.list_dir_begin()

		var _2: String = _1.get_next()

		while _2 != "":
			if not _1.current_is_dir() and _2.ends_with(".png"):
				compare(_0 + _2)

			_2 = _1.get_next()

		_1.list_dir_end()

	quit()


func compare(_3: String) -> void :
	var _4: Texture2D = load(_3)

	if _4 == null:
		print("BENCH   %s -- FAILED TO LOAD" % _3.get_file())
		return

	var _5: Image = _4.get_image()

	if _5 == null:
		print("BENCH   %s -- no image data" % _3.get_file())
		return

	var _6: String = str(_5.get_format())


	if _5.is_compressed():
		if _5.decompress() != OK:
			print("BENCH   %s -- could not decompress (format %s)" % [_3.get_file(), _6])
			return


	var _7: Image = Image.new()

	if _7.load(ProjectSettings.globalize_path(_3)) != OK:
		print("BENCH   %s -- could not read source" % _3.get_file())
		return

	if _7.get_size() != _5.get_size():
		print("BENCH   %s -- size mismatch %v vs %v" % [_3.get_file(), _7.get_size(), _5.get_size()])
		return

	var _8: int = _7.get_width()
	var _9: int = _7.get_height()

	var _10: int = 0
	var _11: int = 0
	var _12: int = 0

	var _13: int = 0
	var _14: int = 0
	var _15: int = 0

	for _16 in range(_9):
		for _17 in range(_8):
			var _18: Color = _7.get_pixel(_17, _16)
			var _19: Color = _5.get_pixel(_17, _16)

			var _20: int = int(round(_18.a * 255.0))
			var _21: int = int(round(_19.a * 255.0))

			_14 = maxi(_14, absi(_20 - _21))



			if (_20 > 127) != (_21 > 127):
				_13 += 1


			if _20 > 127:
				_12 += 1

				var _22: int = absi(int(round(_18.r * 255.0)) - int(round(_19.r * 255.0)))
				var _23: int = absi(int(round(_18.g * 255.0)) - int(round(_19.g * 255.0)))
				var _24: int = absi(int(round(_18.b * 255.0)) - int(round(_19.b * 255.0)))
				var _25: int = maxi(_22, maxi(_23, _24))

				_10 = maxi(_10, _25)
				_11 += _25

				if _25 == 0:
					_15 += 1

	var _26: float = float(_11) / maxf(1.0, float(_12))
	var _27: float = 100.0 * float(_15) / maxf(1.0, float(_12))

	print("BENCH   %-22s %4dx%-4d opaque=%5d  max_rgb=%3d  mean_rgb=%5.2f  exact=%5.1f%%  alpha_flips=%4d  max_alpha=%3d"
		%[_3.get_file(), _8, _9, _12, _10, _26, 
			_27, _13, _14])

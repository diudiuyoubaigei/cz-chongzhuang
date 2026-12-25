extends SceneTree












const _o26237f68: Dictionary = {
	"hair_10_blonde": "res://images/sprites/player/hair/hair_10_blonde.png", 
	"eyes_1_blue": "res://images/sprites/player/eyes/eyes_1_blue.png", 
	"black_1": "res://images/sprites/player/bases/black_1.png", 
}






func _init() -> void :
	await process_frame

	var _0: DirAccess = DirAccess.open("res://.godot/imported")

	if _0 == null:
		print("BENCH cannot open imported directory")
		quit()
		return


	var _1: Dictionary = {}

	_0.list_dir_begin()

	var _2: String = _0.get_next()

	while _2 != "":
		if _2.ends_with(".ctex"):
			for _3 in _o26237f68:
				if _2.begins_with(_3 + ".png-"):
					var _4: String = "lossless"

					for _5 in ["astc", "etc2", "bptc", "s3tc"]:
						if _2.contains("." + _5 + "."):
							_4 = _5

					if not _1.has(_3):
						_1[_3] = {}

					_1[_3][_4] = "res://.godot/imported/" + _2

		_2 = _0.get_next()

	_0.list_dir_end()

	for _6 in _o26237f68:
		print("BENCH === %s ===" % _6)

		var _7: Image = Image.new()

		if _7.load(ProjectSettings.globalize_path(_o26237f68[_6])) != OK:
			print("BENCH   source unreadable")
			continue

		for _8 in ["lossless", "astc", "etc2", "bptc", "s3tc"]:
			if _1.has(_6) and _1[_6].has(_8):
				measure(_8, _1[_6][_8], _7)

	quit()


func measure(_9: String, _10: String, _11: Image) -> void :
	var _12: Texture2D = ResourceLoader.load(_10, "Texture2D", ResourceLoader.CACHE_MODE_IGNORE)

	if _12 == null:
		print("BENCH   %-9s could not load" % _9)
		return

	var _13: Image = _12.get_image()

	if _13 == null:
		print("BENCH   %-9s no image data" % _9)
		return

	var _14: int = _13.get_format()

	if _13.is_compressed() and _13.decompress() != OK:
		print("BENCH   %-9s could not decompress (format %d)" % [_9, _14])
		return

	if _13.get_size() != _11.get_size():
		print("BENCH   %-9s size mismatch" % _9)
		return

	var _15: int = 0
	var _16: int = 0
	var _17: int = 0
	var _18: int = 0
	var _19: int = 0
	var _20: int = 0

	for _21 in range(_11.get_height()):
		for _22 in range(_11.get_width()):
			var _23: Color = _11.get_pixel(_22, _21)
			var _24: Color = _13.get_pixel(_22, _21)

			var _25: int = int(round(_23.a * 255.0))
			var _26: int = int(round(_24.a * 255.0))

			_20 = maxi(_20, absi(_25 - _26))

			if (_25 > 127) != (_26 > 127):
				_19 += 1

			if _25 > 127:
				_17 += 1

				var _27: int = maxi(
					absi(int(round(_23.r * 255.0)) - int(round(_24.r * 255.0))), 
					maxi(absi(int(round(_23.g * 255.0)) - int(round(_24.g * 255.0))), 
						absi(int(round(_23.b * 255.0)) - int(round(_24.b * 255.0)))))

				_15 = maxi(_15, _27)
				_16 += _27

				if _27 == 0:
					_18 += 1

	print("BENCH   %-9s fmt=%2d  max_rgb=%3d  mean_rgb=%5.2f  exact=%5.1f%%  alpha_flips=%3d  max_alpha=%3d"
		%[_9, _14, _15, float(_16) / maxf(1.0, float(_17)), 
			100.0 * float(_18) / maxf(1.0, float(_17)), _19, _20])

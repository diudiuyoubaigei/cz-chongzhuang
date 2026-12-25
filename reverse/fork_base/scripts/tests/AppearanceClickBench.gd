extends SceneTree












func _init() -> void :
	await process_frame



	var _0: Node = root.get_node("/root/Resources")


	var _1: int = Time.get_ticks_usec()

	var _2: Dictionary = _0._o4d5f6938
	var _3: Dictionary = _0._o13860ab5
	var _4: Dictionary = _0._o50284d46
	var _5: Dictionary = _0._offdc30a4
	var _6: Dictionary = _0._o761a1d5f
	var _7: Dictionary = _0._o5aa8c843

	var _8: float = (Time.get_ticks_usec() - _1) / 1000.0

	print("PROBE structure=%.2f ms  (skin %d, headless %d, hair %d, eyes %d, chest %d, legs %d)"
		%[_8, _2.size(), _3.size(), _4.size(), _5.size(), _6.size(), 
			_7.size()])


	var _9: int = _2.keys()[0]
	var _10: int = _2[_9].keys()[0]
	var _11: int = _4.keys()[0]
	var _12: int = _4[_11].keys()[0]
	var _13: int = _7.keys()[0]

	_1 = Time.get_ticks_usec()

	var _14: Texture2D = _0._o3b24dc59(_2, _9, _10)
	var _15: Texture2D = _0._o3b24dc59(_4, _11, _12)
	var _16: Texture2D = _0._o3b24dc59(_5, _5.keys()[0], _5[_5.keys()[0]].keys()[0])
	var _17: Texture2D = _0._o3b24dc59(_6, _6.keys()[0], _6[_6.keys()[0]].keys()[0])
	var _18: Texture2D = _0._o3b24dc59(_7, _13)

	var _19: float = (Time.get_ticks_usec() - _1) / 1000.0
	var _20: int = [_14, _15, _16, _17, _18].filter( func(_21): return _21 != null).size()

	print("PROBE preview_cold=%.3f ms  resolved=%d/5" % [_19, _20])


	_1 = Time.get_ticks_usec()

	_0._o3b24dc59(_2, _9, _10)
	_0._o3b24dc59(_4, _11, _12)
	_0._o3b24dc59(_7, _13)

	print("PROBE preview_warm=%.4f ms" % [(Time.get_ticks_usec() - _1) / 1000.0])


	_1 = Time.get_ticks_usec()

	for _22 in _2.keys().slice(0, 10):
		for _23 in _2[_22].keys().slice(0, 1):
			_0._o3b24dc59(_2, _22, _23)

	print("PROBE ten_characters=%.3f ms" % [(Time.get_ticks_usec() - _1) / 1000.0])

	print("PROBE resident=%d textures, static_memory=%.1f MB"
		%[_0.appearance_textures.size(), OS.get_static_memory_usage() / 1048576.0])

	quit()

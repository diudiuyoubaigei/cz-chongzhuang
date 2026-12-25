extends SceneTree














var paths: Array[String] = []






const _of023f5c1: Array[String] = [
	"res://images/sprites/player/bases/", 
	"res://images/sprites/player/bases_headless/", 
	"res://images/sprites/player/hair/", 
	"res://images/sprites/player/eyes/", 
	"res://images/sprites/player/chest/", 
	"res://images/sprites/player/legs/", 
]






func _init() -> void :
	await process_frame

	_o9b50b1da()

	print("BENCH paths=%d" % paths.size())


	var _0: int = Time.get_ticks_usec()

	for _1 in paths:
		ResourceLoader.load(_1)

	print("BENCH discard_pass1=%.2f ms" % [(Time.get_ticks_usec() - _0) / 1000.0])

	_0 = Time.get_ticks_usec()

	for _2 in paths:
		ResourceLoader.load(_2)

	print("BENCH discard_pass2=%.2f ms  <- if this equals pass1, nothing was retained"
		%[(Time.get_ticks_usec() - _0) / 1000.0])

	print("BENCH has_cached_after_discard=%s" % ResourceLoader.has_cached(paths[0]))


	var _3: Array[Resource] = []

	_0 = Time.get_ticks_usec()

	for _4 in paths:
		_3.append(ResourceLoader.load(_4))

	print("BENCH hold_pass1=%.2f ms" % [(Time.get_ticks_usec() - _0) / 1000.0])

	_0 = Time.get_ticks_usec()

	for _5 in paths:
		ResourceLoader.load(_5)

	var _6: float = (Time.get_ticks_usec() - _0) / 1000.0

	print("BENCH hold_pass2=%.2f ms (%.4f ms each)  <- the true cache-hit cost"
		%[_6, _6 / paths.size()])

	print("BENCH has_cached_while_held=%s" % ResourceLoader.has_cached(paths[0]))


	_0 = Time.get_ticks_usec()

	for _7 in range(5):
		ResourceLoader.load(paths[_7])

	print("BENCH five_asset_preview=%.4f ms  <- what one character actually needs"
		%[(Time.get_ticks_usec() - _0) / 1000.0])


	print("BENCH static_memory=%.1f MB  objects=%d"
		%[OS.get_static_memory_usage() / 1048576.0, Performance.get_monitor(Performance.OBJECT_COUNT)])

	_3.clear()

	quit()


func _o9b50b1da() -> void :
	for _8 in _of023f5c1:
		var _9: DirAccess = DirAccess.open(_8)

		if _9 == null:
			continue

		_9.list_dir_begin()

		var _10: String = _9.get_next()

		while _10 != "":
			if not _9.current_is_dir() and _10.ends_with(".png.import"):
				paths.append(_8 + _10.trim_suffix(".import"))

			_10 = _9.get_next()

		_9.list_dir_end()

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


const _oa225b8ca: float = 4.0






func _init() -> void :
	await process_frame

	_o9b50b1da()

	print("BENCH paths=%d" % paths.size())

	var _0: String = _o81deb436()

	match _0:
		"sequential": run_sequential()
		"threaded_request": await _o51d9f007()
		"budgeted": await _o8ec1fbd8()
		"single": run_single()
		"exists_probe": run_exists_probe()
		"scan": run_scan()
		"cached": run_cached()
		_: print("BENCH unknown strategy \"%s\"" % _0)

	quit()


func _o81deb436() -> String:
	for _1 in OS.get_cmdline_user_args():
		if _1.begins_with("--strategy="):
			return _1.trim_prefix("--strategy=")

	return "sequential"



func _o9b50b1da() -> void :
	for _2 in _of023f5c1:
		var _3: DirAccess = DirAccess.open(_2)

		if _3 == null:
			continue

		_3.list_dir_begin()

		var _4: String = _3.get_next()

		while _4 != "":
			if not _3.current_is_dir() and _4.ends_with(".png.import"):
				paths.append(_2 + _4.trim_suffix(".import"))

			_4 = _3.get_next()

		_3.list_dir_end()


func run_sequential() -> void :
	var _5: int = Time.get_ticks_usec()
	var _6: int = 0

	for _7 in paths:
		if ResourceLoader.load(_7) != null:
			_6 += 1

	report("sequential", _5, _6, 0.0)


func run_single() -> void :
	var _8: int = Time.get_ticks_usec()

	ResourceLoader.load(paths[0])

	var _9: float = (Time.get_ticks_usec() - _8) / 1000.0

	print("BENCH single first=%.3f ms" % _9)



	var _10: int = Time.get_ticks_usec()

	ResourceLoader.load(paths[1])

	print("BENCH single second=%.3f ms" % [(Time.get_ticks_usec() - _10) / 1000.0])


func _o51d9f007() -> void :
	var _11: int = Time.get_ticks_usec()

	for _12 in paths:
		ResourceLoader.load_threaded_request(_12)

	var _13: float = (Time.get_ticks_usec() - _11) / 1000.0
	var _14: float = 0.0
	var _15: int = 0

	for _16 in paths:
		var _17: int = Time.get_ticks_usec()

		while true:
			var _18: int = ResourceLoader.load_threaded_get_status(_16)

			if _18 == ResourceLoader.THREAD_LOAD_LOADED:
				if ResourceLoader.load_threaded_get(_16) != null:
					_15 += 1

				break

			if _18 == ResourceLoader.THREAD_LOAD_FAILED or _18 == ResourceLoader.THREAD_LOAD_INVALID_RESOURCE:
				break

			await process_frame

		_14 = maxf(_14, (Time.get_ticks_usec() - _17) / 1000.0)

	print("BENCH threaded_request queue_cost=%.3f ms" % _13)

	report("threaded_request", _11, _15, _14)



func _o8ec1fbd8() -> void :
	var _19: int = Time.get_ticks_usec()
	var _20: int = 0
	var _21: int = 0
	var _22: float = 0.0
	var _23: int = 0

	while _23 < paths.size():
		var _24: int = Time.get_ticks_usec()

		while _23 < paths.size():
			if ResourceLoader.load(paths[_23]) != null:
				_20 += 1

			_23 += 1

			if (Time.get_ticks_usec() - _24) / 1000.0 >= _oa225b8ca:
				break

		_22 = maxf(_22, (Time.get_ticks_usec() - _24) / 1000.0)
		_21 += 1

		await process_frame

	print("BENCH budgeted frames=%d budget=%.1f ms" % [_21, _oa225b8ca])

	report("budgeted", _19, _20, _22)


func run_exists_probe() -> void :
	var _25: int = Time.get_ticks_usec()
	var _26: int = 0

	for _27 in paths:
		if ResourceLoader.exists(_27):
			_26 += 1

	print("BENCH exists_probe probes=%d found=%d total=%.3f ms"
		%[paths.size(), _26, (Time.get_ticks_usec() - _25) / 1000.0])


func run_scan() -> void :
	var _28: int = Time.get_ticks_usec()
	var _29: int = 0

	for _30 in _of023f5c1:
		var _31: DirAccess = DirAccess.open(_30)

		if _31 == null:
			continue

		_31.list_dir_begin()

		var _32: String = _31.get_next()

		while _32 != "":
			if not _31.current_is_dir():
				_29 += 1

			_32 = _31.get_next()

		_31.list_dir_end()

	print("BENCH scan listings=%d entries=%d total=%.3f ms"
		%[_of023f5c1.size(), _29, (Time.get_ticks_usec() - _28) / 1000.0])



func run_cached() -> void :
	for _33 in paths:
		ResourceLoader.load(_33)

	var _34: int = Time.get_ticks_usec()

	for _35 in paths:
		ResourceLoader.load(_35)

	print("BENCH cached second_pass=%.3f ms for %d (%.4f ms each)"
		%[(Time.get_ticks_usec() - _34) / 1000.0, paths.size(), 
			(Time.get_ticks_usec() - _34) / 1000.0 / paths.size()])


func report(_36: String, _37: int, _38: int, _39: float) -> void :
	var _40: float = (Time.get_ticks_usec() - _37) / 1000.0

	print("BENCH RESULT %-18s total=%8.2f ms  loaded=%4d  per_asset=%.3f ms  worst_frame=%7.2f ms"
		%[_36, _40, _38, _40 / maxi(1, _38), _39])

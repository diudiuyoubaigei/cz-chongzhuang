extends SceneTree







func _initialize() -> void :
	var _0: int = 0

	for _1 in OS.get_cmdline_user_args():
		var _2: Resource = load(_1)
		var _3: Script = _2 as Script



		if _2 == null or (_3 != null and not _3.can_instantiate()):
			print("PARSE FAIL: ", _1)

			_0 += 1
		else:
			print("parse ok: ", _1)

	print("parse check complete, %d failure(s)." % _0)

	quit(_0)

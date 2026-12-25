extends GutTest









const _ob511d9f1: String = "7-trap"
const _o09aab392: String = "8-scorch"


const _of85a2dcf: float = 600.0
const _o219e070d: float = 30.0








func _oca75972b() -> BossTelegraph:
	var _0: BossTelegraph = BossTelegraph.new()

	add_child_autofree(_0)

	return _0






func draw(_1: BossTelegraph, _2: String, _3: bool) -> void :
	var _4: Dictionary = {"radius": 1.0, "hold": _3, "owner": _2}

	_1.play(BossTelegraph.Shape.Circle, Vector2.ZERO, _4, _of85a2dcf if _3 else _o219e070d)


func _o281bd728(_5: BossTelegraph) -> int:
	var _6: int = 0

	for _7 in _5.get_children():

		if not _7.is_queued_for_deletion():
			_6 += 1

	return _6




func _o41fdaef2() -> void :
	var _8: BossTelegraph = _oca75972b()

	draw(_8, _ob511d9f1, true)
	draw(_8, _ob511d9f1, false)
	draw(_8, _o09aab392, true)
	draw(_8, "", true)

	_8._ob5497c6f(_ob511d9f1)

	assert_eq(_o281bd728(_8), 2, "the scorch and the unowned zone stay")


func _ob3d0e260() -> void :
	var _9: BossTelegraph = _oca75972b()

	draw(_9, "", true)

	_9._ob5497c6f("")

	assert_eq(_o281bd728(_9), 1, "the unowned zone stays")


func _oc237f948() -> void :
	var _10: BossTelegraph = _oca75972b()

	draw(_10, _ob511d9f1, true)
	draw(_10, "", true)
	draw(_10, "", false)

	_10.clear_all()

	assert_eq(_o281bd728(_10), 0, "nothing is left drawn")

	await wait_process_frames(2)

	assert_eq(_10.get_child_count(), 0, "no detonation replaced a dropped wind-up")

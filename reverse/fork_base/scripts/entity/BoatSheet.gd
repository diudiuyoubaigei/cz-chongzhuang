class_name BoatSheet

extends RefCounted











const _o86600ea1: int = 5
const _o8a02662a: int = 8



const _ocf4bd2b7: int = 8



const _o652d16a6: int = 4


const _o39761fef: String = "hull"


const _od1e99f6d: String = "mast"
















static func _o3a362304(_0: float, _1: int) -> Vector2i:



	var _2: float = wrapf(_0, - PI, PI)
	var _3: int = posmod(roundi(_2 / (PI / 4.0)), _ocf4bd2b7)




	var _4: int = posmod(_3 + 2, _ocf4bd2b7)
	var _5: bool = _4 > _o652d16a6
	var _6: int = _4 if not _5 else _ocf4bd2b7 - _4

	return Vector2i(clampi(_6, 0, maxi(_1, 1) - 1), 1 if _5 else 0)









static func _o346aac12(_7: float, _8: int, _9: int) -> int:
	return int(_7) % _9 + _8 - _9






static func get_frame_index(_10: int, _11: int, _12: int) -> int:
	return _10 * _12 + _11

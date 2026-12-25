class_name FishingLine

extends Line2D




















var points_now: PackedVector2Array = PackedVector2Array()
var _o8b34d12e: PackedVector2Array = PackedVector2Array()



var _oadd5be5e: bool = false


var simplified: bool = false







const SEGMENTS: int = 16



const _o0404543c: float = 110.0


const _obe3b4850: float = 0.92


const _o32277ad2: int = 8




const _o673a2fee: float = 1.02











func _ob514e241(_0: bool) -> void :
	if simplified == _0:
		return

	simplified = _0
	_oadd5be5e = false






func _oc2db38ea(_1: Vector2, _2: Vector2, _3: float) -> void :
	if simplified:
		points = PackedVector2Array([_1, _2])

		return

	if not _oadd5be5e or points_now.size() != SEGMENTS:
		seed_chain(_1, _2)

	_ob746df79(_3)

	points_now[0] = _1
	points_now[SEGMENTS - 1] = _2



	for _4 in range(_o32277ad2):
		relax()

		points_now[0] = _1
		points_now[SEGMENTS - 1] = _2

	points = points_now


func seed_chain(_5: Vector2, _6: Vector2) -> void :
	points_now.resize(SEGMENTS)
	_o8b34d12e.resize(SEGMENTS)

	for _7 in range(SEGMENTS):
		var _8: Vector2 = _5.lerp(_6, float(_7) / float(SEGMENTS - 1))

		points_now[_7] = _8
		_o8b34d12e[_7] = _8

	_oadd5be5e = true


func _ob746df79(_9: float) -> void :

	var _10: float = minf(_9, 1.0 / 30.0)

	for _11 in range(1, SEGMENTS - 1):
		var _12: Vector2 = points_now[_11]
		var _13: Vector2 = (_12 - _o8b34d12e[_11]) * _obe3b4850

		points_now[_11] = _12 + _13 + Vector2(0.0, _o0404543c) * _10 * _10
		_o8b34d12e[_11] = _12


func relax() -> void :
	var _14: float = points_now[0].distance_to(points_now[SEGMENTS - 1]) / float(SEGMENTS - 1) * _o673a2fee

	for _15 in range(SEGMENTS - 1):
		var _16: Vector2 = points_now[_15]
		var _17: Vector2 = points_now[_15 + 1]
		var _18: Vector2 = _17 - _16
		var _19: float = _18.length()

		if is_zero_approx(_19):
			continue


		if _19 <= _14:
			continue

		var _20: Vector2 = _18 * ((_19 - _14) / _19) * 0.5

		points_now[_15] = _16 + _20
		points_now[_15 + 1] = _17 - _20

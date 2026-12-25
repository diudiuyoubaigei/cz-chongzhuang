class_name ShowcaseClock

extends RefCounted




















var _o33686b9e: float = 0.0


var _ob19af6c0: float = 0.0


var delay: float = _o6ac8c03f


var started: bool = false


var offsets: PackedFloat64Array = PackedFloat64Array()


var last_arrival: int = 0






const _o6ac8c03f: float = 1500.0


const _o1d4b7c23: float = 1200.0
const _o229cbcb1: float = 2000.0



const _o20172e20: float = 1200.0


const _o726c1f3d: float = 2.0


const _od3a22e9a: int = 8


const _o4fdd4298: float = 0.05






func reset() -> void :
	started = false
	offsets.clear()
	delay = _o6ac8c03f
	_o33686b9e = 0.0
	_ob19af6c0 = 0.0
	last_arrival = 0





func _o8578c224(_0: int, _1: int) -> void :
	last_arrival = _1
	offsets.append(float(_0 - _1))


	if offsets.size() > _od3a22e9a:
		offsets.remove_at(0)

	delay = clampf(_o20172e20 + _o726c1f3d * get_jitter(), _o1d4b7c23, _o229cbcb1)
	_ob19af6c0 = _obabf81d4() - delay


	if not started:
		started = true
		delay = _o6ac8c03f
		_o33686b9e = offsets[0] - delay
		_ob19af6c0 = _o33686b9e




func advance(_2: float) -> void :
	var _3: float = _o4fdd4298 * _2 * 1000.0

	_o33686b9e = move_toward(_o33686b9e, _ob19af6c0, _3)





func _o3d6ca2fe(_4: int) -> float:
	return _4 + _o33686b9e





func _o262f6916(_5: int) -> int:
	return _5 - last_arrival if started else -1


func _obabf81d4() -> float:
	var _6: float = 0.0

	for _7 in offsets:
		_6 += _7

	return _6 / offsets.size()


func get_jitter() -> float:
	var _8: float = _obabf81d4()
	var _9: float = 0.0

	for _10 in offsets:
		_9 += absf(_10 - _8)

	return _9 / offsets.size()

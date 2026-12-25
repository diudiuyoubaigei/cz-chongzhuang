extends Node











var samples: Array[Vector3i] = []


var flush_timer: float = 0.0






const _od10593e8: int = 16


const _oad285028: float = 1.5



const _of9721e9c: int = 64


const INT32_MIN: int = -2147483648
const INT32_MAX: int = 2147483647






func _ready() -> void :
	set_process(false)



func record_target_click(_0: Vector2, _1: Vector2, _2: float) -> void :
	var _3: int = clampi(roundi(_0.x - _1.x), INT32_MIN, INT32_MAX)
	var _4: int = clampi(roundi(_0.y - _1.y), INT32_MIN, INT32_MAX)
	var _5: int = clampi(roundi(absf(_2)), 0, INT32_MAX)

	samples.append(Vector3i(_3, _4, _5))


	while samples.size() > _of9721e9c:
		samples.pop_front()


	if samples.size() >= _od10593e8:
		flush()
	else:
		set_process(true)



func _oea2db008(_6: Vector2, _7: EntityBase) -> void :
	record_target_click(_6, _7.position, _o3b9f9f15(_7))



func flush() -> void :
	if samples.is_empty():
		return

	var _8: int = samples.size()
	var _9: Dictionary = {"count_int": _8}


	for _10 in _8:
		var _11: Vector3i = samples[_10]
		_9["dx_%d_int" % _10] = _11.x
		_9["dy_%d_int" % _10] = _11.y
		_9["radius_%d_int" % _10] = _11.z

	Network.send(Packets.Movement, Opcodes.Movement.Telemetry, _9)

	samples.clear()
	flush_timer = 0.0


	set_process(false)




func _o3b9f9f15(_12: EntityBase) -> int:
	var _13: Variant = _12.get("animation")

	if _13 and "base_sprite" in _13:
		var _14: Sprite2D = _13.base_sprite

		if _14 and _14.texture:
			var _15: int = _14.texture.get_width() / maxi(_14.hframes, 1)
			var _16: int = _14.texture.get_height() / maxi(_14.vframes, 1)
			return roundi(maxf(_15, _16) * 0.5)

	return MapParser._o9a6d76b2


func _process(_17: float) -> void :
	flush_timer += _17

	if flush_timer >= _oad285028:
		flush()

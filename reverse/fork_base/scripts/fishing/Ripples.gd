class_name Ripples

extends Node2D





















var rings: Array[float] = []


var idle_timer: float = 0.0
var splash_timer: float = 0.0


var splash_pending: int = 0


var resting: bool = false


var one_shot: bool = false






const _o52a56712: float = 1.1


const _o32877b14: float = 1.5
const _o16f24c2d: float = 11.0


const _o2783f9c5: float = 0.42


const _offe93533: float = 1.0
const _o496d6691: Color = Color(0.85, 0.93, 1.0, 0.5)


const _of9fad3c3: int = 16


const _o90bd65c0: float = 1.5


const _oc6f04825: int = 3
const _od36c5239: float = 0.12


const _o989688e8: int = 12






func start_splash() -> void :
	splash_pending = _oc6f04825
	splash_timer = 0.0
	resting = true



func _o51de6544() -> void :
	start_splash()


	resting = false
	one_shot = true




func _o6abe346b(_0: bool) -> void :
	resting = _0


func send_ring() -> void :

	if rings.size() >= _o989688e8:
		rings.remove_at(0)

	rings.append(0.0)







func _o34188e53(_1: float, _2: Color) -> void :
	var _3: PackedVector2Array = PackedVector2Array()

	for _4 in range(_of9fad3c3 + 1):
		var _5: float = TAU * float(_4) / float(_of9fad3c3)

		_3.append(Vector2(cos(_5) * _1, sin(_5) * _1 * _o2783f9c5))

	draw_polyline(_3, _2, _offe93533)


func _draw() -> void :
	for _6 in rings:
		var _7: float = clampf(_6 / _o52a56712, 0.0, 1.0)
		var _8: float = lerpf(_o32877b14, _o16f24c2d, _7)
		var _9: Color = _o496d6691


		_9.a *= (1.0 - _7) * (1.0 - _7)

		_o34188e53(_8, _9)


func _process(_10: float) -> void :
	if splash_pending > 0:
		splash_timer -= _10

		if splash_timer <= 0.0:
			send_ring()

			splash_pending -= 1
			splash_timer = _od36c5239

	if resting:
		idle_timer -= _10

		if idle_timer <= 0.0:
			send_ring()

			idle_timer = _o90bd65c0

	var _11: Array[float] = []

	for _12 in rings:
		var _13: float = _12 + _10

		if _13 < _o52a56712:
			_11.append(_13)

	rings = _11


	if rings.is_empty() and splash_pending <= 0:

		if one_shot:
			queue_free()

		return

	queue_redraw()

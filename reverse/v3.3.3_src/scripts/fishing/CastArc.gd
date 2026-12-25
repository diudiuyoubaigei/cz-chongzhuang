class_name CastArc

extends Node2D


















var origin: Vector2 = Vector2.ZERO
var target: Vector2 = Vector2.ZERO


var valid: bool = true


var _o1f1119f8: float = 0.0


var clock: float = 0.0






const _od2036b40: int = 7


const _ocbdf6c6a: float = 1.6
const _o1c993439: float = 3.4


const _o78a55fa8: float = 5.0


const _offe93533: float = 1.0
const _o3d9e1a56: float = 1.5


const _of9fad3c3: int = 12


const _ob61ce948: float = 0.12


const _o5790abfb: Color = Color(0.86, 0.94, 1.0, 0.85)
const _oc9cd4f46: Color = Color(1.0, 0.42, 0.38, 0.8)


const _o0cd7a245: Color = Color(0.05, 0.07, 0.12, 0.55)


const _o28a57c3d: float = 1.0


const _o91c9e489: float = 0.9


const _o690ffa65: float = 0.7










func aim(from: Vector2, to: Vector2, castable: bool) -> void :
	origin = from
	target = to
	valid = castable

	var tiles: float = from.distance_to(to) / float(maxi(MapParser.tile_size, 1))

	_o1f1119f8 = FishingConstants._o98edeeb7 + tiles * FishingConstants._o3a7cab8d

	visible = true

	queue_redraw()


func clear() -> void :
	visible = false


func get_world_rect() -> Rect2:
	return Rect2(target - Vector2.ONE * _o78a55fa8, Vector2.ONE * _o78a55fa8 * 2.0)





func _od93511df(along: float) -> Vector2:
	var flat: Vector2 = origin.lerp(target, along)
	var lift: float = _o1f1119f8 * 4.0 * along * (1.0 - along)

	return to_local(flat - Vector2(0.0, lift))







func _o3a09f4c3(centre: Vector2, radius: float, stroke: float, colour: Color) -> void :
	draw_arc(centre, radius, 0.0, TAU, _of9fad3c3, _o0cd7a245, stroke + _o28a57c3d)
	draw_arc(centre, radius, 0.0, TAU, _of9fad3c3, colour, stroke)


func _draw() -> void :
	var colour: Color = _o5790abfb if valid else _oc9cd4f46

	for i in range(_od2036b40):

		var along: float = lerpf(_ob61ce948, 1.0, float(i) / float(_od2036b40))
		var radius: float = lerpf(_ocbdf6c6a, _o1c993439, along)

		_o3a09f4c3(_od93511df(along), radius, _offe93533, colour)

	var pulse: float = _o78a55fa8 + sin(clock * TAU / _o91c9e489) * _o690ffa65

	_o3a09f4c3(to_local(target), pulse, _o3d9e1a56, colour)


func _process(delta: float) -> void :
	if not visible:
		return

	clock += delta

	queue_redraw()

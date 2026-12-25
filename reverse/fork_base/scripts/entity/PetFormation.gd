class_name PetFormation

extends RefCounted


















const TRAIL: String = "trail"


const _o0a985f29: int = 135




const _o5099e668: Dictionary = {
	"trail": {"pattern": "trail"}, 
	"orbit": {"pattern": "orbit", "price": 135, "radius": 1.75, "standPeriod": 14.0, "walkPeriod": 4.0}, 
	"v_flight": {"pattern": "v_flight", "price": 135, "spacing": 1.25, "angle": 38.0}, 
	"conga": {"pattern": "conga", "price": 135, "spacing": 1.1}, 
	"honor_guard": {"pattern": "honor_guard", "price": 135, "side": 1.0, "spacing": 1.1}, 
	"frolic": {"pattern": "frolic", "price": 135, "radius": 2.0, "period": 7.0}, 
	"pinwheel": {"pattern": "pinwheel", "price": 135, "arms": 3, "spacing": 1.1, "standPeriod": 9.0, "walkPeriod": 9.0}
}



const TRAIL_SLOTS: Array[Vector2] = [
	Vector2(2.0, 0.0), Vector2(2.0, 35.0), Vector2(2.0, -35.0), Vector2(2.5, 70.0), Vector2(2.5, -70.0)
]




const _o3d78714c: float = 1.5
const _obbef0e2c: float = 0.4



const _o3bf46841: float = 1.0



const _odf3c9584: float = 0.25
const _odb37e875: int = 40


const _ob35ba3cf: float = 4.0


const _o8c038f5c: float = 10.0




const _o7114022e: float = 1.0
const _o708b2445: float = PI / 2.0



const _od783c1ee: float = 0.5


const _o65525a2d: int = 16



const _od442b8f6: float = 7.0
const _o5093721b: float = 1.5


const _o13d9b8a6: int = 2166136261
const _oa4df826f: int = 16777619
const _o6dc25cd8: int = 4294967295











static func _ob9d2774b(_0: Dictionary) -> Dictionary:
	var _1: Variant = _0.get("formations", {})


	if not _1 is Dictionary or (_1 as Dictionary).is_empty():
		return _o5099e668

	return _1





static func _oa2d2261a(_2: Dictionary, _3: String) -> Dictionary:
	return _2.get(_3, _2.get(TRAIL, _o5099e668[TRAIL]))




static func get_pattern(_4: Dictionary) -> String:
	return str(_4.get("pattern", TRAIL))





static func _oc0eda819(_5: Dictionary) -> bool:
	return get_pattern(_5) in ["orbit", "v_flight", "conga", "honor_guard", "frolic", "pinwheel"]





static func _oe8d99ea8(_6: Dictionary) -> bool:
	return get_pattern(_6) == "conga"



static func _ob81396da() -> float:

	if Modules._oa0f5cfbb == -1:
		return Time.get_ticks_msec() / 1000.0

	return (Time.get_ticks_msec() - Modules._oa0f5cfbb) / 1000.0




static func get_seed(_7: String) -> int:
	var _8: int = _o13d9b8a6

	for _9 in _7.to_utf8_buffer():
		_8 = ((_8 ^ _9) * _oa4df826f) & _o6dc25cd8

	return _8








static func get_offset(_10: Dictionary, _11: Frame) -> Vector2:
	match get_pattern(_10):

		"orbit":
			return orbit(_11, _10)


		"v_flight":
			return v_flight(_11, _10)


		"conga":
			return conga(_11, _10)


		"honor_guard":
			return honor_guard(_11, _10)


		"frolic":
			return frolic(_11, _10)


		"pinwheel":
			return pinwheel(_11, _10)

	return Vector2.ZERO


static func orbit(_12: Frame, _13: Dictionary) -> Vector2:
	var _14: float = _12.spin + TAU * _12.slot / float(maxi(_12.count, 1))

	return Vector2.from_angle(_14) * float(_13.get("radius", 1.75)) * _12.tile



static func v_flight(_15: Frame, _16: Dictionary) -> Vector2:
	var _17: float = float(_16.get("spacing", 1.25)) * _15.tile
	var _18: Vector2 = - _15.heading
	var _19: Vector2 = _18 * _17


	if _15.slot == 0:
		return _19

	@warning_ignore("integer_division")
	var _20: int = (_15.slot + 1) / 2
	var _21: float = 1.0 if _15.slot % 2 == 1 else -1.0
	var _22: Vector2 = _18.rotated(deg_to_rad(float(_16.get("angle", 38.0))) * _21)

	return _19 + _22 * _17 * _20


static func conga(_23: Frame, _24: Dictionary) -> Vector2:
	var _25: float = float(_24.get("spacing", 1.1)) * _23.tile

	return _o3d7255d3(_23.origin, _23.path, _25 * (_23.slot + 1), _23.heading) - _23.origin



static func honor_guard(_26: Frame, _27: Dictionary) -> Vector2:
	var _28: float = float(_27.get("spacing", 1.1)) * _26.tile
	var _29: float = float(_27.get("side", 1.0)) * _26.tile
	var _30: Vector2 = - _26.heading
	var _31: Vector2 = Vector2( - _26.heading.y, _26.heading.x)


	if not _26._of36bf8db.call(_26.origin + _31 * _29) or not _26._of36bf8db.call(_26.origin - _31 * _29):
		return _30 * _28 * (_26.slot + 1)

	@warning_ignore("integer_division")
	var _32: int = _26.slot / 2


	if _26.count % 2 == 1 and _26.slot == _26.count - 1:
		return _30 * _28 * maxi(_32, 1)

	var _33: float = -1.0 if _26.slot % 2 == 0 else 1.0

	return _31 * _29 * _33 + _30 * _28 * _32




static func frolic(_34: Frame, _35: Dictionary) -> Vector2:
	var _36: float = _34.get_stride()


	if _36 >= 1.0:
		return _obf06989b(_34)

	var _37: float = float(_35.get("radius", 2.0)) * _34.tile
	var _38: float = maxf(float(_35.get("period", 7.0)), 0.1)
	var _39: int = _34._ofc6b6da1
	var _40: float = TAU * _34.slot / float(maxi(_34.count, 1)) + float(_39 & 255) / 255.0
	var _41: float = (0.7 + float((_39 >> 8) & 255) / 255.0 * 0.6) * TAU / _38
	var _42: float = (0.7 + float((_39 >> 16) & 255) / 255.0 * 0.6) * TAU / _38
	var _43: float = float((_39 >> 24) & 255) / 255.0 * TAU
	var _44: Vector2 = Vector2.from_angle(_40) * _37 * 0.55
	var _45: Vector2 = Vector2(
		sin(_34.time * _41 + _43) + 0.5 * sin(_34.time * _41 * 2.3 + _43 * 1.7), 
		cos(_34.time * _42 + _43 * 0.6) + 0.5 * sin(_34.time * _42 * 1.9 + _43 * 2.1)
	) / 1.5 * _37 * 0.45

	return (_44 + _45).lerp(_obf06989b(_34), _36)



static func pinwheel(_46: Frame, _47: Dictionary) -> Vector2:
	var _48: float = _46.get_stride()


	if _48 >= 1.0:
		return _obf06989b(_46)

	var _49: int = clampi(int(_47.get("arms", 3)), 1, maxi(_46.count, 1))
	var _50: float = float(_47.get("spacing", 1.1)) * _46.tile
	@warning_ignore("integer_division")
	var _51: int = _46.slot / _49
	var _52: float = _46.spin + TAU * (_46.slot % _49) / float(_49)

	return (Vector2.from_angle(_52) * _50 * (_51 + 1)).lerp(_obf06989b(_46), _48)




static func _obf06989b(_53: Frame) -> Vector2:
	var _54: Vector2 = TRAIL_SLOTS[mini(_53.slot, TRAIL_SLOTS.size() - 1)]
	var _55: float = _54.x + 0.5 * maxi(_53.slot - (TRAIL_SLOTS.size() - 1), 0)

	return ( - _53.heading).rotated(deg_to_rad(_54.y)) * _55 * _53.tile








static func _o3d7255d3(_56: Vector2, _57: PackedVector2Array, _58: float, _59: Vector2) -> Vector2:
	var _60: float = _58
	var _61: Vector2 = _56

	for _62 in _57:
		var _63: float = _61.distance_to(_62)


		if _63 >= _60 and _63 > 0.0:
			return _61.lerp(_62, _60 / _63)

		_60 -= _63
		_61 = _62

	return _61 - _59 * _60







static func _o7d3d3381(_64: Vector2, _65: Vector2, _66: Callable) -> Vector2:
	var _67: Vector2 = Vector2.ZERO

	for _68 in range(1, _o65525a2d + 1):
		var _69: Vector2 = _65 * (_68 / float(_o65525a2d))


		if not _66.call(_64 + _69):
			return _67

		_67 = _69

	return _67









static func follow(_70: Vector2, _71: Vector2, _72: float, _73: int, _74: float) -> Vector2:
	var _75: Vector2 = _70.lerp(_71, 1.0 - exp( - _od442b8f6 * _72))

	return _70 + (_75 - _70).limit_length(_o3844b0f9(_73, _74) * _72)











static func carry(_76: Vector2, _77: Vector2, _78: float, _79: int, _80: float) -> Vector2:

	if _76.length() > _77.length() + _o3844b0f9(_79, _80) * _78:
		return _77

	return _76











static func _oc9f57913(_81: Vector2, _82: Vector2, _83: Vector2, _84: float, _85: int, _86: float) -> Vector2:
	return _81 + (_82 - _81).limit_length(_83.length() + _o3844b0f9(_85, _86) * _84)






static func _o3844b0f9(_87: int, _88: float) -> float:
	return 1000.0 / maxf(float(_87), 1.0) * _88 * _o5093721b









static func _o6ec9f899(_89: float, _90: float, _91: float, _92: bool, _93: Dictionary) -> float:
	var _94: float = TAU / maxf(float(_93.get("standPeriod", 14.0)), 0.1)


	if _92:
		return wrapf(_89 + TAU / maxf(float(_93.get("walkPeriod", 4.0)), 0.1) * _91, 0.0, TAU)

	var _95: float = _89 + _94 * _91
	var _96: float = wrapf(_o520b5cd4(_90, _93) - _95, - PI, PI)
	var _97: float = clampf(_96, - _94 * _od783c1ee * _91, _94 * _od783c1ee * _91)

	return wrapf(_95 + _97, 0.0, TAU)





static func _o520b5cd4(_98: float, _99: Dictionary) -> float:
	var _100: float = maxf(float(_99.get("standPeriod", 14.0)), 0.1)

	return fposmod(_98 / _100, 1.0) * TAU






class Frame:
	extends RefCounted


	var slot: int = 0
	var count: int = 1


	var time: float = 0.0


	var origin: Vector2 = Vector2.ZERO
	var heading: Vector2 = Vector2.DOWN
	var velocity: Vector2 = Vector2.ZERO


	var spin: float = 0.0


	var path: PackedVector2Array = PackedVector2Array()


	var _ofc6b6da1: int = 0


	var tile: float = 16.0


	var _of36bf8db: Callable = func(_101: Vector2) -> bool: return true



	var stride: float = -1.0


	func is_moving() -> bool:
		return velocity.length() > PetFormation._o3d78714c * tile


	func get_stride() -> float:

		if stride < 0.0:
			return 1.0 if is_moving() else 0.0

		return stride



class Track:
	extends RefCounted


	var members: Dictionary = {}


	var last_position: Vector2 = Vector2.INF
	var measured: Vector2 = Vector2.ZERO




	var velocity: Vector2 = Vector2.ZERO
	var still: float = 0.0
	var heading: Vector2 = Vector2.DOWN


	var step: Vector2 = Vector2.ZERO


	var path: PackedVector2Array = PackedVector2Array()


	var spin: float = 0.0
	var _o8692c462: bool = false


	var stride: float = 0.0


	var stamp: int = -1


	func get_count() -> int:
		var _102: int = members.size()

		for _103 in members.values():
			_102 = maxi(_102, int(_103) + 1)

		return maxi(_102, 1)








	func update(_104: Vector2, _105: float, _106: float, _107: float, _108: Dictionary) -> void :
		step = _104 - last_position if last_position != Vector2.INF else Vector2.ZERO


		if last_position == Vector2.INF or _104.distance_to(last_position) > PetFormation._ob35ba3cf * _107:
			last_position = _104
			measured = Vector2.ZERO
			velocity = Vector2.ZERO
			path = PackedVector2Array([_104])
		elif _105 > 0.0:
			measured = measured.lerp((_104 - last_position) / _105, 1.0 - exp( - PetFormation._o8c038f5c * _105))
			last_position = _104

		_ob45ce521(_105, _107)

		var _109: bool = velocity != Vector2.ZERO

		stride = move_toward(stride, 1.0 if _109 else 0.0, _105 / PetFormation._o3bf46841)


		if _109:
			turn_heading(_104, _105, _107)


		if path.is_empty() or _104.distance_to(path[0]) >= PetFormation._odf3c9584 * _107:
			path.insert(0, _104)


			if path.size() > PetFormation._odb37e875:
				path.resize(PetFormation._odb37e875)


		if not _o8692c462:
			spin = PetFormation._o520b5cd4(_106, _108)
			_o8692c462 = true
		else:
			spin = PetFormation._o6ec9f899(spin, _106, _105, _109, _108)






	func _ob45ce521(_110: float, _111: float) -> void :

		if measured.length() > PetFormation._o3d78714c * _111:
			velocity = measured
			still = 0.0

			return

		still += _110


		if still >= PetFormation._obbef0e2c:
			velocity = Vector2.ZERO







	func turn_heading(_112: Vector2, _113: float, _114: float) -> void :
		var _115: Vector2 = _112 - PetFormation._o3d7255d3(_112, path, PetFormation._o7114022e * _114, heading)


		if _115.length() < PetFormation._odf3c9584 * _114:
			return

		var _116: float = heading.angle_to(_115)
		var _117: float = PetFormation._o708b2445 * _113

		heading = heading.rotated(clampf(_116, - _117, _117)).normalized()

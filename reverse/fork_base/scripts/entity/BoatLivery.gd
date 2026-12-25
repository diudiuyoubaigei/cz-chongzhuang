class_name BoatLivery

extends RefCounted



















const PARTS: Array[String] = ["hull", "trim", "sail", "accent"]


const _oba96718a: String = "sail_pattern"
const _o8fe164c4: String = "hull_pattern"


const RAMP_STEPS: int = 8


const _o003ba57e: String = "paint"


const _o9cfdc54f: Shader = preload("res://shaders/boat_paint.gdshader")



const _oeff7dffc: String = "res://shaders/boat_paint_swatch.gdshader"


const _o7db3e11c: int = 2



const _o1e648d88: Array[int] = [0, 0, 2, 2, 1, 1, 1, 1, 1, 1]


const _od6b604d0: int = 60000



const _o5ece1a1c: int = 100


const _o4d13b7f5: float = 10.0


const _o0ec955b9: float = 2.0






static func create() -> Dictionary:
	return {
		"hull": "", 
		"trim": "", 
		"sail": "", 
		"accent": "", 
		_oba96718a: Modules.SailPattern.Plain, 
		_o8fe164c4: Modules.HullPattern.None
	}





static func matches(_0: Dictionary, _1: Dictionary) -> bool:
	for _2 in PARTS:
		if str(_0.get(_2, "")) != str(_1.get(_2, "")):
			return false

	return int(_0.get(_oba96718a, 0)) == int(_1.get(_oba96718a, 0))\
	and int(_0.get(_o8fe164c4, 0)) == int(_1.get(_o8fe164c4, 0))




static func is_custom(_3: String) -> bool:
	return _3.begins_with("#")





static func _ofb041f7a(_4: String) -> bool:

	if _4.is_empty():
		return true

	return bool(Utils._oa95857f2(_4).get("free", false))





static func _o3c124147(_5: String) -> bool:

	if _5.is_empty() or is_custom(_5):
		return false

	return Utils._oa95857f2(_5).has("price")




static func _o3a76dd40(_6: String) -> int:

	if not _o3c124147(_6):
		return 0

	return int(Utils._oa95857f2(_6).get("price", 0))









static func get_season(_7: String) -> Vector2i:
	var _8: Variant = Utils._oa95857f2(_7).get("season", null)


	if not _8 is Dictionary:
		return Vector2i.ZERO

	var _9: int = str(_8.get("from", "")).get_slice("-", 0).to_int()
	var _10: int = str(_8.get("to", "")).get_slice("-", 0).to_int()

	if _9 < 1 or _9 > 12 or _10 < 1 or _10 > 12:
		return Vector2i.ZERO

	return Vector2i(_9, _10)








static func get_motion(_11: String) -> int:

	if _11.is_empty() or is_custom(_11) or _o65d3e2af(_11).is_empty():
		return Enums.PaintMotion.None

	var _12: Dictionary = Utils._oa95857f2(_11)
	var _13: int = int(Enums.PaintMotion.get(str(_12.get("motion", "")).capitalize(), Enums.PaintMotion.None))

	if _o2096dbba(_11).size() < _o1e648d88[_13]:
		return Enums.PaintMotion.None

	return _13




static func _o6ba5eb75(_14: String) -> bool:
	return get_motion(_14) != Enums.PaintMotion.None




static func _ocf4db252(_15: Dictionary) -> bool:
	for _16 in PARTS:
		if _o6ba5eb75(str(_15.get(_16, ""))):
			return true

	return false





static func _o2096dbba(_17: String) -> Array[PackedColorArray]:
	var _18: Array[PackedColorArray] = []

	for _19 in Utils._oa95857f2(_17).get("shifts", []):
		var _20: PackedColorArray = PackedColorArray()

		for _21 in _19:
			_20.append(Color.html(str(_21)))


		if _20.size() != RAMP_STEPS:
			break

		_18.append(_20)

	return _18.slice(0, _o7db3e11c)




static func _oab3fbad6(_22: String) -> float:
	var _23: float = float(Utils._oa95857f2(_22).get("period", _o4d13b7f5))

	return _23 if _23 > 0.0 else _o4d13b7f5



static func _oe9db5163() -> float:
	var _24: int = Modules._oa0f5cfbb if Modules._oa0f5cfbb != -1 else 0
	var _25: int = Time.get_ticks_msec() - _24



	return (posmod(_25, _od6b604d0) - posmod(_25, _o5ece1a1c) + _o5ece1a1c / 2) / 1000.0




static func is_free_sail_pattern(_26: int) -> bool:
	return _26 == Modules.SailPattern.Plain




static func is_free_hull_pattern(_27: int) -> bool:
	return _27 == Modules.HullPattern.None





static func _o18a82f24(_28: Dictionary) -> bool:
	for _29 in PARTS:
		if not str(_28.get(_29, "")).is_empty():
			return true

	return false





static func _o65d3e2af(_30: String) -> PackedColorArray:

	if _30.is_empty():
		return PackedColorArray()


	if is_custom(_30):
		return Utils._o7d232eee(Color.html(_30))

	var _31: PackedColorArray = PackedColorArray()

	for _32 in Utils._oa95857f2(_30).get("ramp", []):
		_31.append(Color.html(str(_32)))


	if _31.size() != RAMP_STEPS:
		return PackedColorArray()

	return _31




static func _o379de2ef(_33: String) -> Color:
	var _34: PackedColorArray = _o65d3e2af(_33)


	if _34.is_empty():
		return Color(0, 0, 0, 0)

	return _34[RAMP_STEPS / 2]










static func _o51ecef1a(_35: Dictionary) -> Dictionary:
	var _36: PackedColorArray = PackedColorArray()
	var _37: PackedColorArray = PackedColorArray()
	var _38: Vector4i = Vector4i.ZERO
	var _39: Vector4 = Vector4.ONE
	var _40: int = 0
	var _41: bool = Modules.GameSettings.reduced_effects

	_36.resize(PARTS.size() * RAMP_STEPS)
	_37.resize(PARTS.size() * _o7db3e11c * RAMP_STEPS)

	for _42 in range(PARTS.size()):
		var _43: String = str(_35.get(PARTS[_42], ""))
		var _44: PackedColorArray = _o65d3e2af(_43)


		if _44.is_empty():
			continue

		_40 |= 1 << _42

		for _45 in range(RAMP_STEPS):
			_36[_42 * RAMP_STEPS + _45] = _44[_45]

		var _46: int = get_motion(_43)


		if _46 == Enums.PaintMotion.None or _41:
			continue

		_38[_42] = _46
		_39[_42] = _oab3fbad6(_43)

		var _47: Array[PackedColorArray] = _o2096dbba(_43)

		for _48 in range(_47.size()):
			for _49 in range(RAMP_STEPS):
				_37[(_42 * _o7db3e11c + _48) * RAMP_STEPS + _49] = _47[_48][_49]

	return {"ramps": _36, "painted": _40, "shifts": _37, "motions": _38, "periods": _39}





static func get_mask(_50: String, _51: String) -> Texture2D:
	return Resources._oc3880461(_50, "%s_%s" % [_51, _o003ba57e]) as Texture2D











static func apply(_52: CanvasItem, _53: Texture2D, _54: Dictionary) -> void :

	if _53 == null or not _o18a82f24(_54):
		_52.material = null

		return

	var _55: ShaderMaterial = _52.material as ShaderMaterial


	if _55 == null or _55.shader != _o9cfdc54f:
		_55 = ShaderMaterial.new()
		_55.shader = _o9cfdc54f

		_52.material = _55

	var _56: Dictionary = _o51ecef1a(_54)

	_55.set_shader_parameter("paint_mask", _53)
	_55.set_shader_parameter("ramps", _56.ramps)
	_55.set_shader_parameter("painted", _56.painted)
	_55.set_shader_parameter("sail_pattern", int(_54.get(_oba96718a, 0)))
	_55.set_shader_parameter("hull_pattern", int(_54.get(_o8fe164c4, 0)))
	_55.set_shader_parameter("shifts", _56.shifts)
	_55.set_shader_parameter("motions", _56.motions)
	_55.set_shader_parameter("periods", _56.periods)
	_55.set_shader_parameter("frame_size", _o781cf218(_52))
	_55.set_shader_parameter("paint_clock", _oe9db5163())






static func tick(_57: CanvasItem, _58: float) -> void :
	var _59: ShaderMaterial = _57.material as ShaderMaterial


	if _59 == null or _59.shader != _o9cfdc54f:
		return

	_59.set_shader_parameter("paint_clock", _58)








static func _o781cf218(_60: CanvasItem) -> Vector2:
	var _61: Sprite2D = _60 as Sprite2D

	if _61 != null and _61.texture != null:
		return _61.texture.get_size() / Vector2(maxi(_61.hframes, 1), maxi(_61.vframes, 1))

	var _62: TextureRect = _60 as TextureRect
	var _63: AtlasTexture = _62.texture as AtlasTexture if _62 != null else null

	if _63 != null:
		return _63.region.size

	if _62 != null and _62.texture != null:
		return _62.texture.get_size()

	return Vector2.ONE










static func _oe3533e0b(_64: ColorRect, _65: String) -> void :

	if not _o6ba5eb75(_65) or not ResourceLoader.exists(_oeff7dffc):
		_64.material = null

		return

	var _66: Dictionary = create()

	_66[PARTS[Modules.BoatPart.Hull]] = _65

	var _67: Dictionary = _o51ecef1a(_66)
	var _68: ShaderMaterial = ShaderMaterial.new()

	_68.shader = load(_oeff7dffc) as Shader
	_68.set_shader_parameter("ramps", _67.ramps)
	_68.set_shader_parameter("shifts", _67.shifts)
	_68.set_shader_parameter("motions", _67.motions)
	_68.set_shader_parameter("periods", _67.periods)
	_68.set_shader_parameter("paint_clock", _oe9db5163())

	_64.material = _68

	_o11bed31c(_64)





static func _o11bed31c(_69: ColorRect) -> void :
	var _70: ShaderMaterial = _69.material as ShaderMaterial


	if _70 == null:
		return

	_70.set_shader_parameter("frame_size", (_69.size / _o0ec955b9).floor().max(Vector2.ONE))





static func _of1803f58(_71: ColorRect, _72: float) -> void :
	var _73: ShaderMaterial = _71.material as ShaderMaterial


	if _73 == null:
		return

	_73.set_shader_parameter("paint_clock", _72)

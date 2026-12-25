class_name Lights

extends Node2D









var light_element: PackedScene = load("res://resources/lights/light_element.tscn")




var _o6766cb39: Texture2D = load("res://images/lights/cone_light.png")



static var _o2b3a8669: Dictionary = {}




var version: int = 0







const _o92d26f94: int = 48






const _o93880e57: float = 28.0





const _o3489e16e: float = 1.15




const _oc8fbb19a: float = 250.0
const _o3519620b: float = 146.0
const _odad55251: float = 79.0


const _o168febfd: float = 0.4






const _o7ae7925f: float = 0.6
const _o38323967: float = 20.0
const _o66460989: float = 86.0




const _ob354951a: float = 0.7
const _oa5d70986: float = 2.8



const _o3a9a70ab: float = 150.0



const _obd1253a0: float = 0.8






const _o57dd6a8e: float = 0.35


const _of9d8d819: float = 30.0




const _o51f0ee4f: int = 4








func _of9afbf81(_0: String, _1: Vector2, _2: Color, _3: int = 128, _4: int = 300, _5: bool = false, _6: int = 0) -> void :




	if get_child_count() >= _o92d26f94:
		return

	if has_node(_0):
		return

	var _7: PointLight = light_element.instantiate() as PointLight

	_7.name = _0






	_7.position = _1 + Vector2(0.0, float(_6))



	if _5:
		_7.texture = _o6766cb39
		_7.cone = true





	_7.height = float(_6)



	_7.texture_scale = float(_3) / _7.distance






	if _5:
		if _6 > 0:
			apply_mounted_cone(_7, float(_6))
		else:
			_7.offset = Vector2(0.0, _o93880e57 * _7.texture_scale)

		_7.energy = _o3489e16e

	_7.flicker_speed = _4 / 40.0




	_2.a = 1.0

	add_child(_7)

	_7._oeeda4fc7(_2)

	version += 1










static func apply_mounted_cone(_8: PointLight, _9: float) -> void :
	var _10: Dictionary = _o19dad565(_9 / _8.texture_scale)

	_8.texture = _10.texture



	_8.offset = Vector2(0.0, (_10.canvas_height * 0.5 - _10.base_row) * _8.texture_scale)



static func _o19dad565(_11: float) -> Dictionary:


	var _12: int = int(_11 / 4.0)

	if _o2b3a8669.has(_12):
		return _o2b3a8669[_12]

	var _13: float = maxf(float(_12) * 4.0, 0.0)
	var _14: float = clampf(_13 * _o7ae7925f, _o38323967, _o66460989)



	var _15: float = _14 + 16.0
	var _16: float = _15 + _13
	var _17: int = int(_16 + _o3519620b + 16.0)
	var _18: int = 512

	var _19: int = _o51f0ee4f
	var _20: int = _18 / _19
	var _21: int = _17 / _19 + 1
	var _22: Image = Image.create(_20, _21, false, Image.FORMAT_RGB8)
	var _23: float = _18 * 0.5
	var _24: float = _16 - _13

	for _25 in _21:
		for _26 in _20:
			var _27: float = (_26 + 0.5) * _19
			var _28: float = (_25 + 0.5) * _19


			var _29: float = (_27 - _23) / _oc8fbb19a
			var _30: float = _o3519620b if _28 >= _16 else _odad55251
			var _31: float = (_28 - _16) / _30
			var _32: float = maxf(1.0 - sqrt(_29 * _29 + _31 * _31), 0.0)

			if _28 < _16:
				_32 *= _o168febfd + (1.0 - _o168febfd) * smoothstep(-0.75 * _odad55251, 0.0, _28 - _16)


			var _33: float = maxf(1.0 - Vector2(_27 - _23, _28 - _24).length() / _14, 0.0)


			var _34: float = 0.0

			if _28 >= _24 and _13 > 0.0:
				var _35: float = clampf((_28 - _24) / _13, 0.0, 1.0)
				var _36: float = lerpf(_14 * _ob354951a, 
					minf(_14 * _oa5d70986, _o3a9a70ab), smoothstep(0.0, 1.0, _35))


				var _37: float = smoothstep(0.0, _o57dd6a8e, 1.0 - absf(_27 - _23) / _36)

				var _38: float = lerpf(1.0, _obd1253a0, smoothstep(0.0, 1.0, _35))

				if _28 > _16:
					_38 *= 1.0 - smoothstep(0.0, _of9d8d819, _28 - _16)

				_34 = _37 * _38

			var _39: float = clampf(maxf(_32, maxf(_33, _34)), 0.0, 1.0)

			_22.set_pixel(_26, _25, Color(_39, _39, _39))



	_22.resize(_18, _17, Image.INTERPOLATE_BILINEAR)

	var _40: Dictionary = {
		texture = ImageTexture.create_from_image(_22), 
		base_row = _16, 
		canvas_height = _17, 
	}

	_o2b3a8669[_12] = _40

	return _40


func _oaccc6456(_41: Array) -> void :
	for _42 in _41:
		var _43 = get_node_or_null(str(_42))

		if _43:
			_43.queue_free()

	version += 1


func _oe3e05342() -> void :
	for _44 in get_children():
		_44.queue_free()

	version += 1

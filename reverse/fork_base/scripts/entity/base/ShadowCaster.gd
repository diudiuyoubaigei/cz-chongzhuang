class_name ShadowCaster

extends RefCounted


















var layers: Array[Sprite2D] = []


var sources: Array[Sprite2D] = []




var _of456bc25: Array = []





var masked: bool = false



var _ob4704660: Node2D = null



var blob_sprite: Sprite2D = null


var _o1fbfc579: Texture2D = null
var _o16edd1e1: Vector2 = Vector2.ZERO
var _o571bbb11: Vector2 = Vector2.ZERO


var _o0c786271: float = 0.0


var active: bool = false



var _o34323413: bool = false


var lean: Vector2 = Vector2.ZERO
var strength: float = 0.0



var _o854dec6c: float = _o5b25d05b
var _o3426d8ef: float = 0.0



var published_pivots: PackedFloat32Array = PackedFloat32Array()




var _o708602a4: Array[Transform2D] = []






var _o7ffe4ad0: PackedFloat32Array = PackedFloat32Array()
var frame_textures: Array[Texture2D] = []
var _o07a184b8: PackedInt32Array = PackedInt32Array()


static var _o9af8550f: Dictionary = {}







const _o2ee3fd48: float = 0.2



const _o635881a7: float = 0.01


const _oc0c0d1fa: float = 0.004



const _o5b25d05b: float = 0.5





const _o14b849e1: float = 4.0




const _o4b0fd4a0: float = 0.35



const _o2dc0ff49: float = 3.0


const _o0d66d21b: ShaderMaterial = preload("res://shaders/character_shadow.tres")



const _o62bee552: ShaderMaterial = preload("res://shaders/shadow_mask.tres")










func _oc1956575(_0: Sprite2D, _1: Texture2D) -> void :
	blob_sprite = _0
	_o1fbfc579 = _1
	_o16edd1e1 = _0.position
	_o571bbb11 = _0.offset
	_o0c786271 = _o16edd1e1.y + _o571bbb11.y + _o2c0a8213(_1)



	_ob4704660 = _0.get_parent() as Node2D


func _o6d817a64(_2: Sprite2D) -> void :
	if _2.texture == null:
		return

	_o0c786271 = _2.position.y + _2.offset.y + _o3856f502(_2.texture, _2.hframes, _2.vframes, _2.frame)

	_ob4704660 = _2.get_parent() as Node2D




func add_layer(_3: Sprite2D, _4: Sprite2D, _5: Node2D = null) -> void :





	OmniaCompat.set_override_snap_2d_transforms(_3)
	layers.append(_3)
	sources.append(_4)
	_of456bc25.append(_5)
	published_pivots.append(INF)
	_o708602a4.append(Transform2D())
	_o7ffe4ad0.append(1.0)
	frame_textures.append(null)
	_o07a184b8.append(0)


func _odce41f69(_6: int) -> Vector2:
	var _7: Node2D = _of456bc25[_6]

	return sources[_6].position + (_7.position if _7 != null else Vector2.ZERO)





func _ofa69f186() -> void :
	masked = true






func _o976916ca(_8: Node2D) -> void :
	for _9 in layers:
		if _9.get_parent() == null:
			_8.add_child(_9)



func _o4d0faaf2() -> Vector2:
	return _ob4704660.global_position if masked and _ob4704660 != null else Vector2.ZERO











func _o197b10fe(_10: int) -> float:
	var _11: Sprite2D = layers[_10]
	var _12: Texture2D = _11.texture

	if _12 == null:
		return 1.0

	if _12 != frame_textures[_10] or _11.vframes != _o07a184b8[_10]:
		frame_textures[_10] = _12
		_o07a184b8[_10] = _11.vframes
		_o7ffe4ad0[_10] = maxf(_12.get_height() / maxf(_11.vframes, 1.0), 1.0)

	return _o7ffe4ad0[_10]













func _oc2d5aaaf(_13: int, _14: Vector2) -> void :
	var _15: Sprite2D = layers[_13]
	var _16: Vector2 = _odce41f69(_13)
	var _17: float = _o197b10fe(_13)



	var _18: float = _o0c786271 - _16.y



	if not is_equal_approx(published_pivots[_13], _18):
		published_pivots[_13] = _18

		_15.offset = sources[_13].offset - Vector2(0.0, _18)






	var _19: Vector2 = (_14 + _16) if masked else _16





	var _20: Transform2D = Transform2D(
		Vector2(1.0, 0.0), 
		Vector2( - lean.x / _17, _o854dec6c - lean.y / _17), 
		_19 + Vector2(0.0, _18 - _o3426d8ef)
	)


	if _o708602a4[_13] == _20:
		return

	_o708602a4[_13] = _20

	_15.transform = _20



func enable() -> void :
	if active:
		return

	active = true



	if blob_sprite != null and not layers.has(blob_sprite):
		blob_sprite.visible = false

	var _21: Vector2 = _o4d0faaf2()

	for _22 in layers.size():
		layers[_22].material = _o62bee552 if masked else _o0d66d21b

		adopt_geometry(_22, _21)

	_o1340e7e2()





func _oed4c866e() -> void :
	active = false
	_o34323413 = false
	lean = Vector2.ZERO
	strength = 0.0
	_o854dec6c = _o5b25d05b
	_o3426d8ef = 0.0

	for _23 in layers.size():
		var _24: Sprite2D = layers[_23]




		_24.transform = Transform2D(Vector2(1.0, 0.0), Vector2(0.0, 1.0), _24.position)
		_24.self_modulate.a = 1.0



		_o708602a4[_23] = Transform2D(Vector2.ZERO, Vector2.ZERO, Vector2(INF, INF))

		_24.material = null












		if masked or _24 != blob_sprite:
			_24.visible = false
			_24.texture = null

	if blob_sprite == null:
		return

	blob_sprite.visible = true

	if _o1fbfc579 != null:
		blob_sprite.texture = _o1fbfc579
		blob_sprite.hframes = 1
		blob_sprite.vframes = 1
		blob_sprite.frame = 0
		blob_sprite.offset = _o571bbb11
		blob_sprite.position = _o16edd1e1
		blob_sprite.flip_h = false





func drive(_25: Vector2, _26: float, _27: float) -> void :
	if not active:
		return

	var _28: Vector2 = lean
	var _29: float = strength

	if _o34323413:
		var _30: float = clampf(_27 / _o2ee3fd48, 0.0, 1.0)

		lean = lean.lerp(_25, _30)
		strength = lerpf(strength, _26, _30)
	else:
		lean = _25
		strength = _26
		_o34323413 = true


	if lean.distance_squared_to(_28) < _o635881a7\
	and absf(strength - _29) < _oc0c0d1fa:
		return

	_o1340e7e2()





func _o1340e7e2() -> void :










	var _31: float = clampf( - lean.y / _o14b849e1, -1.0, 1.0)
	var _32: float = signf(_31) * maxf(absf(_31), _o4b0fd4a0)

	_o854dec6c = _o5b25d05b * _32


	_o3426d8ef = _o2dc0ff49 * (1.0 - _31) * 0.5



	var _33: float = strength * smoothstep(0.0, _o4b0fd4a0, absf(_31))
	var _34: Vector2 = _o4d0faaf2()

	for _35 in layers.size():
		layers[_35].self_modulate.a = _33

		_oc2d5aaaf(_35, _34)



func sync() -> void :



	var _36: bool = strength > _oc0c0d1fa and (_ob4704660 == null or _ob4704660.is_visible_in_tree())
	var _37: Vector2 = _o4d0faaf2()

	for _38 in layers.size():
		var _39: Sprite2D = layers[_38]
		var _40: Sprite2D = sources[_38]



		if _40.texture == null:
			if _39.visible:
				_39.visible = false

			continue



		var _41: Node2D = _of456bc25[_38]
		var _42: bool = _36 and _40.visible and (_41 == null or _41.visible)

		if _39.visible != _42:
			_39.visible = _42


		if not _42:
			continue



		if _39.texture != _40.texture or _39.vframes != _40.vframes:
			adopt_geometry(_38, _37)

		_oc2d5aaaf(_38, _37)

		_39.frame = _40.frame
		_39.flip_h = _40.flip_h







func adopt_geometry(_43: int, _44: Vector2) -> void :
	var _45: Sprite2D = layers[_43]
	var _46: Sprite2D = sources[_43]

	_45.texture = _46.texture
	_45.hframes = _46.hframes
	_45.vframes = _46.vframes
	_45.offset = _46.offset



	published_pivots[_43] = INF



	_45.visible = _46.texture != null and _46.is_visible_in_tree()

	if _46.texture == null:
		return

	_oc2d5aaaf(_43, _44)






static func _o2c0a8213(_47: Texture2D) -> float:
	return _o773f80fa(_47, 1, 1, 0, true)







static func _o3856f502(_48: Texture2D, _49: int, _50: int, _51: int = 0) -> float:
	return _o773f80fa(_48, _49, _50, _51, false)








static func _o773f80fa(_52: Texture2D, _53: int, _54: int, _55: int, _56: bool) -> float:
	var _57: String = "%s:%s:%s:%s:%s" % [_52.get_rid(), _53, _54, _55, _56]

	if _o9af8550f.has(_57):
		return _o9af8550f[_57]

	var _58: Image = _52.get_image()
	var _59: float = 0.0

	if _58 != null:
		var _60: int = maxi(_53, 1)
		var _61: int = _58.get_width() / _60
		var _62: int = _58.get_height() / maxi(_54, 1)
		var _63: int = (_55 % _60) * _61
		var _64: int = (_55 / _60) * _62
		var _65: int = -1
		var _66: int = -1

		for _67 in range(_64, mini(_64 + _62, _58.get_height())):
			for _68 in range(_63, mini(_63 + _61, _58.get_width())):
				if _58.get_pixel(_68, _67).a <= 0.03:
					continue

				if _65 < 0:
					_65 = _67 - _64

				_66 = _67 - _64

				break


		if _66 >= 0:
			var _69: float = (_65 + _66 + 1) * 0.5 if _56 else float(_66 + 1)

			_59 = _69 - _62 * 0.5

	_o9af8550f[_57] = _59

	return _59

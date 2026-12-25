class_name HitEffects

extends RefCounted















static var shake_tween: Tween = null
static var shake_rest_offset: Vector2 = Vector2.ZERO






const _obd4139dc: int = 55
const _o69d84f95: int = 95



const _o76999a65: float = 6.0
const _o978a5f60: float = 4.0
const _o366f4565: float = 0.18


const _o783e0479: float = 3.5
const _of75cf4a6: float = 7.0
const _ocb132396: float = 0.16


const _o337209a4: float = 0.18
const _o178730c8: float = 0.14


const _o5b60840e: float = 0.5
const _o666edf89: float = 0.9


const _oba3d2924: float = 22.0
const _oc244916d: float = 34.0
const _o6212b1aa: float = 0.22


const _od854b9e0: int = 5
const _o505f2629: int = 8
const _o6366bfc1: float = 10.0
const _oe3a9a436: float = 16.0
const _obd087a59: float = 0.14


const _oda208ff9: float = -12.0















static func _o940da029(_0: Node, _1: Node, _2: Dictionary, _3: Camera2D, _4: bool, 
		_5: bool = false) -> void :
	if _0 == null or not is_instance_valid(_0) or _0.dead:
		return

	var _6: int = _2.get("type", Modules.Hits.Normal)
	var _7: int = _2.get("damage", 0)


	if _7 <= 0 or _6 == Modules.Hits.Miss or _6 == Modules.Hits.Block:
		return

	var _8: bool = _2.get("is_aoe", false)
	var _9: bool = _6 == Modules.Hits.Critical or _6 == Modules.Hits.Cleave
	var _10: Vector2 = _od18a614f(_0, _1)
	var _11: Color = _o8e985c54(_6)







	if not Modules.GameSettings.reduced_effects and _o38eb48e1(_0):
		apply_hitstop(_0, _1, _o69d84f95 if _9 else _obd4139dc)
		_o5069ea22(_0, _10, _of75cf4a6 if _9 else _o783e0479)
		_o7385dc22(_0, _10)


	if not Modules.GameSettings.reduced_effects and _o38eb48e1(_0) and not _5:
		apply_chromatic_pulse(_0, _10, _o666edf89 if _9 else _o5b60840e)
		_o8cb319c5(_0, _11, _oc244916d if _9 else _oba3d2924)
		_oc87c0234(_0, _11, _10, _o505f2629 if _9 else _od854b9e0, _oe3a9a436 if _9 else _o6366bfc1, _8)




	if _4 and _3 != null:
		var _12: bool = _0.instance == Modules.INSTANCE

		if _9 or _12:
			var _13: float = _o76999a65 if _9 else _o978a5f60
			_od791a5f1(_3, _13, _10)






static func apply_hitstop(_14: Node, _15: Node, _16: int) -> void :
	freeze_animation(_14, _16)

	if _15 and is_instance_valid(_15) and _15 != _14:
		freeze_animation(_15, _16)



static func freeze_animation(_17: Node, _18: int) -> void :
	if _17 == null or not is_instance_valid(_17) or _17.animation == null:
		return

	var _19: AnimationPlayer = _17.animation.animation

	if _19 == null:
		return


	if _19.has_meta("hitstop_tween"):
		var _20: Tween = _19.get_meta("hitstop_tween")

		if _20 and is_instance_valid(_20):
			_20.kill()



	var _21: float = _19.speed_scale if _19.speed_scale > 0.01 else 1.0

	_19.speed_scale = 0.0

	var _22: Callable = Callable(HitEffects, "restore_animation_speed").bind(_19, _21)
	var _23: Tween = _17.create_tween()
	_23.tween_interval(_18 / 1000.0)
	_23.tween_callback(_22)

	_19.set_meta("hitstop_tween", _23)



static func restore_animation_speed(_24: AnimationPlayer, _25: float) -> void :
	if _24 and is_instance_valid(_24):
		_24.speed_scale = _25



static func apply_chromatic_pulse(_26: Node, _27: Vector2, _28: float) -> void :
	if _26.hit_flash == null:
		return

	var _29: Vector2 = _27 if _27.length() > 0.01 else Vector2.RIGHT
	_26.hit_flash.set_shader_parameter("chromatic_direction", _29)
	_26.hit_flash.set_shader_parameter("chromatic_intensity", _28)

	var _30: Tween = _26.create_tween()
	_30.tween_property(_26.hit_flash, "shader_parameter/chromatic_intensity", 0.0, 0.22)




static func _o5069ea22(_31: Node, _32: Vector2, _33: float) -> void :
	if _31.animation == null:
		return

	var _34: Vector2 = _32 if _32.length() > 0.01 else Vector2.DOWN
	var _35: Vector2 = _34.normalized() * _33

	var _36: Tween = _31.create_tween()
	_36.tween_property(_31.animation, "position", _35, _ocb132396 * 0.35).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	_36.tween_property(_31.animation, "position", Vector2.ZERO, _ocb132396 * 0.65).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN_OUT)



static func _o7385dc22(_37: Node, _38: Vector2) -> void :
	if _37.animation == null:
		return


	var _39: bool = absf(_38.x) >= absf(_38.y)
	var _40: Vector2 = Vector2(1.0 - _o337209a4, 1.0 + _o337209a4) if _39 else Vector2(1.0 + _o337209a4, 1.0 - _o337209a4)
	var _41: Vector2 = Vector2(1.0 + _o337209a4 * 0.4, 1.0 - _o337209a4 * 0.4) if _39 else Vector2(1.0 - _o337209a4 * 0.4, 1.0 + _o337209a4 * 0.4)

	var _42: Tween = _37.create_tween()
	_42.tween_property(_37.animation, "scale", _40, _o178730c8 * 0.35).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	_42.tween_property(_37.animation, "scale", _41, _o178730c8 * 0.35).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN_OUT)
	_42.tween_property(_37.animation, "scale", Vector2.ONE, _o178730c8 * 0.3).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)




static func _od791a5f1(_43: Camera2D, _44: float, _45: Vector2) -> void :

	if Modules.GameSettings.reduced_effects:
		return



	if shake_tween and shake_tween.is_valid():
		shake_tween.kill()
		_43.offset = shake_rest_offset
	else:
		shake_rest_offset = _43.offset

	var _46: Vector2 = shake_rest_offset
	var _47: Vector2 = _45 if _45.length() > 0.01 else Vector2.RIGHT
	var _48: Tween = _43.create_tween()
	shake_tween = _48


	var _49: Vector2 = _46 + _47.normalized() * _44
	_48.tween_property(_43, "offset", _49, _o366f4565 * 0.15).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)


	for _50 in range(3):
		var _51: float = 1.0 - (float(_50 + 1) / 4.0)
		var _52: Vector2 = Vector2(randf_range(-1.0, 1.0), randf_range(-1.0, 1.0)) * _44 * _51
		_48.tween_property(_43, "offset", _46 + _52, _o366f4565 * 0.2).set_trans(Tween.TRANS_SINE)

	_48.tween_property(_43, "offset", _46, _o366f4565 * 0.25).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)


static func _o8cb319c5(_53: Node, _54: Color, _55: float) -> void :
	var _56: Shockwave = Shockwave.new()

	_56.position = Vector2(0, _oda208ff9)
	_56.z_index = 10
	_56._o9c6c82d3 = _55
	_56.duration = _o6212b1aa
	_56.ring_color = _54

	_53.add_child(_56)



static func _oc87c0234(_57: Node, _58: Color, _59: Vector2, _60: int, _61: float, _62: bool) -> void :
	var _63: ImpactStreaks = ImpactStreaks.new()

	_63.position = Vector2(0, _oda208ff9)
	_63.z_index = 11
	_63._o92a13a80 = _60
	_63._oa4a4ca41 = _61
	_63.duration = _obd087a59
	_63._o3b9381fc = _58
	_63._o87f32e2d = Vector2.ZERO if _62 else _59

	_57.add_child(_63)



static func _oda37dd8e(_64: Node) -> void :
	for _65 in _64.get_children():
		if _65 is Shockwave or _65 is ImpactStreaks:
			_65.queue_free()






static func _o38eb48e1(_66: Node) -> bool:
	var _67: CanvasItem = _66 as CanvasItem

	return _67 == null or _67.visibility_layer != 0




static func _od18a614f(_68: Node, _69: Node) -> Vector2:
	if _69 == null or not is_instance_valid(_69) or _69 == _68:
		return Vector2.DOWN

	var _70: Vector2 = _68.position - _69.position

	if _70.length() < 0.01:
		return Vector2.DOWN

	return _70.normalized()



static func _o8e985c54(_71: int) -> Color:
	match _71:
		Modules.Hits.Critical:
			return Color(1.0, 0.95, 0.55, 1.0)
		Modules.Hits.Cleave:
			return Color(1.0, 0.75, 0.35, 1.0)
		Modules.Hits.Poison:
			return Color(0.35, 0.85, 0.4, 1.0)
		Modules.Hits.Burning:
			return Color(1.0, 0.65, 0.15, 1.0)
		Modules.Hits.Freezing:
			return Color(0.45, 0.9, 1.0, 1.0)
		Modules.Hits.Splash:
			return Color(Modules._oeec23d33[Modules.Element.Water])
		Modules.Hits.Terror:
			return Color(0.55, 0.3, 0.8, 1.0)
		Modules.Hits.Explosive:
			return Color(1.0, 0.55, 0.15, 1.0)
		_:
			return Color(1.0, 0.95, 0.85, 1.0)









class Shockwave extends Node2D:
	var _o9c6c82d3: float = 22.0
	var duration: float = 0.22
	var ring_color: Color = Color.WHITE
	var elapsed: float = 0.0

	func _process(_72: float) -> void :
		elapsed += _72

		if elapsed >= duration:
			queue_free()
			return

		queue_redraw()

	func _draw() -> void :
		var _73: float = clampf(elapsed / duration, 0.0, 1.0)
		var _74: float = lerpf(_o9c6c82d3 * 0.25, _o9c6c82d3, _73)
		var _75: float = 1.0 - _73
		var _76: Color = Color(ring_color.r, ring_color.g, ring_color.b, _75 * 0.9)
		var _77: float = lerpf(2.5, 0.5, _73)

		draw_arc(Vector2.ZERO, _74, 0, TAU, 24, _76, _77, true)




class ImpactStreaks extends Node2D:
	var _o92a13a80: int = 5
	var _oa4a4ca41: float = 10.0
	var duration: float = 0.14
	var _o3b9381fc: Color = Color.WHITE
	var _o87f32e2d: Vector2 = Vector2.ZERO
	var elapsed: float = 0.0
	var _o1598bf4a: Array[float] = []
	var _o92e05453: Array[float] = []

	func _ready() -> void :

		var _78: float = _o87f32e2d.angle() if _o87f32e2d.length() > 0.01 else 0.0
		var _79: bool = _o87f32e2d.length() > 0.01

		for _80 in range(_o92a13a80):
			var _81: float

			if _79:

				_81 = _78 + randf_range(-1.22, 1.22)
			else:
				_81 = randf_range(0.0, TAU)

			_o1598bf4a.append(_81)
			_o92e05453.append(_oa4a4ca41 * randf_range(0.7, 1.2))

	func _process(_82: float) -> void :
		elapsed += _82

		if elapsed >= duration:
			queue_free()
			return

		queue_redraw()

	func _draw() -> void :
		var _83: float = clampf(elapsed / duration, 0.0, 1.0)
		var _84: float = 1.0 - _83
		var _85: float = lerpf(1.5, 4.0, _83)
		var _86: Color = Color(_o3b9381fc.r, _o3b9381fc.g, _o3b9381fc.b, _84)

		for _87 in range(_o1598bf4a.size()):
			var _88: Vector2 = Vector2.RIGHT.rotated(_o1598bf4a[_87])
			var _89: Vector2 = _88 * (_85 + _o92e05453[_87] * (1.0 - _83 * 0.5))
			var _90: Vector2 = _88 * _85

			draw_line(_90, _89, _86, lerpf(1.8, 0.6, _83), true)

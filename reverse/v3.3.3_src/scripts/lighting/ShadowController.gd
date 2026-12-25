class_name ShadowController

extends Node2D



















@onready var mask_viewport: SubViewport = $"Shadow Mask"



@onready var mask_world: Node2D = $"Shadow Mask/World"


@onready var _ob5b6f24e: Sprite2D = $"Shadow Composite"






var game: Game


var enabled: bool = true


var _ofdbea272: int = 0



var blended_lean: Vector2 = Vector2.ZERO
var _o16b77a2c: float = 0.0






var lamp_positions: PackedVector2Array = PackedVector2Array()
var _o57889176: PackedFloat32Array = PackedFloat32Array()
var _ofd12db61: PackedFloat32Array = PackedFloat32Array()


var _o5b8895c3: Array[bool] = []



var _o21e194fb: PackedFloat32Array = PackedFloat32Array()



var _oc8254142: Array = []



var carried_positions: PackedVector2Array = PackedVector2Array()
var _o1d64c812: PackedFloat32Array = PackedFloat32Array()
var _oee98f495: PackedFloat32Array = PackedFloat32Array()




var _o3d27cd99: Array = []


var lamps_active: bool = true



var _ocb099ee0: int = -1
var _o3e0cc051: int = -1





var _o4dc20f8c: Dictionary = {}



var _o1c7003c9: GlowController = null








const _o0f6cf15b: float = 256.0







const _of9e3048e: float = 40.0



const _o0bf6a89c: float = 10.0



const _o70b07e68: float = 0.45






const _o3529d742: float = 3.0



const _ofd762bcd: float = 0.4



const _oca0e8e31: float = 1.0


const _o2537afeb: float = 0.2


const _oe6a787e5: float = 30.0



const _oe3816144: float = -0.45







const _oe433ba9e: float = -1.1


const _od8177988: float = 44.0



const _oee2b23e2: float = 13.0


const _oba0845b7: float = 0.32


const _oc81be379: float = 0.6
















const _o8d0fa3ef: int = 1






const _o0cc0f155: int = 3


const _o5c464963: Vector2 = Vector2(0.0, -5.0)


const _o1e1a30aa: float = 0.5





const _o47606be3: float = 4.0




const _ob2b95e20: float = 0.4





const _oea6675f7: float = 0.584
const _oa6633b19: float = 0.316








const _ob31301e1: float = 2.0





const _od603e1c8: int = 5
const _o53fda42b: float = 2.0





const _oc44648d7: int = 1500






func _ready() -> void :
	game = get_parent() as Game

	_ob5b6f24e.texture = mask_viewport.get_texture()




	RenderingServer.frame_pre_draw.connect(_od6dc6e1e)

	set_enabled(Modules.GameSettings.shadows_enabled)







func _o5fada110() -> Node2D:
	return mask_world




func _od6dc6e1e() -> void :
	if not enabled or not is_inside_tree():
		return

	var _0: Transform2D = get_viewport().get_canvas_transform()
	var _1: Vector2i = Vector2i(get_viewport().get_visible_rect().size) / _o8d0fa3ef

	if mask_viewport.size != _1:
		mask_viewport.size = _1






	mask_world.transform = Transform2D(Vector2(1.0 / _o8d0fa3ef, 0.0), Vector2(0.0, 1.0 / _o8d0fa3ef), Vector2.ZERO) * _0
	_ob5b6f24e.transform = _0.affine_inverse() * Transform2D(Vector2(_o8d0fa3ef, 0.0), Vector2(0.0, _o8d0fa3ef), Vector2.ZERO)






func set_enabled(_2: bool) -> void :
	enabled = _2

	set_process(enabled)



	mask_viewport.render_target_update_mode = \
	SubViewport.UPDATE_ALWAYS if enabled else SubViewport.UPDATE_DISABLED
	_ob5b6f24e.visible = enabled


	if not enabled:
		clear_all_shadows()


func clear_all_shadows() -> void :
	if game == null or game.entities == null:
		return




	for _3 in game.entities.entities.values():
		var _4: Character = _3 as Character

		if _4 != null:
			var _5: CharacterAnimation = _4.animation as CharacterAnimation

			if _5 != null:
				_5.disable_dynamic_shadow()

			continue

		var _6: ResourceEntity = _3 as ResourceEntity

		if _6 != null:
			_6.shadow_caster._oed4c866e()



func _oc811e6d7(_7: ShadowCaster, _8: Node2D, _9: float, _10: Vector2, _11: float, _12: float) -> void :
	blend_shadow(_8.global_position, _9, _10, _11, _8)

	_7.drive(blended_lean, _o16b77a2c, _12)




func _ofd90871e(_13: Node) -> CharacterAnimation:
	var _14: Character = _13 as Character

	if _14 == null or not _14.visible:
		return null

	var _15: CharacterAnimation = _14.animation as CharacterAnimation

	if _15 == null or _15 is BossAnimationBase:
		return null

	if _15._oac535964 or _15.shadow_sprite == null:
		return null

	return _15





func _o65ec4b04(_16: Node) -> ResourceEntity:
	var _17: ResourceEntity = _16 as ResourceEntity

	if _17 == null or not _17.visible:
		return null

	return _17 if _17._o42ea4f76() else null



func _oe0dd97fe() -> void :
	lamps_active = game.lights.visible



	if game.lights.version != _ocb099ee0 or game.lights.get_child_count() != _o3e0cc051:
		rebuild_lamp_snapshot()

	carried_positions.clear()
	_o1d64c812.clear()
	_oee98f495.clear()
	_o3d27cd99.clear()

	for _18 in game.entities.entities.values():
		if not _18.is_player():
			continue


		if _18.light != null and _18.light.is_visible_in_tree():
			carried_positions.append(_18.light.global_position)
			_o1d64c812.append(_o0f6cf15b * _18.light.texture_scale)
			_oee98f495.append(_18.light.energy)
			_o3d27cd99.append(_18)






func rebuild_lamp_snapshot() -> void :
	lamp_positions.clear()
	_o57889176.clear()
	_ofd12db61.clear()
	_o5b8895c3.clear()
	_o21e194fb.clear()
	_oc8254142.clear()
	_o4dc20f8c.clear()

	for _19 in game.lights.get_children():
		var _20: PointLight = _19 as PointLight

		if _20 == null or not _20.visible:
			continue

		lamp_positions.append(_20.global_position)
		_o57889176.append(_o0f6cf15b * _20.texture_scale)
		_ofd12db61.append(_20.default_energy if _20.default_energy > 0.0 else _20.energy)
		_o5b8895c3.append(_20.cone)
		_o21e194fb.append(_20.height)
		_oc8254142.append(_20)

	_ocb099ee0 = game.lights.version
	_o3e0cc051 = game.lights.get_child_count()














func blend_shadow(_21: Vector2, _22: float, _23: Vector2, _24: float, _25: Node2D) -> void :
	var _26: Vector2 = Vector2.ZERO
	var _27: float = 0.0
	var _28: float = 0.0




	var _29: float = 0.0





	if _24 > 0.0:
		_26 = _23 * _24
		_27 = _24
		_28 = _24

	var _30: float = lerpf(_ofd762bcd, _oca0e8e31, _22)




	if lamps_active and not lamp_positions.is_empty():
		var _31: Vector2i = Vector2i((_21 / MapParser.tile_size).floor())
		var _32: Variant = _o4dc20f8c.get(_31)

		if _32 == null:
			_32 = _o362eedb0(_31)
			_o4dc20f8c[_31] = _32

		if _32[1] > 0.0:


			var _33: float = 1.0
			var _34: int = _32[5]

			if _34 >= 0 and is_instance_valid(_oc8254142[_34]):
				_33 = (_oc8254142[_34] as PointLight).energy / maxf(_ofd12db61[_34], 0.001)

			_26 += _32[0]
			_27 += _32[1]
			_28 = maxf(_28, clampf(_32[2] * _33 * _30, 0.0, 1.0))


	for _35 in carried_positions.size():



		if _o3d27cd99[_35] == _25:
			continue

		var _36: float = _o1d64c812[_35]

		if _36 <= 0.0:
			continue

		var _37: Vector2 = _21 - carried_positions[_35]
		var _38: float = _37.length_squared()

		if _38 >= _36 * _36:
			continue

		var _39: float = sqrt(_38)
		var _40: float = _oee98f495[_35] * (1.0 - _39 / _36)
		var _41: Vector2 = _of478124f(_37, _39, _36)

		var _42: float = pow(_40, _ob31301e1)

		_26 += _41 * _42
		_27 += _42
		_28 = maxf(_28, clampf(_40 * _30, 0.0, 1.0))








	if _o1c7003c9 != null and _o1c7003c9.active:
		var _43: float = float(_od603e1c8 * MapParser.tile_size)
		var _44: Vector2 = _21 / MapParser.tile_size - Vector2(0.5, 0.5)
		var _45: Vector2i = Vector2i(_44.floor())
		var _46: Vector2 = _44 - Vector2(_45)
		var _47: Vector2 = Vector2.ZERO

		for _48 in 4:
			var _49: Vector2i = Vector2i(_48 & 1, _48 >> 1)
			var _50: Vector3 = _o1c7003c9._o4508a1db(_45 + _49, _od603e1c8)



			if _50.z < 0.0:
				continue

			var _51: float = absf(1.0 - float(_49.x) - _46.x) * absf(1.0 - float(_49.y) - _46.y)

			_47 += Vector2(_50.x, _50.y) * _51
			_29 += (1.0 - _50.z / _43) * _51



		if _29 > 0.0 and _47.length_squared() > 0.001:
			var _52: float = _o53fda42b * clampf(_29, 0.0, 1.0)
			var _53: float = (1.0 - clampf(_29, 0.0, 1.0)) * _43
			var _54: Vector2 = _of478124f(_47, _53, _43)

			_26 += _54 * _52
			_27 += _52
			_28 = maxf(_28, clampf(_52 * _30, 0.0, 1.0))


	if _27 <= 0.0:
		blended_lean = _o5c464963
		_o16b77a2c = _o1e1a30aa

		return

	var _55: Vector2 = _26 / _27












	blended_lean = _o5c464963.lerp(_55, clampf(_55.length() / _o47606be3, 0.0, 1.0))






	blended_lean.y = minf(blended_lean.y, lerpf(_o3529d742, _of9e3048e, clampf(_29, 0.0, 1.0)))





	_o16b77a2c = maxf(_28, _o1e1a30aa) if _24 > 0.0 else _28








func _o362eedb0(_56: Vector2i) -> Array:
	var _57: Vector2 = (Vector2(_56) + Vector2(0.5, 0.5)) * MapParser.tile_size
	var _58: Vector2 = Vector2.ZERO
	var _59: float = 0.0
	var _60: float = 0.0
	var _61: Vector2 = Vector2.ZERO
	var _62: float = 0.0
	var _63: int = -1

	for _64 in lamp_positions.size():
		var _65: float = _o57889176[_64]

		if _65 <= 0.0:
			continue

		var _66: Vector2 = _57 - lamp_positions[_64]
		var _67: Vector2 = _66




		if _o5b8895c3[_64]:
			_67.y /= _oa6633b19 if _66.y < 0.0 else _oea6675f7

		var _68: float = _67.length_squared()

		if _68 >= _65 * _65:
			continue

		var _69: float = sqrt(_68)
		var _70: float = _ofd12db61[_64] * (1.0 - _69 / _65)
		var _71: Vector2 = _of478124f(_66, _69, _65)






		if _o5b8895c3[_64]:
			var _72: float = _66.length()

			if _72 > 0.001:
				var _73: float = smoothstep(0.0, 1.0, (_66.y / _72 + 1.0) * 0.5)

				_70 *= _ob2b95e20 + (1.0 - _ob2b95e20) * _73

			if _o21e194fb[_64] > 0.0:
				_71 *= smoothstep(0.0, _o21e194fb[_64], _72)

		var _74: float = pow(_70, _ob31301e1)

		_58 += _71 * _74
		_59 += _74
		_60 = maxf(_60, _70)

		if _70 > _62:
			_62 = _70
			_61 = _71
			_63 = _64

	return [_58, _59, _60, _61, _62, _63]






func _of478124f(_75: Vector2, _76: float, _77: float) -> Vector2:

	var _78: Vector2 = Vector2(_75.x, _75.y * _o70b07e68)

	if _78.length_squared() < 0.001:
		return _o5c464963

	var _79: float = clampf(_76 / maxf(_77, 1.0), 0.0, 1.0)




	return _78.normalized() * lerpf(_o0bf6a89c, _of9e3048e, _79)





func _o82c20f5d() -> float:
	if game.is_indoor or game.has_overlay:
		return 1.0

	if game.diurnal_cycle == Modules.DiurnalCycles.Night:
		return 1.0

	return 1.0 - _odaf62707(game.diurnal_progress)





func _oa196c361() -> bool:
	if game.is_indoor or game.has_overlay:
		return false

	return game.diurnal_cycle != Modules.DiurnalCycles.Night



func _oe82f531b(_80: float) -> Vector2:
	var _81: float = _odaf62707(_80)
	var _82: float = lerpf(1.0, -1.0, _oc3e43c43(_80))




	var _83: float = lerpf(_oe3816144, _oe433ba9e, _81)
	var _84: Vector2 = Vector2(_82, _83)

	if _84.length_squared() < 0.001:
		return _o5c464963

	return _84.normalized() * lerpf(_od8177988, _oee2b23e2, _81)


func _oa4e32162(_85: float) -> float:
	return lerpf(_oba0845b7, _oc81be379, _odaf62707(_85))


func _oc3e43c43(_86: float) -> float:
	var _87: float = 1.0 - _o2537afeb

	return clampf((_86 - _o2537afeb) / _87, 0.0, 1.0)


func _odaf62707(_88: float) -> float:
	return 1.0 - absf(_oc3e43c43(_88) * 2.0 - 1.0)


func _exit_tree() -> void :
	if RenderingServer.frame_pre_draw.is_connected(_od6dc6e1e):
		RenderingServer.frame_pre_draw.disconnect(_od6dc6e1e)


func _process(_89: float) -> void :
	if not enabled or game == null or game.entities == null:
		return

	_oe0dd97fe()



	_o1c7003c9 = game.map.emission.glow if game.map != null and game.map.emission != null else null

	_ofdbea272 = (_ofdbea272 + 1) % _o0cc0f155


	var _90: float = _89 * _o0cc0f155
	var _91: float = _o82c20f5d()
	var _92: Vector2 = _oe82f531b(game.diurnal_progress)
	var _93: float = _oa4e32162(game.diurnal_progress) if _oa196c361() else 0.0


	var _94: bool = _o1c7003c9 != null and _o1c7003c9.active\
	and _o1c7003c9.mask_cells.size() >= _oc44648d7

	for _95 in game.entities.entities.values():



		if _95._oecdf74c0 % _o0cc0f155 != _ofdbea272:
			continue

		var _96: CharacterAnimation = _ofd90871e(_95)

		if _96 != null:





			if _95.dead:
				_96._odf1d19c7(_96.shadow_caster.lean, 0.0, _90)
				continue



			if _94 and _95 != game.player:
				_96._odf1d19c7(_96.shadow_caster.lean, 0.0, _90)
				continue



			if _96.shadow_caster.masked:
				_96.shadow_caster._o976916ca(mask_world)

			_96._ocfb1d2b8()

			_oc811e6d7(_96.shadow_caster, _95, _91, _92, _93, _90)

			continue

		var _97: ResourceEntity = _o65ec4b04(_95)

		if _97 == null:
			continue

		_97.shadow_caster.enable()


		if _94:
			_97.shadow_caster.drive(_97.shadow_caster.lean, 0.0, _90)
			_97.shadow_caster.sync()
			continue

		_oc811e6d7(_97.shadow_caster, _95, _91, _92, _93, _90)



		_97.shadow_caster.sync()

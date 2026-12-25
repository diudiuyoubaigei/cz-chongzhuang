extends GutTest









const _od46bbef3: PackedScene = preload("res://scenes/entities/rig_npc.tscn")



const _o8986e5d9: Array[String] = ["Legs", "Legplates", "Boots", "Chest", "Chestplate"]


const _o8441d730: Array[String] = ["Chest", "Chestplate"]



const _o23d79682: int = 3
const _oa7e46e82: int = 2
const _o1226ecb3: int = 2



const _o14a54177: Array[String] = ["Eyes", "Hair", "Helmet", "HelmetSkin"]


const _o3d414831: float = 0.2


const _ob44e608c: String = "idle_down"






func _od7f859bd() -> void :
	var _0: Dictionary = _oa562541a()

	for _1 in _0:
		var _2: Dictionary = _0[_1]

		assert_not_null(Resources._o3b24dc59(Resources._o4d5f6938, int(_2.skin_type), int(_2.skin_colour)), "%s: no skin" % _1)
		assert_not_null(Resources._o3b24dc59(Resources._o50284d46, int(_2.hair_type), int(_2.hair_colour)), "%s: no hair" % _1)
		assert_not_null(Resources._o3b24dc59(Resources._offdc30a4, int(_2.eyes_type), int(_2.eyes_colour)), "%s: no eyes" % _1)
		assert_not_null(Resources._o3b24dc59(Resources._o761a1d5f, int(_2.chest_type), int(_2.chest_colour)), "%s: no chest" % _1)
		assert_not_null(Resources._o3b24dc59(Resources._o5aa8c843, int(_2.legs_type)), "%s: no legs" % _1)

	assert_gt(_0.size(), 0, "no NPC carries an appearance")


func _oe972be81() -> void :
	var _3: Dictionary = _oa562541a()

	for _4 in _3:
		var _5: Array[int] = _o0574f3c1(_o48328451(_3[_4]))
		var _6: int = _5.filter( func(_7: int) -> bool: return _7 >= _o1226ecb3).size()

		assert_gte(_6, _oa7e46e82, "%s: two legs read on %d of the bottom rows %s" % [_4, _6, _5])

	assert_gt(_3.size(), 0, "no NPC carries an appearance")



func _o428fed2c() -> void :
	var _8: Dictionary = _oa562541a()

	for _9 in _8:
		var _10: float = _ob2509b24(_o48328451(_8[_9]))

		assert_gte(_10, _o3d414831, "%s: the head is %.2f light, too near the outline" % [_9, _10])

	assert_gt(_8.size(), 0, "no NPC carries an appearance")


func _oa562541a() -> Dictionary:
	var _11: Dictionary = {}

	for _12 in Utils.npc_definitions:
		var _13: Dictionary = Utils.npc_definitions[_12]


		if "appearance" in _13:
			_11[_12] = _13.appearance

	return _11





func _o48328451(_14: Dictionary) -> PlayerAnimation:
	var _15: NPC = _od46bbef3.instantiate() as NPC

	add_child_autofree(_15)
	_15.apply_appearance(_14)

	return _15.animation as PlayerAnimation






func _o0574f3c1(_16: PlayerAnimation) -> Array[int]:
	var _17: int = _ofb3f7746(_16)
	var _18: Image = _o0bb8ca78(_16.base_sprite, _17)
	var _19: Vector2i = _18.get_size()
	var _20: Image = _18.duplicate() as Image
	var _21: Image = Image.create(_19.x, _19.y, false, Image.FORMAT_RGBA8)

	for _22 in _o8986e5d9:
		blend_layer(_16, _22, _17, _20)


		if _22 in _o8441d730:
			blend_layer(_16, _22, _17, _21)

	var _23: int = _o5050c43b(_18)
	var _24: Array[int] = []

	for _25 in range(_23 - _o23d79682 + 1, _23 + 1):
		var _26: int = 0
		var _27: bool = false

		for _28 in _19.x:
			var _29: Color = _20.get_pixel(_28, _25)
			var _30: bool = _29.a > 0.0 and _21.get_pixel(_28, _25).a == 0.0 and _29.get_luminance() >= _o3d414831


			if _30 and not _27:
				_26 += 1

			_27 = _30

		_24.append(_26)

	return _24






func _ob2509b24(_31: PlayerAnimation) -> float:
	var _32: int = _ofb3f7746(_31)
	var _33: Image = _o0bb8ca78(_31.base_sprite, _32)
	var _34: Vector2i = _33.get_size()
	var _35: Image = _33.duplicate() as Image
	var _36: Image = Image.create(_34.x, _34.y, false, Image.FORMAT_RGBA8)

	for _37 in _o14a54177 + _o8441d730:

		blend_layer(_31, _37, _32, _36 if _37 in _o8441d730 else _35)

	var _38: int = _o62961ce1(_36)
	var _39: Array[float] = []


	for _40 in range(1, _38 if _38 >= 0 else _34.y - 1):
		for _41 in range(1, _34.x - 1):

			if is_inside(_33, Vector2i(_41, _40)):
				_39.append(_35.get_pixel(_41, _40).get_luminance())


	if _39.is_empty():
		return 0.0

	_39.sort()

	return _39[_39.size() / 2]








func blend_layer(_42: PlayerAnimation, _43: String, _44: int, _45: Image) -> void :
	var _46: Sprite2D = _42.base_sprite.get_node(_43) as Sprite2D


	if not _46.visible or _46.texture == null:
		return

	var _47: Image = _o0bb8ca78(_46, _44)


	var _48: Vector2i = (_45.get_size() - _47.get_size()) / 2

	_45.blend_rect(_47, Rect2i(Vector2i.ZERO, _47.get_size()), _48)





func _ofb3f7746(_49: PlayerAnimation) -> int:
	_49.animation.play(_ob44e608c)
	_49.animation.seek(0.0, true)

	return _49.base_sprite.frame





func is_inside(_50: Image, _51: Vector2i) -> bool:
	for _52 in [Vector2i.ZERO, Vector2i.LEFT, Vector2i.RIGHT, Vector2i.UP, Vector2i.DOWN]:
		if _50.get_pixelv(_51 + _52).a == 0.0:
			return false

	return true






func _o0bb8ca78(_53: Sprite2D, _54: int) -> Image:
	var _55: Image = Image.load_from_file(ProjectSettings.globalize_path(_53.texture.resource_path))
	var _56: Vector2i = Vector2i(_55.get_width() / _53.hframes, _55.get_height() / _53.vframes)
	var _57: Vector2i = Vector2i(_54 % _53.hframes, _54 / _53.hframes)

	_55.convert(Image.FORMAT_RGBA8)

	return _55.get_region(Rect2i(_57 * _56, _56))





func _o62961ce1(_58: Image) -> int:
	for _59 in _58.get_height():
		for _60 in _58.get_width():
			if _58.get_pixel(_60, _59).a > 0.0:
				return _59

	return -1





func _o5050c43b(_61: Image) -> int:
	for _62 in range(_61.get_height() - 1, -1, -1):
		for _63 in _61.get_width():
			if _61.get_pixel(_63, _62).a > 0.0:
				return _62

	return -1

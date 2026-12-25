class_name ProfileLook

extends RefCounted











var frame: NinePatchRect
var container: Control


var header: PanelContainer


var banner: ProfileBanner






const _o616c4e37: String = "default"



const _oe32934c8: int = 0
const _o4d239920: int = 6


const _o90bc56bc: Dictionary = {
	"stretch": NinePatchRect.AXIS_STRETCH_MODE_STRETCH, 
	"tile": NinePatchRect.AXIS_STRETCH_MODE_TILE, 
	"tile_fit": NinePatchRect.AXIS_STRETCH_MODE_TILE_FIT
}





const _ocee80c92: Vector2 = Vector2(0.9, 0.07)
const _of084915f: float = 0.2
const _o80996199: Vector2 = Vector2(0.458, 0.494)



const _o2c1962dd: float = 0.62
const _o3ecef005: float = 0.42
const _o9a6dae4e: float = 0.55


const _od47f035f: float = 0.55


const _o476888dd: StyleBoxTexture = preload("res://styles/frames/header.tres")


const _o0e7fb7f2: Shader = preload("res://shaders/gradient_tint.gdshader")
const _o19462393: int = 1


const _od9a5796d: float = 4.0











func _init(_0: NinePatchRect, _1: Control, _2: PanelContainer, _3: ProfileBanner) -> void :
	frame = _0
	container = _1
	header = _2
	banner = _3







func apply(_4: String, _5: String, _6: int, _7: int) -> void :
	apply_frame(_oa2d2261a("frames", _4), _6)
	_o204365d0(banner, _oa2d2261a("banners", _5), _6, _7)





func _o85a1bfe5(_8: Dictionary) -> void :
	apply(
		str(_8.get("frame", _o616c4e37)), str(_8.get("banner", _o616c4e37)), 
		int(_8.get("primary", _ob01b1325(_oe32934c8))), 
		int(_8.get("accent", _ob01b1325(_o4d239920))))





func apply_frame(_9: Dictionary, _10: int) -> void :
	var _11: Dictionary = _o98e1e17b(frame, _9, _10)


	if _11.is_empty():
		return

	var _12: Array = _11.get("inset", [])


	if _12.size() == 4:
		container.offset_left = int(_12[0])
		container.offset_top = int(_12[1])
		container.offset_right = - int(_12[2])
		container.offset_bottom = - int(_12[3])

	_o0f5a5a62(_11, _10)






func _o0f5a5a62(_13: Dictionary, _14: int) -> void :
	var _15: Texture2D = Resources._o005afcda(str(_13.get("header", "")))


	if _15 == null:
		header.add_theme_stylebox_override("panel", _o476888dd)
		header.material = null

		return

	var _16: StyleBoxTexture = _o476888dd.duplicate() as StyleBoxTexture

	_16.texture = _15

	header.add_theme_stylebox_override("panel", _16)


	_o4ce075de(header, str(_13.get("tint", "none")), _14, _od47f035f)
	_o04dc16cc(header, _13, _o3ecef005)





static func _oa2d2261a(_17: String, _18: String) -> Dictionary:
	var _19: Dictionary = Utils.profile_definitions.get(_17, {})

	return _19.get(_18, _19.get(_o616c4e37, {}))








static func _o98e1e17b(_20: NinePatchRect, _21: Dictionary, _22: int) -> Dictionary:
	var _23: Texture2D = Resources._o005afcda(str(_21.get("texture", "")))
	var _24: Dictionary = _oa2d2261a("frames", _o616c4e37)


	if _23 == null and _21 != _24:
		return _o98e1e17b(_20, _24, _22)


	if _23 == null:
		return {}

	var _25: Array = _21.get("patchMargin", [])
	var _26: NinePatchRect.AxisStretchMode = _o90bc56bc.get(_21.get("stretch", "stretch"), NinePatchRect.AXIS_STRETCH_MODE_STRETCH)

	_20.texture = _23
	_20.axis_stretch_horizontal = _26
	_20.axis_stretch_vertical = _26


	if _25.size() == 4:
		_20.patch_margin_left = int(_25[0])
		_20.patch_margin_top = int(_25[1])
		_20.patch_margin_right = int(_25[2])
		_20.patch_margin_bottom = int(_25[3])

	_o4ce075de(_20, str(_21.get("tint", "none")), _22)
	_o04dc16cc(_20, _21, _o2c1962dd)

	return _21










static func _o204365d0(_27: ProfileBanner, _28: Dictionary, _29: int, _30: int) -> void :

	if _28.is_empty():
		_28 = {"tint": "gradient"}

	var _31: String = str(_28.get("tint", "none"))
	var _32: Texture2D = Resources._o005afcda(str(_28.get("texture", "")))
	var _33: Array = _28.get("focus", [])

	_27.cut = _32 != null and _33.size() == 2


	if _27.cut:
		_27.focus = Vector2(float(_33[0]), float(_33[1]))


	if _32 != null:
		_27.add_theme_stylebox_override("panel", _o01741871(_32, _28))

	else:
		_27.add_theme_stylebox_override("panel", _27.plain_style)


	if _31 == "gradient":
		return _o6a1aef4f(_27, _oe25a28c5(_29), _oe25a28c5(_30))

	_o4ce075de(_27, _31, _29)
	_o04dc16cc(_27, _28, _o9a6dae4e)
	_o86e49774(_27, _30)

	_27.fit_cut()






static func _o01741871(_34: Texture2D, _35: Dictionary) -> StyleBoxTexture:
	var _36: StyleBoxTexture = StyleBoxTexture.new()
	var _37: Array = _35.get("patchMargin", [])

	_36.texture = _34
	_36.set_content_margin_all(_od9a5796d)


	if _37.size() == 4:
		_36.texture_margin_left = int(_37[0])
		_36.texture_margin_top = int(_37[1])
		_36.texture_margin_right = int(_37[2])
		_36.texture_margin_bottom = int(_37[3])

	return _36









static func _o4ce075de(_38: CanvasItem, _39: String, _40: int, _41: float = 1.0) -> void :
	var _42: ShaderMaterial = _38.material as ShaderMaterial



	if _42 == null or _42.shader != _o0198831a(_39):
		_38.material = null

	match _39:

		"banner":
			var _43: Color = Utils._o422308ac(_40)

			_43.a *= _41

			Utils._o163fc5af(_38, _43)


		"palette":
			Utils._o14c02072(_38, _40, _o80996199)
			_o95714b19(_38)





static func _o95714b19(_44: CanvasItem) -> void :
	var _45: ShaderMaterial = _44.material as ShaderMaterial


	if _45 == null:
		return

	_45.set_shader_parameter("material_hue", _ocee80c92.x)
	_45.set_shader_parameter("material_hue_range", _ocee80c92.y)
	_45.set_shader_parameter("grey_saturation", _of084915f)







static func _o04dc16cc(_46: CanvasItem, _47: Dictionary, _48: float) -> void :
	var _49: ShaderMaterial = _46.material as ShaderMaterial


	if _49 == null or _49.shader != _o0198831a("banner"):
		return

	_49.set_shader_parameter("grey_reference", _48 if bool(_47.get("grey", false)) else 0.0)





static func _o86e49774(_50: CanvasItem, _51: int) -> void :
	var _52: ShaderMaterial = _50.material as ShaderMaterial


	if _52 == null or _52.shader != _o0198831a("banner"):
		return

	_52.set_shader_parameter("run_down", true)
	_52.set_shader_parameter("run_colour", Utils._o422308ac(_51))




static func _o0198831a(_53: String) -> Shader:
	match _53:

		"banner":
			return Resources._o3ef4f22c.shader


		"palette":
			return Resources._o951f8d99.shader

	return null






static func _o6a1aef4f(_54: CanvasItem, _55: Color, _56: Color) -> void :
	var _57: ShaderMaterial = _54.material as ShaderMaterial


	if _57 == null or _57.shader != _o0e7fb7f2:
		_57 = ShaderMaterial.new()
		_57.shader = _o0e7fb7f2
		_54.material = _57

	_57.set_shader_parameter("axis", _o19462393)
	_57.set_shader_parameter("color_left", _55)
	_57.set_shader_parameter("color_right", _56)





static func _oe25a28c5(_58: int) -> Color:
	var _59: Color = Utils._o422308ac(_58)
	var _60: Color = Modules._oe86a8e83.lerp(_59, _59.a)

	_60.a = 1.0

	return _60




static func _ob01b1325(_61: int) -> int:
	return Utils._o7b2b31b3(Modules._o09c07747[_61])

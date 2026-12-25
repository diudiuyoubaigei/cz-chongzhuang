extends SceneTree
























var modules: Node


var utils: Node


var table: RefCounted


var ts: TextServer


var _o8c0c9114: Font


var _o4480637b: Font


var font_names: Dictionary = {}


var out_dir: String = ""


var saved_locale: String = ""
var saved_font_size: int = 1


var _o7b76da35: Dictionary = {}


var manifest: Dictionary = {}






const LOCALES: Array[String] = ["en", "ja", "zh", "ko", "hi"]


const _o0f2a4815: Array[String] = [
	"SETTINGS", "INVENTORY", "ABILITY_WORKBENCH", "achievements:DISCOVERED_TITLE", "afancyfeast:NAME", 
	"description:item.adventuringstone", 
]


const SETTINGS: Array[int] = [0, 1, 2, 3]


const _of77d9ab0: int = 44


const _o50b9b476: int = 560


const _o22a9cd52: int = 4
const _obb6f4280: int = 6


const _o254e1abf: float = 1.6


const _oe1510d8e: Color = Color(0.09, 0.09, 0.1)
const _o97744946: Color = Color(0.12, 0.16, 0.3)
const _o1d255e61: Color = Color(0.6, 0.15, 0.15)
const _o096ece0b: Color = Color(1.0, 0.55, 0.1)
const _oc6322566: Color = Color(1, 1, 1)
const _o96bbf033: Color = Color(0.55, 0.55, 0.6)


const _o6527db1a: Dictionary = {
	"m5x7": Color(1, 1, 1), 
	"monogram": Color(0.4, 0.9, 1.0), 
	"cjk_ja": Color(1.0, 0.85, 0.2), 
	"cjk_zh": Color(1.0, 0.55, 0.1), 
	"korean": Color(1.0, 0.35, 0.85), 
}


const _o513c68ad: Color = Color(1.0, 0.2, 0.2)


const _oc221d7e6: Dictionary = {
	"res://fonts/m5x7.ttf": "m5x7", 
	"res://fonts/monogram.ttf": "monogram", 
	"res://themes/fonts/cjk_ja.tres": "cjk_ja", 
	"res://fonts/kaetram_pixel_cjk_ja.ttf": "cjk_ja", 
	"res://themes/fonts/cjk_zh.tres": "cjk_zh", 
	"res://fonts/kaetram_pixel_cjk_zh.ttf": "cjk_zh", 
	"res://fonts/korean.ttf": "korean", 
}






func run() -> void :
	for _0 in OS.get_cmdline_user_args():

		if _0.begins_with("--out="):
			out_dir = _0.trim_prefix("--out=")

	modules = root.get_node("Modules")
	utils = root.get_node("Utils")
	ts = TextServerManager.get_primary_interface()
	saved_locale = modules.GameSettings.locale
	saved_font_size = modules.GameSettings.font_size

	table = load("res://tools/text_fit/csv_table.gd").new()
	table._oaea2d05e()

	_o8c0c9114 = load("res://themes/default_font.tres")
	_o4480637b = _o9cfe52dc()

	_o52574671(_o8c0c9114)
	_o52574671(_o4480637b)

	DirAccess.make_dir_recursive_absolute(out_dir)

	for _1 in LOCALES:
		render_locale(_1)

	var _2: FileAccess = FileAccess.open(out_dir.path_join("sheets.json"), FileAccess.WRITE)

	_2.store_string(JSON.stringify(manifest, " "))
	_2.close()

	modules.GameSettings.font_size = saved_font_size
	modules._o702d64c5(saved_locale if not saved_locale.is_empty() else "en")

	quit(0)




func _o9cfe52dc() -> Font:
	return _o8e7f2017(_o8c0c9114)






func _o8e7f2017(_3: Font) -> Font:
	var _4: String = _oc221d7e6.get(_3.resource_path, "m5x7")


	if _3 is FontFile:
		var _5: FontFile = (_3 as FontFile).duplicate()

		_5.antialiasing = TextServer.FONT_ANTIALIASING_NONE
		_o7b76da35[_5] = _4

		return _5

	var _6: FontVariation = (_3 as FontVariation).duplicate()
	var _7: String = _oc221d7e6.get(_6.base_font.resource_path, _4)
	var _8: Array[Font] = []

	for _9 in _6.fallbacks:
		_8.append(_o8e7f2017(_9))

	_6.base_font = _o8e7f2017(_6.base_font)
	_6.fallbacks = _8
	_o7b76da35[_6] = _oc221d7e6.get(_3.resource_path, _7)

	return _6




func _o52574671(_10: Font) -> void :
	for _11 in _oc221d7e6:
		for _12 in (load(_11) as Font).get_rids():

			if not font_names.has(_12):
				font_names[_12] = _oc221d7e6[_11]

	for _13 in _o7b76da35:
		for _14 in (_13 as Font).get_rids():
			if not font_names.has(_14):
				font_names[_14] = _o7b76da35[_13]


	var _15: Array[RID] = _10.get_rids()

	if not _15.is_empty():
		font_names[_15[0]] = "m5x7"





func _oabebfb85(_16: String) -> Array[String]:
	var _17: Array[String] = _o0f2a4815.duplicate()


	if _16 == "hi":
		_17.append_array(pick(_16, func(_18: String) -> bool: return _18.contains("्") and _18.contains("ि"), 3))


	if _16 == "ja":
		_17.append_array(pick(_16, func(_19: String) -> bool: return _o8faf26bd(_19) and _19.length() >= 5, 1))
		_17.append_array(pick(_16, func(_20: String) -> bool: return _od9aca3f9(_20) >= 6 and _20.length() <= 16, 2))


	if _16 == "zh":
		_17.append_array(pick(_16, func(_21: String) -> bool: return _od9aca3f9(_21) >= 8 and _21.length() <= 16, 3))


	if _16 == "ko":
		_17.append_array(pick(_16, func(_22: String) -> bool: return _22.length() >= 10 and _22.length() <= 18, 3))

	return _17







func pick(_23: String, _24: Callable, _25: int) -> Array[String]:
	var _26: Array[String] = []

	for _27 in table.values:

		if table.domains[_27] != "translations":
			continue

		var _28: String = table._o021a56b9(_27, _23)

		if not _28.is_empty() and _24.call(_28):
			_26.append(_27)

		if _26.size() >= _25:
			break

	return _26





func _o8faf26bd(_29: String) -> bool:
	for _30 in _29:
		var _31: int = _30.unicode_at(0)

		if _31 < 12352 or _31 > 12543:
			return false

	return true





func _od9aca3f9(_32: String) -> int:
	var _33: int = 0

	for _34 in _32:
		var _35: int = _34.unicode_at(0)

		if _35 >= 19968 and _35 <= 40959:
			_33 += 1

	return _33




func render_locale(_36: String) -> void :
	var _37: Array[String] = _oabebfb85(_36)
	var _38: Array = []

	manifest[_36] = {"keys": _37, "sizes": {}, "line_boxes": {}}

	for _39 in SETTINGS:
		modules.GameSettings.font_size = _39
		modules._o702d64c5(_36)
		utils.apply_font_size(_39)

		var _40: int = modules._o5d4807f9.default_font_size
		var _41: int = utils.get_font_size(_39)

		manifest[_36].sizes[str(_39)] = _40

		for _42 in _37:
			_38.append({"label": "%s en %d" % [_42.left(18), _41], "text": sample(_42, "en"), 
				"size": _41, "lang": "en", "setting": _39})


			if _36 != "en":
				_38.append({"label": "%s %s %d" % [_42.left(18), _36, _40], "text": sample(_42, _36), 
					"size": _40, "lang": _36, "setting": _39})

	_o5b533aa7(_38, _o8c0c9114, false, _36 + "_game", _36)
	_o5b533aa7(_38, _o8c0c9114, true, _36 + "_fonts", _36)
	_o5b533aa7(_38, _o4480637b, false, _36 + "_noaa", _36)

	var _43: Array = []

	for _44 in _38:

		if _44.setting == 1:
			var _45: Dictionary = _44.duplicate()

			_45.size = roundi(_44.size * _o254e1abf)
			_45.label = "%s x1.6" % _44.label
			_43.append(_45)

	_o5b533aa7(_43, _o8c0c9114, false, _36 + "_window", _36)






func sample(_46: String, _47: String) -> String:
	var _48: String = table._o021a56b9(_46, _47).replace("\n", " ")

	return _48.left(_of77d9ab0) + ("..." if _48.length() > _of77d9ab0 else "")








func _o5b533aa7(_49: Array, _50: Font, _51: bool, _52: String, _53: String) -> void :
	var _54: Font = _o8c0c9114
	var _55: Array[int] = []
	var _56: int = _obb6f4280

	for _57 in _49:
		var _58: TextLine = TextLine.new()

		_58.add_string(_57.text, _50, _57.size, _57.lang)

		var _59: int = ceili(_58.get_line_ascent() + _58.get_line_descent()) + 10 + _o22a9cd52 * 2

		_55.append(_59)
		_56 += _59

	var _60: Image = Image.create_empty(_o50b9b476, _56 + _obb6f4280, false, Image.FORMAT_RGBA8)

	_60.fill(_oe1510d8e)

	var _61: int = _obb6f4280
	var _62: Array = []

	for _63 in _49.size():
		var _64: Dictionary = _49[_63]

		_oae1427e6(_60, _64.label, _54, 12, Vector2(_obb6f4280, _61), "en", false, _o96bbf033, false)

		var _65: Dictionary = _oae1427e6(_60, _64.text, _50, _64.size, Vector2(_obb6f4280, _61 + 10 + _o22a9cd52), _64.lang, _51, 
			_oc6322566, true)

		_65.label = _64.label
		_62.append(_65)
		_61 += _55[_63]

	manifest[_53].line_boxes[_52] = _62

	_60.save_png(out_dir.path_join(_52 + "_1x.png"))

	var _66: Image = _60.duplicate()

	_66.resize(_60.get_width() * 4, _60.get_height() * 4, Image.INTERPOLATE_NEAREST)
	_66.save_png(out_dir.path_join(_52 + "_4x.png"))













func _oae1427e6(_67: Image, _68: String, _69: Font, _70: int, _71: Vector2, _72: String, _73: bool, 
		_74: Color, _75: bool) -> Dictionary:
	var _76: TextLine = TextLine.new()

	_76.add_string(_68, _69, _70, _72)

	var _77: float = _76.get_line_ascent()
	var _78: float = _76.get_line_descent()
	var _79: float = _76.get_line_width()
	var _80: int = int(_71.y + _77)
	var _81: Dictionary = {"size": _70, "ascent": _77, "descent": _78, "width": _79, "ink_top": 0.0, 
		"ink_bottom": 0.0}


	if _75:
		_67.fill_rect(Rect2i(int(_71.x), int(_71.y), mini(ceili(_79), _o50b9b476 - int(_71.x)), 
			ceili(_77 + _78)), _o97744946)
		_67.fill_rect(Rect2i(int(_71.x), _80, mini(ceili(_79), _o50b9b476 - int(_71.x)), 1), _o1d255e61)

	var _82: float = _71.x

	for _83 in ts.shaped_text_get_glyphs(_76.get_rid()):
		for _84 in _83.repeat:
			var _85: Rect2 = _o947b9574(_67, _83, Vector2(_82 + _83.offset.x, _71.y + _77 + _83.offset.y), 
				_oaeec39e9(_83.font_rid) if _73 else _74)


			if _85.size.y > 0.0:
				_81.ink_top = maxf(_81.ink_top, _71.y - _85.position.y)
				_81.ink_bottom = maxf(_81.ink_bottom, _85.end.y - (_71.y + _77 + _78))

			_82 += _83.advance


	if _75 and _81.ink_top > 0.0:
		_67.fill_rect(Rect2i(0, int(_71.y), 3, 3), _o096ece0b)

	if _75 and _81.ink_bottom > 0.0:
		_67.fill_rect(Rect2i(0, int(_71.y + _77 + _78) - 3, 3, 3), _o096ece0b)

	return _81





func _oaeec39e9(_86: RID) -> Color:

	if not font_names.has(_86):
		return _o513c68ad

	return _o6527db1a.get(font_names[_86], _o513c68ad)











func _o947b9574(_87: Image, _88: Dictionary, _89: Vector2, _90: Color) -> Rect2:
	var _91: RID = _88.font_rid



	if not _91.is_valid():
		return Rect2()


	if ts.font_is_multichannel_signed_distance_field(_91):
		return _oc24c86f0(_87, _88, _89, _90)

	var _92: Vector2i = Vector2i(_88.font_size, 0)
	var _93: int = _88.index
	var _94: Vector2 = _89
	var _95: int = ts.font_get_subpixel_positioning(_91)


	if _95 == TextServer.SUBPIXEL_POSITIONING_ONE_QUARTER or (_95 == TextServer.SUBPIXEL_POSITIONING_AUTO and _92.x <= TextServer.SUBPIXEL_POSITIONING_ONE_QUARTER_MAX_SIZE):
		_93 = _93 | ((floori(4 * (_89.x + 0.125)) - 4 * floori(_89.x + 0.125)) << 27)
		_94.x += 0.125
	elif _95 == TextServer.SUBPIXEL_POSITIONING_ONE_HALF or (_95 == TextServer.SUBPIXEL_POSITIONING_AUTO and _92.x <= TextServer.SUBPIXEL_POSITIONING_ONE_HALF_MAX_SIZE):
		_93 = _93 | ((floori(2 * (_89.x + 0.25)) - 2 * floori(_89.x + 0.25)) << 27)
		_94.x += 0.25

	_94 = _94.floor()

	ts.font_render_glyph(_91, _92, _93)

	var _96: int = ts.font_get_glyph_texture_idx(_91, _92, _93)


	if _96 < 0:
		return Rect2()

	var _97: Image = ts.font_get_texture_image(_91, _92, _96)
	var _98: Rect2 = ts.font_get_glyph_uv_rect(_91, _92, _93)
	var _99: Vector2 = ts.font_get_glyph_offset(_91, _92, _93)
	var _100: Vector2i = Vector2i(_94 + _99)
	var _101: Rect2 = Rect2()

	for _102 in int(_98.size.y):
		for _103 in int(_98.size.x):
			var _104: Color = _97.get_pixel(int(_98.position.x) + _103, int(_98.position.y) + _102)
			var _105: float = _104.a


			if _105 <= 0.0:
				continue

			var _106: int = _100.x + _103
			var _107: int = _100.y + _102

			if _106 < 0 or _107 < 0 or _106 >= _87.get_width() or _107 >= _87.get_height():
				continue

			var _108: Color = _87.get_pixel(_106, _107)

			_87.set_pixel(_106, _107, _108.lerp(Color(_90.r * _104.r, _90.g * _104.g, _90.b * _104.b), _105))

			var _109: Rect2 = Rect2(_106, _107, 1, 1)

			_101 = _109 if _101.size == Vector2.ZERO else _101.merge(_109)

	return _101











func _oc24c86f0(_110: Image, _111: Dictionary, _112: Vector2, _113: Color) -> Rect2:
	var _114: RID = _111.font_rid
	var _115: Vector2i = Vector2i(_111.font_size, 0)

	ts.font_render_glyph(_114, _115, _111.index)

	var _116: int = ts.font_get_glyph_texture_idx(_114, _115, _111.index)


	if _116 < 0:
		return Rect2()

	var _117: Image = ts.font_get_texture_image(_114, _115, _116)
	var _118: Rect2 = ts.font_get_glyph_uv_rect(_114, _115, _111.index)
	var _119: Rect2 = Rect2(_112 + ts.font_get_glyph_offset(_114, _115, _111.index), ts.font_get_glyph_size(_114, _115, _111.index))
	var _120: float = maxf(ts.font_get_msdf_pixel_range(_114) * float(_111.font_size) / ts.font_get_msdf_size(_114), 1.0)
	var _121: Rect2 = Rect2()

	for _122 in range(floori(_119.position.y), ceili(_119.end.y)):
		for _123 in range(floori(_119.position.x), ceili(_119.end.x)):
			var _124: float = (_123 + 0.5 - _119.position.x) / _119.size.x
			var _125: float = (_122 + 0.5 - _119.position.y) / _119.size.y


			if _124 < 0.0 or _125 < 0.0 or _124 >= 1.0 or _125 >= 1.0 or _123 < 0 or _122 < 0 or _123 >= _110.get_width() or _122 >= _110.get_height():
				continue

			var _126: Color = _117.get_pixel(int(_118.position.x + _124 * _118.size.x), int(_118.position.y + _125 * _118.size.y))
			var _127: float = maxf(minf(_126.r, _126.g), minf(maxf(_126.r, _126.g), _126.b))
			var _128: float = clampf((_127 - 0.5) * _120 + 0.5, 0.0, 1.0)


			if _128 <= 0.0:
				continue

			_110.set_pixel(_123, _122, _110.get_pixel(_123, _122).lerp(_113, _128))


			if _128 < 0.5:
				continue

			var _129: Rect2 = Rect2(_123, _122, 1, 1)

			_121 = _129 if _121.size == Vector2.ZERO else _121.merge(_129)

	return _121


func _initialize() -> void :
	run.call_deferred()

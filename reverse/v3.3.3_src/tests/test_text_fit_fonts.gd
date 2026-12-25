extends GutTest









var ts: TextServer = TextServerManager.get_primary_interface()


var default_font: Font = null


var saved_locale: String = ""
var _o404aa6fb: String = ""
var saved_font_size: int = 1






const AGENT_DRIVER: GDScript = preload("res://scripts/tools/AgentDriver.gd")


const _ofacce045: Array = [
	["設定実績発見", "ja", "res://themes/fonts/cjk_ja.tres"], 
	["アビリティ", "ja", "res://themes/fonts/cjk_ja.tres"], 
	["设置背包钓鱼", "zh", "res://themes/fonts/cjk_zh.tres"], 
	["설정가방", "ko", "res://themes/fonts/cjk_ja.tres"], 
	["设置", "en", "res://themes/fonts/cjk_zh.tres"], 
]


const _o50a2fb12: Array[String] = ["abc：def", "！", "Mudwich「+」", "A・B", "（3）", "abc、def。"]



const _oc8316f7a: Array[String] = ["•", "✓", "✗"]



const _occ39367b: String = "en"


const _o07e6816d: int = 1
const _ob83346b7: int = 16


const _odc19ae13: float = 12.0


const _o26896e57: float = 7.7






func _o7594f807() -> void :
	default_font = load("res://themes/default_font.tres")
	saved_locale = Modules.GameSettings.locale
	_o404aa6fb = TranslationServer.get_locale()
	saved_font_size = Modules.GameSettings.font_size

	Modules._o702d64c5(_occ39367b)


func _o8d502f94() -> void :
	Modules.GameSettings.font_size = saved_font_size
	Modules.GameSettings.locale = saved_locale
	TranslationServer.set_locale(_o404aa6fb)
	Utils.apply_font_size()






func shape(_0: String, _1: String) -> TextLine:
	var _2: TextLine = TextLine.new()

	_2.add_string(_0, default_font, _ob83346b7, _1)

	return _2


func _o5c45e3c3() -> void :
	for _3 in _ofacce045:
		var _4: Array[RID] = (load(_3[2]) as Font).get_rids()

		for _5 in ts.shaped_text_get_glyphs(shape(_3[0], _3[1]).get_rid()):
			assert_true(_4.has(_5.font_rid), "%s (%s) should come from %s, not %s" % [_3[0], _3[1], 
				_3[2], ts.font_get_name(_5.font_rid)])


func _o345610ed() -> void :
	Modules._o702d64c5("ko")

	var _6: Array[RID] = (load("res://themes/fonts/cjk_ja.tres") as Font).get_rids()

	for _7 in ts.shaped_text_get_glyphs(shape("设置", "en").get_rid()):
		assert_true(_6.has(_7.font_rid))


func _of445e4a4() -> void :
	var _8: Array[RID] = (load("res://fonts/korean.ttf") as Font).get_rids()

	for _9 in _o50a2fb12:
		for _10 in ts.shaped_text_get_glyphs(shape(_9, "ja").get_rid()):
			assert_false(_8.has(_10.font_rid), "%s drawn by the fallback" % _9)


func _o933c7600() -> void :
	var _11: Array[RID] = (load("res://fonts/korean.ttf") as Font).get_rids()

	for _12 in _oc8316f7a:
		var _13: int = 0

		for _14 in ts.shaped_text_get_glyphs(shape("a %s b" % _12, "en").get_rid()):

			if _14.start == 2:
				_13 += 1
				assert_true(_11.has(_14.font_rid), "%s drawn by %s, not the fallback" % [_12, 
					ts.font_get_name(_14.font_rid)])

		assert_gt(_13, 0, "%s was not shaped" % _12)


func _oe130c5fb() -> void :
	for _15 in _ofacce045:
		var _16: TextLine = shape(_15[0], _15[1])

		assert_almost_eq(_16.get_line_ascent() + _16.get_line_descent(), _odc19ae13, 0.01, _15[0])

	var _17: TextLine = shape("Settings", "en")

	assert_almost_eq(_17.get_line_ascent() + _17.get_line_descent(), _o26896e57, 0.05)


func _of39f8fdc() -> void :
	var _18: Node = autofree(AGENT_DRIVER.new())

	Modules.GameSettings.font_size = _o07e6816d

	var _19: Dictionary = _18._o68d7dd7f({"locale": "ko"})

	assert_true(_19.ok)
	assert_eq(_19.result.new, "ko")
	assert_eq(_19.result.font_size, _ob83346b7)

	var _20: Dictionary = _18._o68d7dd7f({"locale": "hi"})

	assert_lt(_20.result.font_size, _ob83346b7)


func _o849450e6() -> void :
	var _21: Node = autofree(AGENT_DRIVER.new())

	assert_false(_21._o68d7dd7f({"locale": "xx"}).ok)

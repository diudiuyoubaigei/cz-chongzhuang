












const _ofe15d74d = "CourierPrime"
const _o1123946a = {
	"font": FONT_TYPES.REGULAR, 
	"normal_font": FONT_TYPES.REGULAR, 
	"bold_font": FONT_TYPES.BOLD, 
	"italics_font": FONT_TYPES.ITALIC, 
	"bold_italics_font": FONT_TYPES.BOLD_ITALIC
}




const FONT_TYPES = {
	REGULAR = "Regular", 
	BOLD = "Bold", 
	ITALIC = "Italic", 
	BOLD_ITALIC = "BoldItalic"
}


var fonts = {
	"AnonymousPro": {}, 
	"CourierPrime": {}, 
	"LobsterTwo": {}, 
	"Default": {}
}


var _obbe9d57f = "res://addons/gut/fonts/"


func _init():
	_populate_default_fonts()


func _populate_default_fonts():
	var _0 = TextEdit.new()
	var _1 = _0.get_theme_font("font")
	for _2 in FONT_TYPES:
		fonts["Default"][FONT_TYPES[_2]] = _1
	_0.free()


func _load_font(_3, _4, _5):
	var _6 = FontFile.new()
	_6.load_dynamic_font(_5)
	fonts[_3][_4] = _6


func get_font(_7, _8 = "Regular"):
	if ( !fonts.has(_7)):
		push_error(str("Invalid font name '", _7, "'"))
		return fonts["Default"][FONT_TYPES.REGULAR]

	if ( !FONT_TYPES.values().has(_8)):
		push_error(str("Invalid font type '", _8, "'"))
		return fonts["Default"][FONT_TYPES.REGULAR]

	if ( !fonts[_7].has(_8)):
		var _9 = _obbe9d57f.path_join(str(_7, "-", _8, ".ttf"))
		if (FileAccess.file_exists(_9)):
			_load_font(_7, _8, _9)
		else:
			push_error(str("Missing custom font ", _9))
			return fonts["Default"][FONT_TYPES.REGULAR]

	return fonts.get(_7, {}).get(_8, null)


func get_font_names():
	return fonts.keys()




func _o9e007fc2(_10, _11):
	if ( !_o1123946a.has(_10)):
		push_error(str("Unknown theme font name ", _10))
		return get_font(_11)
	return get_font(_11, _o1123946a[_10])

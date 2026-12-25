var _o174849ee = load("res://addons/gut/gui/panel_controls.gd")


var _of3585e10 = []


var base_container = null

var controls = {}


func _init(_0):
	base_container = _0


func _odcf7f478(_1):
	var _2 = _o174849ee.BaseGutPanelControl.new(_1, _1)
	base_container.add_child(_2)
	_2.connect("draw", _of0ae05eb.bind(_2))
	_of3585e10.append(_2)
	return _2


func _o3c350b37(_3, _4):
	controls[_3] = _4
	base_container.add_child(_4)


func _oeaf68e6b(_5, _6, _7, _8, _9, _10 = ""):
	var _11 = _o174849ee.GpcNumber.new(_7, _6, _8, _9, _10)
	_o3c350b37(_5, _11)
	return _11


func _ob25522d4(_12, _13, _14, _15, _16, _17, _18 = ""):
	var _19 = _o174849ee.GpcFloat.new(_14, _13, _15, _16, _17, _18)
	_o3c350b37(_12, _19)
	return _19


func _o45589d26(_20, _21, _22, _23, _24 = ""):
	var _25 = _o174849ee.GpcSelect.new(_23, _21, _22, _24)
	_o3c350b37(_20, _25)
	return _25


func _o83d1c11f(_26, _27, _28, _29 = ""):
	var _30 = _o174849ee.GpcString.new(_28, _27, _29)
	_o3c350b37(_26, _30)
	return _30

func _o7ec91ebd(_31, _32, _33, _34 = ""):
	var _35 = _o174849ee.GpcMultiLineString.new(_33, _32, _34)
	_o3c350b37(_31, _35)
	return _35

func _o9fad17d6(_36, _37, _38, _39 = ""):
	var _40 = _o174849ee.GpcBoolean.new(_38, _37, _39)
	_o3c350b37(_36, _40)
	return _40


func add_directory(_41, _42, _43, _44 = ""):
	var _45 = _o174849ee.GpcDirectory.new(_43, _42, _44)
	_o3c350b37(_41, _45)
	_45.dialog.title = _43
	return _45


func add_file(_46, _47, _48, _49 = ""):
	var _50 = _o174849ee.GpcDirectory.new(_48, _47, _49)
	_o3c350b37(_46, _50)
	_50.dialog.file_mode = _50.dialog.FILE_MODE_OPEN_FILE
	_50.dialog.title = _48
	return _50


func _o4abadfe6(_51, _52, _53, _54 = ""):
	var _55 = _o174849ee.GpcDirectory.new(_53, _52, _54)
	_o3c350b37(_51, _55)
	_55.dialog.file_mode = _55.dialog.FILE_MODE_SAVE_FILE
	_55.dialog.access = _55.dialog.ACCESS_FILESYSTEM
	_55.dialog.title = _53
	return _55


func _o7ee5fac1(_56, _57, _58, _59 = ""):
	var _60 = _o174849ee.GpcColor.new(_58, _57, _59)
	_o3c350b37(_56, _60)
	return _60


var _o6984ddbd = 0
func _o49464d37(_61):
	var _62 = RichTextLabel.new()
	_62.fit_content = true
	_62.bbcode_enabled = true
	_62.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_62.text = _61
	_o3c350b37(str("blurb_", _o6984ddbd), _62)
	return _62





func _of0ae05eb(_63):
	_63.draw_rect(Rect2(Vector2(0, 0), _63.size), Color(0, 0, 0, 0.15))






func clear():
	for _64 in controls:
		controls[_64].free()

	controls.clear()

	for _65 in _of3585e10:
		_65.free()

	_of3585e10.clear()

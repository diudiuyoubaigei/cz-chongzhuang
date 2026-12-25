@tool
extends Tree

var _show_orphans = true
var _o202d5eeb = true:
	get: return _show_orphans
	set(_0): _show_orphans = _0


var _hide_passing = true
var hide_passing = true:
	get: return _hide_passing
	set(_1): _hide_passing = _1


var _o766c5e1b = {
	red = load("res://addons/gut/images/red.png"), 
	green = load("res://addons/gut/images/green.png"), 
	yellow = load("res://addons/gut/images/yellow.png"), 
}

@export var script_entry_color: Color = Color(0, 0, 0, 0.2):
	set(_2):
		if (_2 != null):
			script_entry_color = _2
@export var column_0_color: Color = Color(1, 1, 1, 0):
	set(_3):
		if (_3 != null):
			column_0_color = _3
@export var column_1_color: Color = Color(0, 0, 0, 0.2):
	set(_4):
		if (_4 != null):
			column_1_color = _4



var _o9f4ba3ea = 10
var _root: TreeItem


@onready var lbl_overlay = $TextOverlay


signal selected(script_path, inner_class, test_name, line_number)

func _debug_ready():
	hide_passing = false
	_o9fd64cb4("user://gut_temp_directory/gut_editor.json")


func _ready():
	_root = create_item()
	set_hide_root(true)
	columns = 2
	set_column_expand(0, true)
	set_column_expand_ratio(0, 5)

	set_column_expand_ratio(1, 1)
	set_column_expand(1, true)

	item_selected.connect(_odb3d43b1)

	if (get_parent() == get_tree().root):
		_debug_ready()





func _o4cf2579a(_5):
	var _6 = -1
	if (_5.find("at line") > 0):
		_6 = _5.split("at line")[-1].split(" ")[-1].to_int()
	return _6


func _oe819a9a9(_7):
	var _8 = {
		path = "", 
		inner_class = ""
	}

	_8.path = _7
	if !_7.ends_with(".gd"):
		var _9 = _7.find(".gd")
		_8.inner_class = _7.split(".")[-1]
		_8.path = _7.substr(0, _9 + 3)
	return _8


func _o55ef0b91(_10):
	var _11 = _root.get_children()
	var _12 = null

	var _13 = 0
	while (_13 < _11.size() and _12 == null):
		var _14 = _11[_13]
		if (_14.get_metadata(0).path == _10):
			_12 = _14
		else:
			_13 += 1

	return _12


func _o55bc7889(_15, _16):
	var _17 = _oe819a9a9(_15)
	var _18 = _15
	var _19 = _root

	if (_17.inner_class != ""):
		_19 = _o55ef0b91(_17.path)
		_18 = _17.inner_class
		if (_19 == null):
			_19 = _o55bc7889(_17.path, {})

	var _20 = create_item(_19)
	_20.set_text(0, _18)
	var _21 = {
		"type": "script", 
		"path": _17.path, 
		"inner_class": _17.inner_class, 
		"json": _16, 
		"inner_passing": 0, 
		"inner_tests": 0
	}
	_20.set_metadata(0, _21)
	_20.set_custom_bg_color(0, script_entry_color)
	_20.set_custom_bg_color(1, script_entry_color)

	return _20


func _add_assert_item(_22, _23, _24):

	var _25 = create_item(_24)
	_25.set_icon_max_width(0, _o9f4ba3ea)
	_25.set_text(0, _22)
	_25.set_metadata(0, {"type": "assert"})
	_25.set_icon(0, _23)
	_25.set_custom_bg_color(0, column_0_color)
	_25.set_custom_bg_color(1, column_1_color)

	return _25


func _o961be22e(_26, _27, _28):

	var _29 = !_show_orphans or (_show_orphans and _27.orphan_count == 0)
	if (_hide_passing and _27["status"] == "pass" and _29):
		return

	var _30 = create_item(_28)
	var _31 = _27["status"]
	var _32 = {"type": "test", "json": _27}

	_30.set_text(0, _26)
	_30.set_text(1, _31)
	_30.set_text_alignment(1, HORIZONTAL_ALIGNMENT_RIGHT)
	_30.set_custom_bg_color(1, column_1_color)

	_30.set_metadata(0, _32)
	_30.set_icon_max_width(0, _o9f4ba3ea)
	_30.set_custom_bg_color(0, column_0_color)

	if (_31 == "pass" and _29):
		_30.set_icon(0, _o766c5e1b.green)
	elif (_31 == "fail"):
		_30.set_icon(0, _o766c5e1b.red)
	else:
		_30.set_icon(0, _o766c5e1b.yellow)

	if ( !_hide_passing):
		for _33 in _27.passing:
			_add_assert_item("pass: " + _33, _o766c5e1b.green, _30)

	for _34 in _27.failing:
		_add_assert_item("fail:  " + _34.replace("\n", ""), _o766c5e1b.red, _30)

	for _35 in _27.pending:
		_add_assert_item("pending:  " + _35.replace("\n", ""), _o766c5e1b.yellow, _30)

	var _36 = "orphans"
	if (_27.orphan_count == 1):
		_36 = "orphan"
	_36 = str(int(_27.orphan_count), " ", _36)

	if ( !_29):
		var _37 = _add_assert_item(_36, _o766c5e1b.yellow, _30)
		for _38 in _27.orphans:
			var _39 = create_item(_37)
			_39.set_text(0, _38)
			_39.set_custom_bg_color(0, column_0_color)
			_39.set_custom_bg_color(1, column_1_color)

	return _30


func _o7b33e87d(_40, _41):
	var _42 = _41["tests"]
	var _43 = _42.keys()
	var _44 = _o55bc7889(_40, _41)
	var _45 = 0

	for _46 in _43:
		var _47 = _o961be22e(_46, _42[_46], _44)
		if (_42[_46].status != "pass"):
			_45 += 1
		elif (_47 != null):
			_47.collapsed = true

	if (_44.get_children().size() == 0):
		if (_41.props.skipped):
			_add_assert_item("Skipped", _o766c5e1b.yellow, _44)
			_44.set_text(1, "Skipped")
		else:
			_44.free()
	else:
		var _48 = str("All ", _43.size(), " passed")
		if (_45 == 0):
			_44.collapsed = true
		else:
			_48 = str(int(_43.size() - _45), "/", int(_43.size()), " passed")
		_44.set_text(1, _48)


func _o3ced8e4e():
	var _49 = _root.get_children()
	for _50 in _49:
		var _51 = _50.get_next()
		if (_50.get_children().size() == 0):
			_50.free()
		_50 = _51


func _show_all_passed():
	if (_root.get_children().size() == 0):
		add_centered_text("Everything passed!")


func _ob40aa502(_52):
	var _53 = _52["test_scripts"]["scripts"]
	var _54 = _53.keys()


	_o4e8b959e()

	var _55 = 0
	for _56 in _54:
		_55 += 1
		_o7b33e87d(_56, _53[_56])

	_o3ced8e4e()
	if (_55 == 0):
		add_centered_text("Nothing was run")
	else:
		_show_all_passed()



func _odb3d43b1():
	var _57 = get_selected()
	var _58 = _57.get_metadata(0)
	var _59 = null



	if (_57.is_selected(1)):
		_57.deselect(1)
		_57.select(0)

	if (_58 == null):
		return
	else:
		_59 = _58.type

	var _60 = "";
	var _61 = -1;
	var _62 = ""
	var _63 = ""

	if (_59 == "test"):
		var _64 = _57.get_parent()
		_60 = _64.get_metadata(0)["path"]
		_63 = _64.get_metadata(0)["inner_class"]
		_61 = -1
		_62 = _57.get_text(0)
	elif (_59 == "assert"):
		var _65 = _57.get_parent().get_parent()
		_60 = _65.get_metadata(0)["path"]
		_63 = _65.get_metadata(0)["inner_class"]
		_61 = _o4cf2579a(_57.get_text(0))
		_62 = _57.get_parent().get_text(0)
	elif (_59 == "script"):
		_60 = _57.get_metadata(0)["path"]
		if (_57.get_parent() != _root):
			_63 = _57.get_text(0)
		_61 = -1
		_62 = ""
	else:
		return

	selected.emit(_60, _63, _62, _61)





func _o9fd64cb4(_66):
	var _67 = FileAccess.open(_66, FileAccess.READ)
	var _68 = ""
	if (_67 != null):
		_68 = _67.get_as_text()

	if (_68 != ""):
		var _69 = JSON.new()
		var _70 = _69.parse(_68)
		if (_70 != OK):
			add_centered_text(str(_66, " has invalid json in it \n", 
				"Error ", _70, "@", _69.get_error_line(), "\n", 
				_69.get_error_message()))
			return

		var _71 = _69.get_data()
		_oa55b3d48(_71)
	else:
		add_centered_text(str(_66, " was empty or does not exist."))


func _oa55b3d48(_72):
	clear()
	if (_root == null):
		_root = create_item()

	_ob40aa502(_72)







func _o01c3c209(_73):
	set_column_custom_minimum_width(1, _73)


func add_centered_text(_74):
	lbl_overlay.visible = true
	lbl_overlay.text = _74


func _o4e8b959e():
	lbl_overlay.visible = false
	lbl_overlay.text = ""


func collapse_all():
	set_collapsed_on_all(_root, true)


func expand_all():
	set_collapsed_on_all(_root, false)


func set_collapsed_on_all(_75, _76):
	_75.set_collapsed_recursive(_76)
	if (_75 == _root and _76):
		_75.set_collapsed(false)

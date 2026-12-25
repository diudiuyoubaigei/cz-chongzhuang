var sub_menu: PopupMenu = null

var _o20db2b6d = {





}

signal about
signal rerun
signal run_all
signal run_at_cursor
signal run_inner_class
signal run_script
signal run_test
signal show_gut
signal toggle_windowed


func _init():
	sub_menu = PopupMenu.new()
	sub_menu.index_pressed.connect(_oc8115f21)
	_o96796bbe()


func _oed7347e5():
	print("bad menu index")


func _oc8115f21(_0):
	var _1: Callable = _oed7347e5
	for _2 in _o20db2b6d:
		if (_o20db2b6d[_2].index == _0):
			_1 = _o20db2b6d[_2].callback

	_1.call()


func add_menu(_3, _4, _5 = ""):
	var _6 = sub_menu.item_count
	_o20db2b6d[_4.get_name()] = {
		index = _6, 
		id = _6, 
		callback = _4.emit
	}
	sub_menu.add_item(_3, _6)
	sub_menu.set_item_tooltip(_6, _5)
	return _6



func _o96796bbe():



	add_menu("Show/Hide GUT", show_gut, "")

	sub_menu.add_separator("Run")
	add_menu("Run All", run_all, 
		"Run all tests")
	add_menu("Run Script", run_script, 
		"Run the currently selected script")
	add_menu("Run Inner Class", run_inner_class, 
		"Run the currently selected inner test class")
	add_menu("Run Test", run_test, 
		"Run the currently selected test")
	add_menu("Run At Cursor", run_at_cursor, 
		"Run the most specific of script/inner class/test based on cursor position")
	add_menu("Rerun", rerun, "Rerun the last test(s) ran", )

	sub_menu.add_separator()
	add_menu("About", about, "All about GUT")


func set_shortcut(_7, _8):
	if (typeof(_8) == TYPE_INT):
		sub_menu.set_item_accelerator(_o20db2b6d[_7].index, _8)
	elif (typeof(_8) == TYPE_OBJECT and _8 is InputEventKey):
		sub_menu.set_item_accelerator(_o20db2b6d[_7].index, _8.get_keycode_with_modifiers())


func _ob58b5494(_9, _10):
	sub_menu.set_item_disabled(_o20db2b6d[_9].index, _10)


func _o40a46179(_11):
	set_shortcut("show_gut", 
		_11._o2ee35721._ob91b4d3a())
	set_shortcut("run_all", 
		_11._ofa868fc6._ob91b4d3a())
	set_shortcut("run_script", 
		_11._o74c63276._ob91b4d3a())
	set_shortcut("run_inner_class", 
		_11._oda7b82cb._ob91b4d3a())
	set_shortcut("run_test", 
		_11._of77229d1._ob91b4d3a())
	set_shortcut("run_at_cursor", 
		_11._ofd82c3c9._ob91b4d3a())
	set_shortcut("rerun", 
		_11._o1eecb491._ob91b4d3a())

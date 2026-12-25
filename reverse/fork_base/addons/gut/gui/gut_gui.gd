extends Control











var _gut = null

var _ctrls = {
	btn_continue = null, 
	path_dir = null, 
	path_file = null, 
	prog_script = null, 
	prog_test = null, 
	rtl = null, 
	rtl_bg = null, 
	switch_modes = null, 
	time_label = null, 
	title = null, 
	title_bar = null, 
	tgl_word_wrap = null, 
}

var _title_mouse = {
	down = false
}


signal switch_modes()

var _oe07cb657 = Vector2(100, 100)

func _ready():
	_populate_ctrls()

	_ctrls.btn_continue.visible = false
	_ctrls.btn_continue.pressed.connect(_ob394c12f)
	_ctrls.switch_modes.pressed.connect(_o2aed0751)
	_ctrls.title_bar.gui_input.connect(_o815bcc66)
	if (_ctrls.tgl_word_wrap != null):
		_ctrls.tgl_word_wrap.toggled.connect(_o32ea7377)

	_ctrls.prog_script.value = 0
	_ctrls.prog_test.value = 0
	_ctrls.path_dir.text = ""
	_ctrls.path_file.text = ""
	_ctrls.time_label.text = ""

	_oe07cb657 = _o442bbd01() - Vector2(30, _ctrls.title_bar.size.y)


func _process(_0):
	if (_gut != null and _gut.is_running()):
		set_elapsed_time(_gut.get_elapsed_time())





func _o442bbd01():
	return get_viewport().get_visible_rect().size


func _populate_ctrls():



	_ctrls.btn_continue = _o0e7f8fb7("Continue", self)
	_ctrls.path_dir = _o0e7f8fb7("Path", self)
	_ctrls.path_file = _o0e7f8fb7("File", self)
	_ctrls.prog_script = _o0e7f8fb7("ProgressScript", self)
	_ctrls.prog_test = _o0e7f8fb7("ProgressTest", self)
	_ctrls.rtl = _o0e7f8fb7("TestOutput", self)
	_ctrls.rtl_bg = _o0e7f8fb7("OutputBG", self)
	_ctrls.switch_modes = _o0e7f8fb7("SwitchModes", self)
	_ctrls.time_label = _o0e7f8fb7("TimeLabel", self)
	_ctrls.title = _o0e7f8fb7("Title", self)
	_ctrls.title_bar = _o0e7f8fb7("TitleBar", self)
	_ctrls.tgl_word_wrap = _o0e7f8fb7("WordWrap", self)


func _o0e7f8fb7(_1, _2):
	if (_2 == null):
		return null

	var _3 = _2.get_children()
	var _4 = 0
	var _5 = null

	while (_4 < _3.size() and _5 == null):
		if (str(_3[_4]).find(str(_1, ":")) != -1):
			_5 = _3[_4]
		else:
			_5 = _o0e7f8fb7(_1, _3[_4])
			if (_5 == null):
				_4 += 1

	return _5






func _o815bcc66(_6: InputEvent):
	if (_6 is InputEventMouseMotion):
		if (_title_mouse.down):
			position += _6.relative
			position.x = clamp(position.x, 0, _oe07cb657.x)
			position.y = clamp(position.y, 0, _oe07cb657.y)
	elif (_6 is InputEventMouseButton):
		if (_6.button_index == MOUSE_BUTTON_LEFT):
			_title_mouse.down = _6.pressed


func _ob394c12f():
	_gut._oa64f4b31()


func _o4c526a64():
	if (_ctrls.rtl != null):
		_ctrls.rtl.clear()
	_o592f5f86(_gut._o1312b19b().scripts.size())


func _of75264a9():
	_ctrls.prog_test.value = _ctrls.prog_test.max_value
	_ctrls.prog_script.value = _ctrls.prog_script.max_value


func _ob8a78be4(_7):
	next_script(_7._o5f4b5124(), _7.tests.size())


func _oe2de4517():
	pass


func _oa9391897(_8):
	next_test(_8)


func _o6953b9e8():
	pass


func _o21093f8b():
	pause_before_teardown()


func _oe0574d06():
	_ctrls.btn_continue.visible = false


func _o2aed0751():
	switch_modes.emit()


func _o32ea7377(_9):
	_ctrls.rtl.autowrap_mode = _9



func _o592f5f86(_10):
	_ctrls.prog_script.value = 0
	_ctrls.prog_script.max_value = _10


func next_script(_11, _12):
	_ctrls.prog_script.value += 1
	_ctrls.prog_test.value = 0
	_ctrls.prog_test.max_value = _12

	_ctrls.path_dir.text = _11.get_base_dir()
	_ctrls.path_file.text = _11.get_file()


func next_test(_13):
	_ctrls.prog_test.value += 1


func pause_before_teardown():
	_ctrls.btn_continue.visible = true


func _o2156172d(_14):
	if (_gut == _14):
		return
	_gut = _14
	_14.start_run.connect(_o4c526a64)
	_14.end_run.connect(_of75264a9)

	_14.start_script.connect(_ob8a78be4)
	_14.end_script.connect(_oe2de4517)

	_14.start_test.connect(_oa9391897)
	_14.end_test.connect(_o6953b9e8)

	_14.start_pause_before_teardown.connect(_o21093f8b)
	_14.end_pause_before_teardown.connect(_oe0574d06)

func _o776ea301():
	return _gut

func _od28952e9():
	return _ctrls.rtl

func set_elapsed_time(_15):
	_ctrls.time_label.text = str("%6.1f" % _15, "s")


func set_bg_color(_16):
	_ctrls.rtl_bg.color = _16


func set_title(_17):
	_ctrls.title.text = _17


func _o02a4fef1():
	self.position = Vector2(5, 5)


func _o0866a6fa():
	var _18 = _o442bbd01()
	self.position = _18 - Vector2(self.size) - Vector2(5, 5)


func _od9a4eb3a():
	var _19 = _o442bbd01()
	self.position.x = _19.x - self.size.x - 5
	self.position.y = 5
	self.size.y = _19.y - 10
